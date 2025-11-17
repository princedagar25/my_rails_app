class HomeController < ApplicationController

  def index
    @users = User.joins(:posts)
                 .select("users.*, COUNT(posts.id) AS posts_count ")
                 .group("users.id")
  end

end
