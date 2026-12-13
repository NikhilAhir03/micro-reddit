require "test_helper"

class PostTest < ActiveSupport::TestCase
  test "a post needs a title, a link and a user" do
    post = Post.new
    assert_not post.valid?
    assert_includes post.errors.full_messages, "Title can't be blank"
    assert_includes post.errors.full_messages, "Url can't be blank"
    assert_includes post.errors.full_messages, "User must exist"
  end

  test "the link must be a web address" do
    post = users(:alice).posts.build(title: "Bad link", url: "ftp://example.com")
    assert_not post.valid?
    post.url = "https://example.com/article"
    assert post.valid?
  end

  test "building through the user fills in the user id" do
    post = users(:alice).posts.build
    assert_equal users(:alice).id, post.user_id
  end

  test "a post knows its user and comments" do
    assert_equal users(:alice), posts(:odin).user
    assert_equal comments(:bob_on_odin), posts(:odin).comments.first
  end

  test "deleting a post deletes its comments" do
    assert_difference("Comment.count", -1) { posts(:odin).destroy }
  end
end
