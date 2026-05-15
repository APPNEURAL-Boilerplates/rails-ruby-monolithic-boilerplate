FROM ruby:4.0.4-slim

WORKDIR /app

ENV BUNDLE_PATH=/usr/local/bundle     PORT=3000

RUN apt-get update -qq   && apt-get install --no-install-recommends -y build-essential curl git libsqlite3-dev   && rm -rf /var/lib/apt/lists/*

COPY Gemfile Gemfile.lock* ./
RUN bundle install

COPY . .

EXPOSE 3000

CMD ["bundle", "exec", "rails", "server", "-b", "0.0.0.0", "-p", "3000"]
