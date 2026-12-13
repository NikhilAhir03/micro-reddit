require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "a user with a username and email is valid" do
    assert User.new(username: "carol", email: "carol@example.com").valid?
  end

  test "a blank user is not valid and explains why" do
    user = User.new
    assert_not user.valid?
    assert_includes user.errors.full_messages, "Username can't be blank"
    assert_includes user.errors.full_messages, "Email can't be blank"
  end

  test "usernames are 3 to 20 letters, numbers or underscores" do
    assert_not User.new(username: "ab", email: "ab@example.com").valid?
    assert_not User.new(username: "a" * 21, email: "long@example.com").valid?
    assert_not User.new(username: "no spaces", email: "space@example.com").valid?
  end

  test "usernames and emails are unique, ignoring case" do
    assert_not User.new(username: "ALICE", email: "new@example.com").valid?
    assert_not User.new(username: "newname", email: "Alice@Example.com").valid?
  end

  test "emails must look like emails" do
    assert_not User.new(username: "carol", email: "not-an-email").valid?
  end

  test "a user has posts and comments" do
    assert_includes users(:alice).posts, posts(:odin)
    assert_includes users(:bob).comments, comments(:bob_on_odin)
  end
end
