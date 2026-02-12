# frozen_string_literal: true

class CreateSystemLaunches < ActiveRecord::Migration[8.0]
  def change
    create_table :system_launches do |t|
      t.datetime :started_at, null: false
      t.string :hostname
      t.integer :pid
      t.string :rails_env
      t.string :ruby_version

      t.timestamps
    end

    add_index :system_launches, :started_at
  end
end
