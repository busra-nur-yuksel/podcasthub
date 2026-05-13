json.extract! episode, :id, :podcast_id, :title, :season_number, :episode_number, :created_at, :updated_at
json.url episode_url(episode, format: :json)
