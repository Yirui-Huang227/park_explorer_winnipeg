require 'open-uri'
require 'fileutils'
require 'faraday'
require 'json'
require 'securerandom'

class ParkImporter
  IMAGES_DIR = Rails.root.join('public', 'park_images')
  UNSPLASH_ACCESS_KEY = ENV['UNSPLASH_ACCESS_KEY']

  def self.call(row)
    name = row['Park Name']&.strip&.squish&.titleize
    return if name.blank?

    # 先查找已存在的 Park，如果不存在则初始化
    park = Park.find_or_initialize_by(park_name: name)

    # 更新或设置字段
    park.external_id           = row['Park ID']&.to_i
    park.location_description  = row['Location Description']&.strip
    park.park_category         = row['Park Category']&.strip
    park.neighbourhood         = row['Neighbourhood']&.strip
    park.total_area_in_hectares = row['Total Area in Hectares']&.to_f
    park.polygon               = row['Polygon']&.strip

    # 获取随机 park 图片（如果配置了 Unsplash key）
    if UNSPLASH_ACCESS_KEY.present?
      photographer_name, photographer_url, image_url, image_path =
        fetch_unsplash_park_image
      park.photographer_name = photographer_name
      park.photographer_url  = photographer_url
      park.image_url         = image_url
      park.image_path        = image_path
    end

    park.save!  # 保存，无论是新建还是更新
  end

  private

  def self.fetch_unsplash_park_image
    return [nil, nil, nil, nil] if UNSPLASH_ACCESS_KEY.blank?

    url = "https://api.unsplash.com/photos/random?query=park&client_id=#{UNSPLASH_ACCESS_KEY}"
    response = Faraday.get(url)
    data = JSON.parse(response.body)

    image_url = data.dig("urls", "small")
    photographer_name = data.dig("user", "name")
    photographer_url  = data.dig("user", "links", "html")
    image_path = download_image(image_url) if image_url.present?

    [photographer_name, photographer_url, image_url, image_path]
  rescue => e
    Rails.logger.error "Unsplash fetch failed: #{e.message}"
    [nil, nil, nil, nil]
  end

  def self.download_image(url)
    return nil if url.blank?

    FileUtils.mkdir_p(IMAGES_DIR) unless Dir.exist?(IMAGES_DIR)
    ext = ".jpg"
    safe_name = SecureRandom.hex(10)
    file_path = IMAGES_DIR.join("#{safe_name}#{ext}")

    URI.open(url) do |image|
      File.open(file_path, 'wb') { |f| f.write(image.read) }
    end

    "/park_images/#{safe_name}#{ext}"
  rescue => e
    Rails.logger.error "Download failed: #{e.message}"
    nil
  end
end