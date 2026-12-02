FROM ruby:3.3-slim AS builder
RUN apt-get update \
    && apt-get install -y --no-install-recommends build-essential git \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /srv/wuc.me
COPY Gemfile Gemfile.lock ./
RUN bundle install
COPY . .
RUN JEKYLL_ENV=production bundle exec jekyll build

FROM nginx:alpine
EXPOSE 80
COPY --from=builder /srv/wuc.me/_site /usr/share/nginx/html
