ARG RUBY_VERSION=3.4.8
FROM ruby:${RUBY_VERSION}-slim

WORKDIR /app

# Install dependencies
RUN apt-get update -qq && \
    apt-get install --no-install-recommends -y \
    build-essential \
    libpq-dev \
    git \
    && rm -rf /var/lib/apt/lists/*

# Install gems
COPY Gemfile Gemfile.lock ./
RUN bundle install --jobs 4

# Copy application
COPY . .

# Precompile bootsnap
RUN bundle exec bootsnap precompile app/ lib/

EXPOSE 3000

CMD ["bin/rails", "server", "-b", "0.0.0.0"]
