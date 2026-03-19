class CreateParkFeatures < ActiveRecord::Migration[8.1]
  def change
    create_table :park_features do |t|
      t.references :park, null: false, foreign_key: true
      t.references :feature, null: false, foreign_key: true

      t.timestamps
    end
  end
end
