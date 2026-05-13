class Episode < ApplicationRecord
  belongs_to :podcast

  # Active Storage Tanımları
  has_one_attached :audio_file
  has_one_attached :transcript
  has_many_attached :gallery_images do |attachable|
    attachable.variant :thumb, resize_to_fill: [200, 200]
    attachable.variant :large, resize_to_limit: [800, 800]
  end

  # Ses dosyası süresini çekme
  def duration_in_seconds
    return 0 unless audio_file.attached? && audio_file.blob.metadata[:duration]
    audio_file.blob.metadata[:duration].to_i
  end

  def duration_formatted
    seconds = duration_in_seconds
    minutes = seconds / 60
    sec = seconds % 60
    format("%02d:%02d", minutes, sec)
  end

  def safe_transcript_preview
    if transcript.attached? && transcript.previewable?
      transcript.preview(resize_to_limit: [200, 300])
    end
  rescue StandardError
    nil
  end
end