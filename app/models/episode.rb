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

  def audio_metadata
    return {} unless audio_file.attached? && audio_file.blob.metadata.present?

    audio_file.blob.metadata.with_indifferent_access
  end

  def audio_size_mb
    return unless audio_file.attached?

    (audio_file.byte_size.to_f / 1.megabyte).round(2)
  end

  def audio_content_type
    audio_file.content_type if audio_file.attached?
  end

  def audio_duration_seconds
    value = audio_metadata[:duration] || audio_metadata["duration"]
    return unless value

    value.to_f.round
  end

  def audio_duration_formatted
    seconds = audio_duration_seconds || duration_in_seconds
    minutes = seconds / 60
    sec = seconds % 60
    format("%02d:%02d", minutes, sec)
  end

  def audio_bit_rate_kbps
    value = audio_metadata[:bit_rate] || audio_metadata["bit_rate"]
    return unless value

    (value.to_i / 1000.0).round(0)
  end

  def audio_sample_rate_khz
    value = audio_metadata[:sample_rate] || audio_metadata["sample_rate"]
    return unless value

    (value.to_f / 1000.0).round(1)
  end

  def safe_transcript_preview
    if transcript.attached? && transcript.previewable?
      transcript.preview(resize_to_limit: [200, 300])
    end
  rescue StandardError
    nil
  end
end