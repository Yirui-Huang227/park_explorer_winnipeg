class CreateParks < ActiveRecord::Migration[8.1]
  def change
    create_table :parks do |t|
      t.integer :external_id
      t.string :park_name
      t.string :location_description
      t.string :park_category
      t.string :neighbourhood
      t.float :total_area_in_hectares
      t.text :polygon
      t.string :photographer_name
      t.string :photographer_url

      t.timestamps
    end
  end
end
