class Podcast < ApplicationRecord
  # Podcast ile Episode arasındaki bağı kuran kritik satır:
  has_many :episodes, dependent: :destroy

  # Podcast için ses dosyası:
  has_one_attached :audio_file

  # Podcast için transcript dosyası:
  has_one_attached :transcript

  # Active Storage kapak resmi tanımı:
  has_one_attached :cover_image do |attachable|
    attachable.variant :thumb, resize_to_fill: [200, 200]
    attachable.variant :header, resize_to_limit: [800, 400]
  end

  # Active Storage Previewing: PDF transcript için önizleme oluşturma
  def transcript_thumbnail
    return unless transcript.attached? && transcript.previewable?

    begin
      transcript.preview(resize_to_limit: [400, 600])
    rescue StandardError
      nil  # Önizleme oluşturulamıyorsa nil döndür
    end
  end
end