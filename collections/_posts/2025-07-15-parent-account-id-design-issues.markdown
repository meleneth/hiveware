---
layout: post
title: "parent_account_id design issues"
date: 2025-07-15 12:13:32
categories: site
---

# Meet my Straw Men

This is my distributed authorization system. There may or may not be similarities to authorization systems I have worked with before, details will differ but I wanted to talk about distributed system optimization and this is as good of a reason as any.

We start with Organization, owned by OrganizationService. Organizations have names, and multiple accounts. Organization service knows which Accounts belong to which Organization.

Account service owns Accounts. Accounts have a name. Accounts also have a parent_account_id. An account without a parent_account_id is a top level account for the Organization.

User service owns Users, which belong to an account, have an email and other details, and have CapabiliyGrants and Groups.

Group service owns Groups, and knows which groups belong to which accounts, and which users belong to which groups.

AuthorizationService owns CapabilityGrant, and has a rest API for checking 'can' requests - i.e. can a specific user access a specific object.

We also have UserManagementService, which the user will send web requests to directly. We also eventually support GraphQL on this service.

A tricky bit about this authorization system comes from the account hierarchy as defined by parent_account_id. If you have the capability grant anywhere in an account in your direct line of parent_account_id, you have the capability in the child account. This is useful for things like making sure the Admin for the Organization has full control for every account in the Organization.

# How the System Works

To set the stage for our code links, we are taking some shortcuts in the code base. We expect a pad-user-id header to be set for API calls, which marks the user id the request is being made on behalf of. This is a datacenter only header, you cannot pass it in from outside. If the header is sent with a value of IAM_SYSTEM, then authorization checks are omitted as the request is assumed to be internal to the IAM system itself. In a production environment, there would be a requirement that the IAM_SYSTEM requests would be signed with an IAM private key to verify origin.

We use [ActiveResource]({% post_url 2025-07-30-activeresource %}) heavily in this implementation, to make remote objects feel like 'just another rails model'.

So here we are at needing Authorization support. we should not be able to load Accounts, Organizations, Users, or Groups without having scoped permission to access that bit of data.

We're going to work on getting the permissions to exist at all, then we'll add impersonation support so we can load pages 'as' a user, then see timings with all the authz checks in place.

{% graphviz neato %}
digraph {
node [style=filled];
OrganizationService
AccountService
UserService
GroupService
AuthorizationService
UserManagementService

node [shape=record, style=filled color=green];
Account[label="{Account | { id | name | parent_account_id } }"]
Account -> Account[label="parent_account_id"]
Organization[label="{Organization | { id | name } }"]
OrganizationAccounts[label="{OrganizationAccounts | { id | organization_id | account_id }}"]
OrganizationAccounts -> Account[label="account_id"]
User[label="{ User | { id | email | account_id } }"]
User -> Account[label="account_id"]
Group[label="{ Group | { id | name | account_id } }"]
Group -> Account[label="account_id"]
UserGroups[label="{ UserGroups | { id | group_id | user_id } }"]
UserGroups -> User[label="user_id"]
CapabilityGrant[label="{ CapabilityGrant | { id | user_id | permisions | scope_type | scope_id } }"]

edge [color=green]
UserGroups -> Group[label="group_id"]
OrganizationAccounts -> Organization[label="organization_id"]

edge [color=blue]
UserService -> User
OrganizationService -> Organization
OrganizationService -> OrganizationAccounts
AccountService -> Account
GroupService -> Group
GroupService -> UserGroups
AuthorizationService -> CapabilityGrant

edge [color=black]
UserManagementService -> UserService
UserManagementService -> OrganizationService
UserManagementService -> AccountService
UserManagementService -> GroupService
UserService -> AuthorizationService
AccountService -> AuthorizationService
GroupService -> AuthorizationService
OrganizationService -> AuthorizationService
}
{% endgraphviz %}

# Part 1: CTE

SQL is not great at hierarchical data structures. Account has parent_account_id as a field. The naive approach of fatching a single record, looking at the parent account id, and fetching that account by id is not good.

This CTE fixes that. It does all the work in the database, and returns a flat list of all the accounts in the hierarchy. If we supply the account id's that belong to an organization, this can be done in just that scope. That method is implemented in the codebase, but omitted here.

