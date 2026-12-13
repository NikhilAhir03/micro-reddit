# Data model warmup

My plans for the four scenarios in the warmup. `id`, `created_at` and `updated_at` are on every
table, so they are left out.

## 1. Online learning platform

**Course**
- `title:string` [present, unique]
- `description:text` [present]
- has_many lessons

**Lesson**
- `title:string` [present, unique within its course]
- `body:text` [present]
- `position:integer` [present, so lessons keep their order]
- `course_id:integer` [present]
- belongs_to course

## 2. User profile with demographics

A user has exactly one profile, so the demographic data lives in its own table with a `user_id`
foreign key. City, state and country repeat across many users, so they get their own tables.

**User**
- `username:string`, `email:string` (already stored)
- has_one profile

**Profile**
- `user_id:integer` [present, unique]
- `birth_date:date` (store this instead of age, which changes every year)
- `gender:string` [optional, from a fixed list]
- `city_id:integer` [optional]
- belongs_to user, belongs_to city

**City** - `name:string` [present], `state_id:integer` - belongs_to state, has_many profiles

**State** - `name:string` [present], `country_id:integer` - belongs_to country, has_many cities

**Country** - `name:string` [present, unique] - has_many states

## 3. Virtual pinboard

**User** - `username:string` [present, unique], `email:string` [present, unique] - has_many pins,
has_many comments

**Pin**
- `image_url:string` [present, must be a URL]
- `description:text` [optional]
- `user_id:integer` [present]
- belongs_to user, has_many comments

**Comment**
- `body:text` [present]
- `user_id:integer` [present]
- `pin_id:integer` [present]
- belongs_to user, belongs_to pin (comments cannot reply to comments, so there is no parent)

## 4. Message board like Hacker News

**User** - `username:string` [present, unique] - has_many submissions, has_many comments

**Submission**
- `title:string` [present]
- `url:string` [present, must be a URL]
- `user_id:integer` [present]
- belongs_to user, has_many comments

**Comment**
- `body:text` [present]
- `user_id:integer` [present]
- `submission_id:integer` [present] - every comment, however deep, still points at its submission,
  so a whole thread can be loaded at once
- `parent_id:integer` [optional] - empty for a top-level comment, otherwise the comment it replies to
- belongs_to user, belongs_to submission
- belongs_to parent (class Comment, optional), has_many replies (class Comment, foreign key
  `parent_id`)

Following `parent_id` upwards tells a comment exactly where it sits in the tree.
