require "test_helper"

class CommentTest < ActiveSupport::TestCase
  test "a comment needs a body, a user and a post" do
    comment = Comment.new
    assert_not comment.valid?
    assert_includes comment.errors.full_messages, "Body can't be blank"
    assert_includes comment.errors.full_messages, "User must exist"
    assert_includes comment.errors.full_messages, "Post must exist"
  end

  test "a second user can comment on the first user's post" do
    comment = users(:bob).comments.create!(post: posts(:odin), body: "Great find")
    assert_equal users(:bob), comment.user
    assert_equal posts(:odin), comment.post
    assert_includes posts(:odin).comments, comment
  end

  test "the console checks from the assignment work" do
    u2 = users(:bob)
    c1 = u2.comments.first
    assert_equal u2, c1.user
    p1 = posts(:odin)
    assert_equal c1, p1.comments.first
    assert_equal p1, c1.post
  end
end
