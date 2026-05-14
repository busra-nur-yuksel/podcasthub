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
  def audio_analysis_metadata
    return {} unless audio_file.attached?

    return @audio_analysis_metadata if defined?(@audio_analysis_metadata)

    tempfile = nil
    source_path = if ActiveStorage::Blob.service.respond_to?(:path_for)
      path = ActiveStorage::Blob.service.send(:path_for, audio_file.blob.key)
      path if File.exist?(path)
    end

    unless source_path
      tempfile = Tempfile.new([audio_file.filename.base, audio_file.filename.extension_with_delimiter])
      tempfile.binmode
      tempfile.write(audio_file.download)
      tempfile.flush
      source_path = tempfile.path
    end

    movie = FFMPEG::Movie.new(source_path)
    @audio_analysis_metadata = {
      duration: movie.duration&.round,
      bit_rate: movie.bitrate&.to_i,
      sample_rate: movie.sample_rate&.to_i
    }.compact
  rescue StandardError
    {}
  ensure
    tempfile&.close!
  end

  def audio_duration
    audio_analysis_metadata[:duration] || audio_file.blob.metadata["duration"]
  end

  def audio_bit_rate
    audio_analysis_metadata[:bit_rate] || audio_file.blob.metadata["bit_rate"]
  end

  def audio_sample_rate
    audio_analysis_metadata[:sample_rate] || audio_file.blob.metadata["sample_rate"]
  end

  def audio_duration_formatted
    return unless audio_duration
    duration_seconds = audio_duration.to_f.round
    format("%d:%02d", duration_seconds / 60, duration_seconds % 60)
  end

  def audio_bit_rate_kbps
    return unless audio_bit_rate
    (audio_bit_rate.to_i / 1000.0).round(0)
  end

  def audio_sample_rate_khz
    return unless audio_sample_rate
    (audio_sample_rate.to_f / 1000.0).round(1)
  end

  def transcript_thumbnail
    return unless transcript.attached? && transcript.previewable?

    begin
      transcript.preview(resize_to_limit: [400, 600])
    rescue StandardError
      nil  # Önizleme oluşturulamıyorsa nil döndür
    end
  end
end