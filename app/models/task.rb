class Task < ApplicationRecord
  enum status: { not_started: "not_started", in_progress: "in_progress", completed: "completed" }

  validates :title, presence: true
  validates :description, presence: true

  after_initialize :set_default_status, if: :new_record?

  private

  def set_default_status
    self.status ||= "not_started"
  end
end
