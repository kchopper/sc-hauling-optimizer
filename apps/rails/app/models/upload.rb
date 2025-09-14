class Upload < ApplicationRecord
  belongs_to :user, optional: true

  has_many :missions, dependent: :destroy
  has_one :route, dependent: :destroy

  enum :status, {
    processing: "processing",
    needs_review: "needs_review",
    done: "done",
    failed: "failed"
  }, prefix: true
end

