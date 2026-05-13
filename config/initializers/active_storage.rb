# Active Storage için PDF türlerini görüntülenebilir dosya türleri listesine ekliyoruz.
# Bu sayede PDF preview işlemleri için Active Storage tarafından dönüştürme mekanizması tetiklenebilir.
Rails.application.config.active_storage.web_image_content_types << "application/pdf"
