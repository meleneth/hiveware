FROM ruby:3.1.4-bullseye as build
RUN apt-get update -qq && apt-get install -y graphviz
WORKDIR /myapp
COPY Gemfile /myapp/Gemfile
COPY Gemfile.lock /myapp/Gemfile.lock
RUN bundle install
COPY . /myapp
RUN bundle install
RUN bundle exec jekyll build

FROM nginx:latest
COPY --from=build /myapp/_site /usr/share/nginx/html
COPY nginx/nginx.conf /etc/nginx/conf.d/default.conf
EXPOSE 80
# Configure the main process to run when running the image
CMD ["nginx", "-g", "daemon off;"]

