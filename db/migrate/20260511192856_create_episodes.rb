class CreateEpisodes < ActiveRecord::Migration[8.1]
  def change
    create_table :episodes do |t|
      t.references :podcast, null: false, foreign_key: true
      t.string :title
      t.integer :season_number
      t.integer :episode_number

      t.timestamps
    end
  end
end
