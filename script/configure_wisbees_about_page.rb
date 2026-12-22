# frozen_string_literal: true

puts "=== Configuring Exact About Page matching forum.wisbees.com/about ==="

# 1. Site Descriptions
SiteSetting.site_description = "Creating an impact"
SiteSetting.extended_site_description = "Welcome to the WisBees Community Forum—your hub for insightful discussions on business, finance, and investment strategies. Join us to share knowledge, stay updated with the latest trends, and connect with like-minded individuals passionate about creating an impact in the financial world."

# 2. About Banner Image
banner_path = "/src/about_banner.png"
if File.exist?(banner_path)
  banner_file = File.open(banner_path)
  banner_upload = UploadCreator.new(banner_file, "wisbees-about-banner.png", for_site_setting: true).create_for(Discourse.system_user.id)
  if banner_upload&.persisted?
    SiteSetting.about_banner_image = banner_upload
    puts "Successfully configured SiteSetting.about_banner_image: #{banner_upload.url}"
  end
end

# 3. Staff Configuration
# Ensure 'admin' (id 1) is not listed in Our Admins
dev_admin = User.find_by(id: 1)
dev_admin&.update_columns(admin: false)

# Celina007 should be regular member (TL2) as on prod
celina = User.find_by_username("Celina007")
celina&.update_columns(moderator: false, admin: false, trust_level: 2)

# Admin 1: CTO (Ashley Lobo)
cto = User.find_by_username("CTO") || User.new(username: "CTO", email: "cto@wisbees.com", active: true, approved: true)
cto.name = "Ashley Lobo"
cto.save!(validate: false) if cto.new_record?
cto.update_columns(admin: true, moderator: false, trust_level: 4)

# Set CTO avatar
cto_avatar_path = "/src/cto_avatar.png"
if File.exist?(cto_avatar_path)
  av_file = File.open(cto_avatar_path)
  av_upload = UploadCreator.new(av_file, "cto_avatar.png", for_site_setting: false).create_for(cto.id)
  if av_upload&.persisted?
    cto.create_user_avatar(custom_upload_id: av_upload.id)
    cto.update_columns(uploaded_avatar_id: av_upload.id)
    puts "CTO avatar configured."
  end
end
puts "Admin 1 ready: #{cto.username} (#{cto.name})"

# Admin 2: System-Wisbees
sys_w = User.find_by_username("System-Wisbees") || User.new(username: "System-Wisbees", email: "system-wisbees@wisbees.com", active: true, approved: true)
sys_w.name = ""
sys_w.save!(validate: false) if sys_w.new_record?
sys_w.update_columns(admin: true, moderator: false, trust_level: 4)
puts "Admin 2 ready: #{sys_w.username}"

# Moderator 1: ashleyianlobo
ashley = User.find_by_username("ashleyianlobo") || User.new(username: "ashleyianlobo", email: "ashleyianlobo@wisbees.com", active: true, approved: true)
ashley.save!(validate: false) if ashley.new_record?
ashley.update_columns(admin: false, moderator: true, trust_level: 2)
puts "Moderator 1 ready: #{ashley.username}"

# Moderator 2: SohamRaorane
soham = User.find_by_username("SohamRaorane") || User.new(username: "SohamRaorane", email: "soham@wisbees.com", active: true, approved: true)
soham.save!(validate: false) if soham.new_record?
soham.update_columns(admin: false, moderator: true, trust_level: 1)
puts "Moderator 2 ready: #{soham.username}"

# Ensure cache is fresh
Theme.clear_cache!

puts "\n=== About page configuration finished successfully! ==="

