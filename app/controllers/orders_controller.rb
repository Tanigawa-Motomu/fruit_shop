class OrdersController < ApplicationController
  def new
    @order = Order.new # 新しいオブジェクト
    @product = Product.find(params[:product_id]) # urlから商品取得
  end

  def confirm
  end
end
