class ShopsController < ApplicationController
  def index
    @shops = Shop.all

    if params[:name].present?
      @shops = @shops.where("name LIKE ?", "%#{params[:name]}%")
    end

    if params[:prefecture].present?
      @shops = @shops.where(prefecture: params[:prefecture])
    end
  end

  def new
    @shop = Shop.new
  end

  def create
    @shop = Shop.new(shop_params)

    if @shop.save
      redirect_to shops_path, notice: "お店の登録が完了しました"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @shop = Shop.find(params[:id])

    @reviews = @shop.reviews
    @review_count = @reviews.count
    @recommend_count = @reviews.where(evaluation: true).count

    @recommend_rate = if @review_count.zero?
                        0
                      else
                        (@recommend_count.to_f / @review_count * 100).round
                      end
  end

  private

  def shop_params
    params.require(:shop).permit(:name, :prefecture, :address)
  end
end