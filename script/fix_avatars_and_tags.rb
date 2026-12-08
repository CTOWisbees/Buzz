require 'tmpdir'

puts "=== 1. Removing redundant BSE/IPO tags & configuring sidebar tags ==="
SiteSetting.default_navigation_menu_tags = "wisbees"

%w[bse-ipo live-ipo closed-ipo].each do |tag_name|
  tag = Tag.find_by(name: tag_name)
  if tag
    removed = TopicTag.where(tag_id: tag.id).delete_all
    tag.destroy!
    puts "Removed tag '#{tag_name}' (#{removed} topic links deleted)"
  end
end

# Ensure wisbees tag topic_count is synced accurately
if (wisbees_tag = Tag.find_by(name: "wisbees"))
  count = TopicTag.joins(:topic).where(tag_id: wisbees_tag.id, topics: { deleted_at: nil }).count
  wisbees_tag.update_columns(public_topic_count: count, staff_topic_count: count)
  puts "Synced 'wisbees' tag count: #{count}"
end

puts "\n=== 2. Pre-generating OptimizedImage avatar thumbnails (fixing grey silhouette fallback) ==="
SiteSetting.use_site_small_logo_as_system_avatar = false

avatar_upload_ids = (User.where.not(uploaded_avatar_id: nil).pluck(:uploaded_avatar_id) + [13, 14, 19, 20, 23]).uniq.compact
sizes = (Discourse.avatar_sizes + [24, 32, 48, 60, 64, 72, 96, 120, 144, 192, 240, 288]).uniq.sort
store = Discourse.store

Dir.mktmpdir("wisbees-avatars-") do |tmpdir|
  avatar_upload_ids.each do |uid|
    upload = Upload.find_by(id: uid)
    next unless upload
    orig_path = store.path_for(upload)
    unless orig_path && File.exist?(orig_path)
      puts "  Skipping Upload ##{uid}: file not found at #{orig_path}"
      next
    end

    created_for_upload = 0
    sizes.each do |sz|
      ext = ".#{upload.extension.presence || 'png'}"
      existing = OptimizedImage.find_by(upload_id: upload.id, width: sz, height: sz, extension: ext)
      if existing && existing.url.present? && existing.version == OptimizedImage::VERSION
        opt_path = store.path_for(existing)
        next if opt_path && File.exist?(opt_path)
        existing.destroy!
      elsif existing
        existing.destroy!
      end

      out_tmp = File.join(tmpdir, "u#{upload.id}_#{sz}#{ext}")
      ok = system(
        "magick",
        "#{orig_path}[0]",
        "-auto-orient",
        "-gravity", "center",
        "-background", "transparent",
        "-thumbnail", "#{sz}x#{sz}^",
        "-extent", "#{sz}x#{sz}",
        out_tmp
      )
      unless ok && File.exist?(out_tmp) && File.size(out_tmp) > 0
        puts "  WARNING: magick failed for Upload ##{uid} size #{sz}"
        next
      end

      thumb = OptimizedImage.create!(
        upload_id: upload.id,
        sha1: Upload.generate_digest(out_tmp),
        extension: ext,
        width: sz,
        height: sz,
        url: "",
        filesize: File.size(out_tmp),
        version: OptimizedImage::VERSION
      )
      File.open(out_tmp, "rb") do |f|
        url = store.store_optimized_image(f, thumb, nil, secure: upload.secure?)
        if url.present?
          thumb.update_columns(url: url)
          created_for_upload += 1
        else
          thumb.destroy!
        end
      end
    end
    puts "  Upload ##{upload.id} (#{upload.original_filename}): generated #{created_for_upload} avatar sizes"
  end
end

puts "\n=== 3. Updating Groww Dashboard Theme Component ==="
load Rails.root.join("script/install_groww_ipo_dashboard.rb").to_s

puts "\nAll avatar thumbnails, sidebar tags, and dynamic dashboard updates applied!"

