class MypageController < ApplicationController
  # ログインユーザのみアクセス許可
  before_action :authenticate_user!

  def show
    @user = User.find(params[:id]) # 指定IDのユーザ情報取得
  end

  private

  # 許可するユーザのパラメータ
  def user_params
    params.require(:user).permit(:name, :email, :admin_flg)
  end
end
