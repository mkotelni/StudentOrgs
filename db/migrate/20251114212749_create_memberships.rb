class CreateMemberships < ActiveRecord::Migration[7.0]
  def change
    create_table :memberships do |t|
      t.references :student, null: false, foreign_key: true
      t.references :club, null: false, foreign_key: true
      t.string :role

      t.timestamps
    end
  end
end
