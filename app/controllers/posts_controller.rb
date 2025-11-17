class PostsController < ApplicationController
  before_action :set_post, only: %i[show edit update destroy]
  before_action :authorize_post_access, only: [:show ]
  before_action :access_denied , only: %i[ edit update destroy ]
  
  def index
    if params[:user_id]
      @user = User.find(params[:user_id])
  
      unless current_user == @user || current_user.following?(@user)
        redirect_to root_path, alert: "Access denied"
        return
      end
  
      @posts = @user.posts
    else
      # Show own posts + followed users' posts
      visible_user_ids = current_user.following_ids + [current_user.id]
      @posts = Post.where(user_id: visible_user_ids).includes(:user)
    end
  end
  

  

  def show
  end

  def new
    @post = Post.new
  end
  
  def create
    @post = current_user.posts.build(post_params)
    if @post.save
      redirect_to @post
    else
      render :new, status: :unprocessable_entity
    end
  end  
  
  def edit
  end

  def update
    if post_params[:featured_image].present? && @post.featured_image.attached?
      @post.featured_image.purge
    end

    if @post.update(post_params)
      redirect_to @post
    else
      render :edit, status: :unprocessable_entity
    end
  end


  def destroy
    @post.featured_image.purge if @post.featured_image.attached?
    @post.destroy
    redirect_to posts_path , notice: "Post was successfully deleted."
  end 
  
  private

  def set_post
    @post = Post.find(params[:id])
  end
  
  def post_params
    params.require(:post).permit(:name, :body, :featured_image )
  end
  
  def access_denied
    unless current_user == @post.user
      redirect_to root_path, alert: "Access denied " 
    end
  end


  def authorize_post_access
    unless current_user == @post.user  || current_user.following?(@post.user)
      redirect_to root_path, alert: "Access denied "
    end 
  end

  
end