[Account#account_with_parents CTE](https://github.com/meleneth/iam-system-demo/blob/17caa8b61aac93199f7474e8cdfbb4d2954e3911/account-service/app/controllers/accounts_controller.rb#L13)
{% highlight sql %}
WITH RECURSIVE account_hierarchy(id, level, name, name_path)
AS (
SELECT "accounts"."id",
0 AS level,
"accounts"."name",
ARRAY[name] AS name_path
FROM "accounts"
WHERE "accounts"."parent_account_id" IS NULL

    UNION ALL

    SELECT a.id,
      t0.level + 1,
      a.name,
      ARRAY_APPEND(t0.name_path, a.name)
    FROM accounts a
    INNER JOIN account_hierarchy t0
       ON t0.id = a.parent_account_id

)
SELECT id,
level,
name_path[1] AS category,
ARRAY_TO_STRING(name_path, ' > ')
FROM account_hierarchy
{% endhighlight %}

# Part 2: Multiple Object Retrieval

When fetching a large number of objects from a remote service, one at a time is a latency death sentence. We can provide an array of id's to be fetched, and reduce request latency overall. We started by implementing this at the REST request level, to get timings of improvements from OpenTelemetry in the Jaeger interface for viewing spans. It turns out, we can load up to 500 of these by providing an array of UUIDs with current system configuration.

# Part 3: Multiple Object Authorization

Object retrieval fans out to Authorization checks. At each service level, an array of objects is being requested, and the entire request should fail if Authorization is missing for any of those objects. In our example system, Authorization is cumulative per parent account - if you have permission to the parent account, you have permission to the child account. The Authorization service supports a 'can' endpoint, to check if a given user has a specific permission for a type of object.

These are individual level grants, not a collection of all the grants a user has. They are cached in redis, and are checkable in a single pipelined redis call.

# Part 4: Redis Cache, per service

Each of the services that house objects has their own redis cache. These caches expire after 5 minutes, and we keep track of cache keys in a secondary key location such that if needed, specific caches could be expired when the data changes. This is not implemented, because we don't actually change data - we're just setting up having the data to be able to change it, actually changing it is out of scope.

Each system only caches it's own objects. Cacheing of objects on remote systems would make cache invalidation strategies difficult at best, so it is not allowed in the design.

# Part 5: Smart API's

It is very common in this system to need to get the list of parent accounts for a given account because of the way Authorization works.

In order to satisfy this request in the uncached case, Account service must ask Organization service for the account id's that are in the organization. OrganizatonService will cache these account_id's in it's own Redis server. These account id's are then fed into the CTE query, and just the accounts that are direct ancestors of the requested account are returned. This list is also cached in Redis, but in AccountService's version.

# Part 6: Async MADNESS

In a large distributed system, sometimes there will be more records to retrieve than ability to retrieve them in a single request reasonably.

Enter Async (only available in Ruby 3, not Ruby 2). This allows us to fetch multiple groups of records at the same time. For instance, if you are loading 600 accounts, you could load 100 accounts in 6 requests instead of failing to load 600 because the request size was exceeded. This has the benefit of letting you benefit from your large deployment sizes as well - if you have 6 instances, each instance could be servicing it's own request. This can lead to a bit of a thundering herd problem, but that's a matter of tuning the dial and implementing limits - being ABLE to use your infrastructure is still a win.

# Part 7: GraphQL and Dataloader

Everything up to this point has been directly implementable via REST api. Now we get into systems as they are actually used, where we implement GraphQL.

GraphQL lets the requestor specify the shape of data they get back, and then handle the exact data they are interested in.

Dataloader is a bit of advanced wizardy that lets you fetch groups of related objects in one call. This works well with all of our previous layers - multi object fetching by ID, caches, AND async. At this point the only problem left is pagination, which is left to the reader.

The dataloader implementation is basically a drop-in on top of our fast rest API's. Our API's are fast because they are able to accept an array of multiple ID's and responses are cached by reasonable keys.
s
GraphQL locks thiis in, by making each type of data query be batched together for multiple retrieval, even if you are requesting multiple keys directly from the GraphQL query level.

For instance, this query

with these variables

will make very few requests inside the system, for basically any size of data.

this is really handwavy in theory, so let's break it down to specifics.

One request to load the Accounts, one request to load the Users, one request to load the Groups, and one request to load the GroupUsers.

# Part 8: Falcon

Once you're on Ruby 3, you have access to Async. With that comes access to the Falcon webserver instead of Puma. This is important because it lets your server do something else while waiting for network responses. In systems like this, most of the time will be spent waiting for network reponses, so this can lead to some pretty wild performance per server gains.
