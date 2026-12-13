# Micro-Reddit

The data layer of a tiny Reddit clone, built for The Odin Project's
[Micro-Reddit](https://www.theodinproject.com/lessons/ruby-on-rails-micro-reddit) project. There is
no front end: the models are meant to be used from the Rails console.

My answers to the data modelling warmup are in [docs/data_models.md](docs/data_models.md).

## Models

| Model | Columns | Validations | Associations |
| --- | --- | --- | --- |
| `User` | `username`, `email` | both present and unique (ignoring case); username 3-20 letters, numbers or underscores; email must look like an email | has_many posts, has_many comments |
| `Post` | `title`, `url`, `body`, `user_id` | title present (max 300); url present and starting with http(s)://; body max 10,000 | belongs_to user, has_many comments |
| `Comment` | `body`, `user_id`, `post_id` | body present (max 10,000); user and post must exist | belongs_to user, belongs_to post |

Usernames and emails also have unique indexes in the database.

## Try it in the console

```ruby
u1 = User.create!(username: "alice", email: "alice@example.com")
p1 = u1.posts.create!(title: "The Odin Project", url: "https://www.theodinproject.com")
u2 = User.create!(username: "bob", email: "bob@example.com")
c1 = u2.comments.create!(post: p1, body: "Thanks for sharing!")

u2.comments.first   # => c1
c1.user             # => u2
p1.comments.first   # => c1
c1.post             # => p1

User.new.tap(&:valid?).errors.full_messages
# => ["Username can't be blank", "Username is too short (minimum is 3 characters)", ...]
```

## Run it

```bash
bundle install
bin/rails db:prepare
bin/rails console
bin/rails test
```

The model tests and RuboCop run on GitHub Actions after every push.
