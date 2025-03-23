FROM ruby:3.4.2

RUN apt-get update -qq && apt-get install -y \
    nodejs \
    default-mysql-client \
    postgresql-client \
    libxml2-dev \
    libxslt-dev \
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

