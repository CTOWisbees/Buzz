# frozen_string_literal: true

scss_path = File.exist?("/var/www/discourse/tmp/theme_164_clean.scss") ? "/var/www/discourse/tmp/theme_164_clean.scss" : "/src/tmp/theme_164_clean.scss"
js_path = File.exist?("/var/www/discourse/tmp/theme_header_clean.js") ? "/var/www/discourse/tmp/theme_header_clean.js" : "/src/tmp/theme_header_clean.js"
cache_dir = File.exist?("/var/www/discourse/tmp") ? "/var/www/discourse/tmp/javascript-cache" : "/src/tmp/javascript-cache"

scss_content = File.read(scss_path)
js_content = File.read(js_path)

default_theme = Theme.find_by(id: SiteSetting.default_theme_id) || Theme.find_by(id: -1)

# In dev, ThemeField 164 & 165 belong to the default theme; in production, attach a clean component to default_theme
tf_scss_dev = ThemeField.find_by(id: 164)
tf_js_dev = ThemeField.find_by(id: 165)

if tf_scss_dev && tf_js_dev && tf_scss_dev.theme_id == default_theme&.id && tf_js_dev.theme_id == default_theme&.id
  target_theme = default_theme
  tf_scss = tf_scss_dev
  tf_js = tf_js_dev
else
  admin_user = User.where(admin: true).first || Discourse.system_user
  target_theme = Theme.find_by(name: "WisBees IPO & NFO Platform", component: true) ||
    Theme.create!(name: "WisBees IPO & NFO Platform", user: admin_user, component: true, enabled: true)
  target_theme.update!(enabled: true) unless target_theme.enabled?
  if default_theme && !ChildTheme.exists?(parent_theme_id: default_theme.id, child_theme_id: target_theme.id)
    ChildTheme.create!(parent_theme_id: default_theme.id, child_theme_id: target_theme.id)
  end
  tf_scss = ThemeField.find_or_initialize_by(theme_id: target_theme.id, target_id: 0, name: "scss")
  tf_scss.type_id = ThemeField.types[:scss]
  tf_js = ThemeField.find_or_initialize_by(theme_id: target_theme.id, target_id: 0, name: "head_tag")
  tf_js.type_id = ThemeField.types[:html]
end

tf_scss.value = scss_content
tf_scss.save!
puts "Updated ThemeField #{tf_scss.id} (SCSS, theme=#{target_theme.id}), length: #{tf_scss.value.length}"

tf_js.value = js_content
tf_js.value_baked = nil
tf_js.ensure_baked!
tf_js.save!
puts "Updated ThemeField #{tf_js.id} (Header JS, theme=#{target_theme.id}), length: #{tf_js.value.length}"

jc = JavascriptCache.find_by(theme_field_id: tf_js.id)
if jc && jc.digest
  FileUtils.mkdir_p(cache_dir)
  File.write("#{cache_dir}/#{jc.digest}.js", jc.content)
  puts "Saved #{cache_dir}/#{jc.digest}.js (#{jc.content.length} bytes)"
end

Stylesheet::Manager.clear_theme_cache!
puts "Cleared theme stylesheet cache."

compile_theme_id = default_theme&.id || -1
manager = Stylesheet::Manager.new(theme_id: compile_theme_id)
[:common, :common_theme, :desktop_theme, :mobile_theme, :color_definitions].each do |target|
  t0 = Process.clock_gettime(Process::CLOCK_MONOTONIC)
  manager.stylesheet_details(target)
  elapsed = (Process.clock_gettime(Process::CLOCK_MONOTONIC) - t0).round(2)
  puts "Compiled #{target}: #{elapsed}s"
end

puts "SUCCESSFULLY APPLIED AND PRECOMPILED!"
