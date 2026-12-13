#!/usr/bin/env bash
# One-time setup: creates the Rails app around the files already in this
# repository, then commits the result. It removes itself when it is done.
set -euo pipefail
APP_NAME=micro-reddit
RAILS_NEW_OPTIONS=""
COMMIT_MESSAGE="Create the micro-reddit app with users, posts and comments"

APP_NAME="${APP_NAME:?}"
gem install rails --no-document
rails new "/tmp/gen/$APP_NAME" --skip-docker --skip-kamal --skip-thruster --skip-ci $RAILS_NEW_OPTIONS
rsync -a --ignore-existing --exclude .git "/tmp/gen/$APP_NAME/" ./
bundle install

bin/rails generate migration CreateUsers username:string:uniq email:string:uniq
sleep 1
bin/rails generate migration CreatePosts title:string url:string body:text user:references
sleep 1
bin/rails generate migration CreateComments body:text user:references post:references
sleep 1

bin/rails db:migrate
bin/rubocop -A || true
bin/rails db:test:prepare
bin/rails test

rm -f bootstrap.sh
git config user.name "NikhilAhir03"
git config user.email "nikhilgoziya25@gmail.com"
git add -A
git commit -m "$COMMIT_MESSAGE"
git push
