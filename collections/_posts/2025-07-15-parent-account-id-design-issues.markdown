---
layout: post
title: "parent_account_id design issues"
date: 2025-07-15 12:13:32
categories: site
---

Find me in /home/meleneth/Documents/hiveware/collections/\_posts/2025-07-15-parent-account-id-design-issues.markdown

[example link](http://example.org)

In order to make ActiveResource work a bit better vis a vis being able to filter on fields, we implemented this mixin:

{% highlight ruby %}
module Mel
  module Filterable
    extend ActiveSupport::Concern
    class_methods do
      def filterable_fields(\*fields)
        @filterable_fields ||= []
        @filterable_fields.concat(fields.map(&:to_s))
      end

      def allowed_filters
        @filterable_fields || []
      end
    end
  end
end
{% endhighlight %}
This allows us to mark filterable fields in our models
{% highlight ruby %}
class Account < ApplicationRecord
  include Mel::Filterable
  filterable_fields :id
end
{% endhighlight %}
which lets us in the controller do 
{% highlight ruby %}
class AccountsController < ApplicationController
  def index
    filters = params.slice(*Account.allowed_filters).permit!
    raise BadFilterError unless filters.present?
    results = Account.where(*filters)
    render json: results
  end
end
{% endhighlight %}


So here we are at needing Authorization support. we should not be able to load accounts, organizations, or users without having scoped permission to access that bit of data.

We're going to work on getting the permissions to exist at all, then we'll add impersonation support so we can load pages 'as' a user, then see timings with all the authz checks in place.

{% graphviz neato %}
digraph {
node [style=filled];
UserService
AccountService
OrganizationService
UserManagementService

node [shape=circle, style=filled color=green];
Account -> Account[label="parent_account_id"]
Organization
OrganizationAccounts -> Organization[label="organization_id"]
OrganizationAccounts -> Account[label="account_id"]
User -> Account[label="account_id"]

UserService -> User
OrganizationService -> Organization
OrganizationService -> OrganizationAccounts
AccountService -> Account
}
{% endgraphviz %}
