FROM ruby:3.3 AS base
RUN apt-get update -y && apt-get install -y build-essential nodejs postgresql-client && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY Gemfile Gemfile.lock .
RUN bundle install
COPY . .
RUN bin/rails assets:precompile
EXPOSE 3000
CMD ["bin/dev"]

