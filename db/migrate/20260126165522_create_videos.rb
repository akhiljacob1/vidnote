class CreateVideos < ActiveRecord::Migration[8.0]
  def change
    create_table :videos do |t|
      t.string :mux_playback_id, null: false
      t.string :title, null: false

      t.timestamps
    end
  end
end
