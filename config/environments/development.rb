require "active_support/core_ext/integer/time"

Rails.application.configure do
  # Windows üzerinde Puma'nın sürekli restart olmasını engellemek için
  # dosya izleyiciyi standart (non-evented) moda çekiyoruz.
  config.file_watcher = ActiveSupport::FileUpdateChecker

  # Kod değişikliklerinin anında yansımasını (reloading) Windows sinyal hatalarını
  # engellemek adına kapatıyoruz. (Sunum sırasında gerekirse sunucuyu manuel restart edebilirsin)
  config.enable_reloading = false

  # Eager load kapalı kalmalı.
  config.eager_load = false

  # Hata raporlarını detaylı göster.
  config.consider_all_requests_local = true

  # Server zamanlamasını etkinleştir.
  config.server_timing = true

  # Caching ayarları (Eğer 'rails dev:cache' çalıştırılırsa aktif olur)
  if Rails.root.join("tmp/caching-dev.txt").exist?
    config.action_controller.perform_caching = true
    config.action_controller.enable_fragment_cache_logging = true
    config.public_file_server.headers = { "cache-control" => "public, max-age=#{2.days.to_i}" }
  else
    config.action_controller.perform_caching = false
  end

  # Cache için hafızayı kullan.
  config.cache_store = :memory_store

  # --- ACTIVE STORAGE AYARLARI ---
  config.active_storage.service = :local
  config.active_storage.variant_processor = :vips
  config.active_storage.track_variants = true

  # Mailer ayarları
  config.action_mailer.raise_delivery_errors = false
  config.action_mailer.perform_caching = false
  config.action_mailer.default_url_options = { host: "localhost", port: 3000 }

  # Loglama ve Debug ayarları
  config.active_support.deprecation = :log
  config.active_record.migration_error = :page_load
  config.active_record.verbose_query_logs = true
  config.active_record.query_log_tags_enabled = true
  
  # Arka plan işlerini (Active Job) Windows'ta çakışmaması için 'inline' yapıyoruz.
  config.active_job.queue_adapter = :inline

  # Görünüm dosyalarını (views) izle.
  config.action_view.annotate_rendered_view_with_filenames = true

  # Kontrolcü hatalarını yakala.
  config.action_controller.raise_on_missing_callback_actions = true
end