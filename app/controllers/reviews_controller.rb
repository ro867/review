class ReviewsController < ApplicationController
  before_action :authenticate_user!, only: %i[new create]

  def new
    @shop = Shop.find(params[:shop_id])
    @review = Review.new
  end

  def create
    @shop = Shop.find(params[:shop_id])
    @review = current_user.reviews.build(review_params)
    @review.shop = @shop

    if @review.save
        redirect_to shops_path, notice: "レビューを投稿しました"
    else
        render :new, status: :unprocessable_entity
    end
  end

  private

  def review_params
    params.require(:review).permit(:evaluation, :comment)
  end
end