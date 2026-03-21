class CommentsController < ApplicationController
  before_action :authenticate_user!

  def create
    @post = Post.find(params[:post_id])
    @comment = @post.comments.build(comment_params)
    @comment.user = current_user

    if @comment.save
      redirect_to @post, notice: "Комментарий добавлен!"
    else
      redirect_to @post, alert: "Ошибка — комментарий не сохранён"
    end
  end

  def destroy
    @comment = Comment.find(params[:id])
    if @comment.user == current_user
      @comment.destroy
      redirect_to Post.find(params[:post_id]), notice: "Комментарий удалён"
    else
      redirect_to root_path, alert: "Нет доступа"
    end
  end

  private

  def comment_params
    params.require(:comment).permit(:body)
  end
end
