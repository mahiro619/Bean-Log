class CommentsController < ApplicationController
  before_action :authenticate_user! # ログインしているユーザーのみに許可

  def create
    # どの投稿(Bean)へのコメントか、URLからIDを取得
    bean = Bean.find(params[:bean_id])
    # ログイン中のユーザー(current_user)のコメントとして、データをpostする
    comment = bean.comments.build(comment_params)
    comment.user_id = current_user.id

    if comment.save
      flash[:success] = "コメントしました"
      redirect_back(fallback_location: root_path) # 直前のページに戻る
    else
      flash[:alert] = "コメントできませんでした"
      redirect_back(fallback_location: root_path)
    end
  end

  private

  def comment_params
    params.require(:comment).permit(:content)
  end
end