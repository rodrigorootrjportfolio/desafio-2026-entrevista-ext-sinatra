FROM ruby:3.2.2-slim

RUN apt-get update -qq && \
    apt-get install -y build-essential && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY Gemfile ./

RUN bundle install --jobs 4 --retry 3

COPY src/ .

EXPOSE 4567
ARG SINATRA_LOCAL_CACHE_DEFAULT_TIMEOUT
ARG CODE_ENV
ENV LOCAL_CACHE_DEFAULT_TIMEOUT=$SINATRA_LOCAL_CACHE_DEFAULT_TIMEOUT
ENV CODE_ENV=$CODE_ENV

CMD ["ruby", "app.rb"]