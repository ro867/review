class ReviewsController < ApplicationController
  before_action :authenticate_user!, only: %i[new create edit update destroy]
  before_action :set_shop, only: %i[new create edit update destroy]
  before_action :set_review, only: %i[edit update destroy]
  before_action :authorize_review!, only: %i[edit update destroy]

  def new
    @review = Review.new
  end

  def create
    @review = current_user.reviews.build(review_params)
    @review.shop = @shop

    if @review.save
        redirect_to shops_path, notice: "レビューを投稿しました"
    else
        render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
      if @review.update(review_params)
        redirect_to @shop, notice: 'レビューを更新しました'
      else
        render :edit, status: :unprocessable_entity
      end
  end

  def destroy
      @review.destroy
      redirect_to shop_path(@shop), 
                  notice: 'レビューを削除しました', 
                  status: :see_other
  end


  private

    def set_shop
      @shop = Shop.find(params[:shop_id])
    end

    def set_review
      @review = @shop.reviews.find(params[:id])
    end


  def review_params
    params.require(:review).permit(:evaluation, :comment)
  end

  def authorize_review!
    unless @review.user == current_user
      redirect_to @shop, alert: '権限がありません'
    end
  end
end