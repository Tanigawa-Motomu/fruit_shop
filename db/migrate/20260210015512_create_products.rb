class CreateProducts < ActiveRecord::Migration[8.0]
  def change
    create_table :products do |t|
      t.string :name, null:false    # 商品名
      t.integer :price, null:false  # 価格
      t.text :description           # 説明

      t.timestamps
    end
  end
end
