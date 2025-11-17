class CommentsController < ApplicationController

  def index
    @post = Post.find(params[:post_id])
    @comments = @post.comments.where(parent_id: nil)
  
    respond_to do |format|
      format.turbo_stream do
        render partial: "comments/modal", formats: [:html], locals: { post: @post }
      end
      
      format.html { head :unprocessable_entity } # <== prevent fallback
    end
  end
   

  def new
    @post = Post.find(params[:post_id])
    @comment = @post.comments.new(parent_id: params[:parent_id])
  
    render partial: "comments/form", locals: { post: @post, comment: @comment }
  end
  
  
  def edit  
    @post = Post.find(params[:post_id])       
    @comment = @post.comments.find(params[:id]) 
  end
  

  def create
    @post = Post.find(params[:post_id])
    @comment = @post.comments.new(comment_params)
    @comment.user = current_user
  
    if @comment.save
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to post_path(@post), notice: "Comment added." }
      end
    else
      render partial: "comments/form", locals: { post: @post, comment: @comment }, status: :unprocessable_entity
    end
  end
  
  
  
  def update
    @post = Post.find(params[:post_id])
    @comment = @post.comments.find(params[:id])
  
    if @comment.update(comment_params)
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to post_comments_path(@post), notice: "Comment updated." }
      end
    else
      render :edit, status: :unprocessable_entity
    end
  end
  
  def destroy
    @post = Post.find(params[:post_id])
    @comment = @post.comments.find(params[:id])
    @comment.destroy
  
    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to post_comments_path(@post), notice: "Comment deleted successfully" }
    end
  end
  
  


  private

  def comment_params
    params.require(:comment).permit(:content, :parent_id)
  end 


end
