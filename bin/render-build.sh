#!/usr/bin/env bash
set -o errexit
set -o pipefail

echo "Installing dependencies..."
bundle install

echo "Precompiling assets..."
bundle exec rails assets:precompile

echo "Cleaning old assets..."
bundle exec rails assets:clean

echo "Preparing database..."
bundle exec rails db:prepare

echo "Build completed successfully."
