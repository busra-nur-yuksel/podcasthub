class PodcastsController < ApplicationController
  before_action :set_podcast, only: %i[ show destroy ]

  # GET /podcasts
  def index
    @podcasts = Podcast.all
  end

  # GET /podcasts/1
  def show
    # Podcast'e ait bölümleri de burada listelemek için:
    @episodes = @podcast.episodes
    
    # Eğer analyze parametresi varsa, PDF'i hemen analiz et (synchronous)
    if params[:analyze] == 'true' && @podcast.transcript.attached?
      begin
        # Hemen analiz et
        @podcast.transcript.analyze if !@podcast.transcript.analyzed?
        
        # Analiz tamamlandıktan sonra, force preview oluştur
        if @podcast.transcript.previewable?
          @podcast.transcript.preview(resize_to_limit: [300, 300]).processed
        end
        
        @preview_generated = true
      rescue ActiveStorage::UnpreviewableError, StandardError => e
        Rails.logger.error("PDF Preview Error: #{e.message}")
        @preview_error = true
      end
    end
  end

  # GET /podcasts/new
  def new
    @podcast = Podcast.new
  end

  # POST /podcasts
  def create
    @podcast = Podcast.new(podcast_params)

    if @podcast.save
      redirect_to podcasts_path, notice: "Podcast başarıyla oluşturuldu."
    else
      render :new, status: :unprocessable_entity
    end
  end

  # DELETE /podcasts/1
  def destroy
    @podcast.destroy!
    redirect_to podcasts_path, notice: "Podcast silindi.", status: :see_other
  end

  private

  def set_podcast
    @podcast = Podcast.find(params[:id])
  end

  def podcast_params
    params.require(:podcast).permit(:title, :description, :audio_file, :transcript, :cover_image)
  end
end