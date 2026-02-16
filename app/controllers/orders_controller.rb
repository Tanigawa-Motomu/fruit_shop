class OrdersController < ApplicationController
  def new
    @order = Order.new # 新しいオブジェクト
    @product = Product.find(params[:product_id]) # urlから商品取得
  end

  def index
    @orders = current_user.orders.all
  end

  # 注文確認
  def confirm
    @order = Order.new(order_params)  # フォームから送信された注文情報を取得
    @product = Product.find(order_params[:product_id])  # 注文対象の商品を取得
    @order.user = current_user  # ログインユーザを注文に紐づけ

    if @order.valid?
      @order.total_price = cal_total_price(@product.price, @order.count)  # 合計金額を計算して設定
    else
      # バリデーションNGなら入力画面に戻る
      render :new and return 
    end
  end

  # 注文登録
  def create
    @order = Order.new(order_params)
    @order.user_id = current_user.id

    if @order.save
      redirect_to complete_order_path(@order)
    else
      @product = Product.find(@order.product_id)
      redirect_to new_order_path(product_id: @order.product_id)
    end
  end

  # 注文完了
  def complete
    @order = Order.find(params[:id])
    @product = Product.find(@order.product_id)
  end

  private 

    def order_params
      params.require(:order).permit(:total_price, :address, :count, :product_id)
    end

    def cal_total_price(price, count)
      return price * count
    end
end
