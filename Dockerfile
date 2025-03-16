FROM ruby:3.4.2

RUN apt-get update -qq && apt-get install -y \
    nodejs \
    postgresql-client \
    libxml2-dev \
    libxslt-dev \
    sqlite3 \
    libsqlite3-dev \
    tzdata \
    git \
    build-essential

RUN gem install bundler:2.3.3

WORKDIR /app

COPY Gemfile Gemfile.lock ./

RUN bundle _2.3.3_ install

COPY . .

EXPOSE 3000

CMD ["rails", "server", "-b", "0.0.0.0"]

