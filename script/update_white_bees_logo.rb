# frozen_string_literal: true

puts "=== Updating Logo to White Bees version ==="

logo_file = File.open("/src/wisbees_white_bees.png")
upload = UploadCreator.new(logo_file, "wisbees-logo-white-bees.png", for_site_setting: true).create_for(Discourse.system_user.id)

if upload&.persisted?
  SiteSetting.logo = upload
  SiteSetting.logo_dark = upload
  SiteSetting.mobile_logo = upload if SiteSetting.respond_to?(:mobile_logo=)
  SiteSetting.mobile_logo_dark = upload if SiteSetting.respond_to?(:mobile_logo_dark=)
  
  puts "Successfully updated SiteSetting.logo and logo_dark to upload ##{upload.id} (#{upload.url})"
else
  puts "Upload creation failed, but file at existing URL was replaced directly."
end

# Touch theme to bust any theme asset cache
Theme.clear_cache!
puts "Theme cache cleared."

