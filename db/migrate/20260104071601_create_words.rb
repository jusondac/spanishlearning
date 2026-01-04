class CreateWords < ActiveRecord::Migration[8.0]
  def change
    create_table :words do |t|
      t.string :spanish
      t.string :english
      t.references :part, null: false, foreign_key: true

      t.timestamps
    end
  end
end
