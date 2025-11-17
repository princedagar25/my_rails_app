class LikesController < ApplicationController

  before_action :set_post , only: %i[ index create destroy ]

  def index
    @likes =  @post.likes.includes(:user)
  end
  
  def create
    @like = Like.create(user_id: current_user.id , post_id: @post.id )
    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to posts_path }
    end
  end

  def destroy
    @like = current_user.likes.find_by(post_id: @post.id)
    @like.destroy if @like 
    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to posts_path }
    end
  end

  private

  def set_post
    @post = Post.find(params[:post_id])
  end


end
