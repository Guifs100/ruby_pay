# syntax = docker/dockerfile:1
ARG RUBY_VERSION=3.3.0
FROM registry.docker.com/library/ruby:$RUBY_VERSION-slim

WORKDIR /rails

# Instala pacotes do sistema e compiladores para gems nativas (pg, date, bcrypt, debug)
RUN apt-get update -qq && \
    apt-get install --no-install-recommends -y \
    build-essential \
    git \
    curl \
    libpq-dev \
    libvips \
    pkg-config \
    postgresql-client && \
    rm -rf /var/lib/apt/lists /var/cache/apt/archives

# Configura o Bundler para desenvolvimento e testes (sem travas de produção)
ENV BUNDLE_PATH="/usr/local/bundle" \
    BUNDLE_BIN="/usr/local/bundle/bin" \
    PATH="${BUNDLE_BIN}:${PATH}"

# Cria o usuário rails e garante permissão de escrita na pasta de gems
RUN useradd rails --create-home --shell /bin/bash && \
    mkdir -p /usr/local/bundle && \
    chown -R rails:rails /rails /usr/local/bundle

USER rails:rails

EXPOSE 3000
CMD ["bundle", "exec", "rails", "server", "-b", "0.0.0.0"]
