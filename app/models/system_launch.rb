class SystemLaunch < ApplicationRecord
  validates :started_at, presence: true
end
