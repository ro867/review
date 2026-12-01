class ReviewsController < ActionController::Base
    def create
        @review = current_user.reviews.build(review_params)
        @review.shop_id = params[:shop_id]
        @review.save
        redirect_to shop_path(params[:shop_id])
    end

    private

    def review_params
        params.require(:review).permit(:recommended, :comment)
    end
end