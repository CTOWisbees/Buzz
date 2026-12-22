Category.all.order(:id).each do |c|
  puts "Category ID: #{c.id} | Name: #{c.name} | Slug: #{c.slug} | Parent: #{c.parent_category_id}"
end

