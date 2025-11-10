class CreateMatches < ActiveRecord::Migration[7.0]
  def change
    create_table :matches do |t|
      t.references :league, null: false, foreign_key: true
      t.references :home_team, null: false, foreign_key: { to_table: :teams }
      t.references :away_team, null: false, foreign_key: { to_table: :teams }
      t.date :match_date
      t.string :match_time
      t.string :round
      t.integer :home_score
      t.integer :away_score
      t.integer :home_halftime_score
      t.integer :away_halftime_score

      t.timestamps
    end
  end
end
