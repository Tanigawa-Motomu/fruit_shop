class ProductsController < ApplicationController
  # index・showアクション以外は管理者のみアクセス可能
  before_action :check_admin, except: [:index, :show]

  # 新規登録画面
  def new
    @product = Product.new  # 登録用の空インスタンス
  end

  # 登録処理
  def create
    @product = Product.new(product_params) # 新しい商品インスタンスを作成
    if @product.save
      redirect_to products_path  # 成功ならトップページへ
    else
      render :new, status: :unprocessable_entity  # 失敗なら新規登録を再表示
    end
  end

  # 一覧画面
  def index
    @products = Product.all
  end

  # 詳細画面
  def show
    @product = Product.find(params[:id])
  end

  # 編集画面
  def edit
    @product = Product.find(params[:id])
  end

  # 更新処理
  def update
    product = Product.find(params[:id])

    if product.update(product_params)
      redirect_to product_path(product.id)
    else
      render :edit
    end
  end

  def destroy
    product = Product.find(params[:id])
    product.delete
    redirect_to root_path
  end

  private
    # 商品パラメータ
    def product_params
      params.require(:product).permit(:name, :price, :description)
    end

    # 管理者確認メソッド
    def check_admin
      unless current_user.admin_flg
        # 管理者でない場合、商品一覧ページにリダイレクト
        redirect_to products_path, alert: '管理者権限が必要です。'
      end
    end
end
