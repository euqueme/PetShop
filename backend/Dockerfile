FROM ruby:3.2.0-alpine

WORKDIR /app

# Instalar dependencias del sistema
RUN apk add --no-cache \
  build-base \
  postgresql-dev \
  nodejs \
  npm \
  git

# Copiar Gemfile
COPY Gemfile Gemfile.lock ./

# Instalar gemas
RUN bundle install --without development test

# Copiar código
COPY . .

# Compilar assets
RUN bundle exec rails assets:precompile

# Exponer puerto
EXPOSE 3000

# Comando por defecto
CMD ["bundle", "exec", "puma", "-c", "config/puma.rb"]
