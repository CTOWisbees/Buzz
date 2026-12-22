# frozen_string_literal: true
require 'csv'

topics_file = "/src/prod_topics_summary.csv"
now = Time.now

CSV.foreach(topics_file, headers: true).with_index do |row, index|
  title = row["title"].strip
  topic = Topic.where("title ILIKE ?", "%#{title[0..25]}%").first
  if topic
    t_time = now - (index * 3600)
    topic.update_columns(bumped_at: t_time, created_at: t_time)
    puts "Ordered ##{index + 1}: #{topic.title[0..50]} (views: #{row['views']})"
  end
end

