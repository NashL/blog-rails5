# Blog API with Rails 5

A JSON API for publishing posts and managing comments. Rails runs in API-only mode, Active Record stores the data in PostgreSQL, and Devise handles registration and login.

## Posts and comments

Both resources support listing, reading, creating, updating and deleting records. The [routes](config/routes.rb) nest comments under their parent post.

| Resource | Collection | Individual record | Required fields on creation |
| --- | --- | --- | --- |
| [Posts](app/controllers/posts_controller.rb) | `/posts` | `/posts/:id` | `post.title`, `post.content` |
| [Comments](app/controllers/comments_controller.rb) | `/posts/:post_id/comments` | `/posts/:post_id/comments/:id` | `comment.name`, `comment.description` |

For example, an authenticated client can add a comment to an existing post with `POST /posts/:post_id/comments` and the following JSON body.

```json
{
  "comment": {
    "name": "Alex",
    "description": "Could you share a code example?"
  }
}
```

The controller creates the comment through `@post.comments` and returns the record with status `201`. It also scopes lookups to that association. Looking up a comment under the wrong post triggers a `404` through the [shared error handler](app/controllers/concerns/exception_handler.rb). Validation failures return `422`, and successful updates and deletions return `204`. Deleting a [post](app/models/post.rb) removes its comments.

## Authentication and access

- `POST /signup` and `POST /login` accept `email` and `password` under `user`. [Devise JWT](config/initializers/devise.rb) is configured to issue a token on login, expire it after one day and revoke it on `DELETE /logout`.
- [ApplicationController](app/controllers/application_controller.rb) requires authentication for posts and comments. Access is shared across authenticated users. Neither the controllers nor the [schema](db/schema.rb) assign ownership to individual accounts.

## Local setup and tests

The [lockfile](Gemfile.lock) records Ruby 2.5.0, Rails 5.2.0 and Bundler 1.16.3. Check the PostgreSQL settings in [database.yml](config/database.yml) and set `DEVISE_JWT_SECRET_KEY` in your environment. Use fresh local databases. The [RSpec setup](spec/rails_helper.rb) truncates tables in the test database before the suite.

From the repository root, follow the dependency and database steps in [bin/setup](bin/setup), then run the specs.

```sh
bundle install
bin/rails db:setup
bundle exec rspec
```

The [request specs](spec/requests) cover account endpoints and resource responses. The [model specs](spec/models) check validations and associations. Local setup and test results are unverified.
