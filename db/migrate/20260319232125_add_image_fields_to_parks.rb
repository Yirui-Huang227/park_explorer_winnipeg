class AddImageFieldsToParks < ActiveRecord::Migration[8.1]
  def change
    add_column :parks, :image_path, :string
    add_column :parks, :image_url, :string
  end
end
