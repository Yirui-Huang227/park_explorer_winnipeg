class CreateParkAssets < ActiveRecord::Migration[8.1]
  def change
    create_table :park_assets do |t|
      t.references :park, null: false, foreign_key: true
      t.references :asset_type, null: false, foreign_key: true

      t.timestamps
    end
  end
end
