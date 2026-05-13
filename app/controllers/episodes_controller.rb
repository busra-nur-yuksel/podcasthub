class EpisodesController < ApplicationController
  before_action :set_episode, only: %i[ show destroy delete_attachment ]

  def index
    @episodes = Episode.with_attached_audio_file.with_attached_gallery_images.all
  end

  def show
  end

  def new
    @episode = Episode.new
  end

  def create
    @episode = Episode.new(episode_params)

    if @episode.save
      redirect_to @episode, notice: "Bölüm başarıyla oluşturuldu."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    @episode.destroy!
    redirect_to episodes_path, notice: "Bölüm başarıyla silindi.", status: :see_other
  end

  def delete_attachment
    @attachment = ActiveStorage::Attachment.find(params[:attachment_id])
    @attachment.purge
    redirect_back fallback_location: @episode, notice: "Dosya silindi."
  end

  private

  def set_episode
    @episode = Episode.find(params[:id])
  end

  def episode_params
    params.require(:episode).permit(:title, :season_number, :episode_number, :podcast_id, :audio_file, :transcript, gallery_images: [])
  end
end