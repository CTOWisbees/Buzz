require 'open-uri'

html = URI.open('https://www.bseindia.com/markets/publicissues/ipoissues?id=1&Type=P').read
scripts = html.scan(/href="(\/assets\/includenew\/js\/[^"]+\.js)"/).flatten + html.scan(/src="(\/assets\/includenew\/js\/[^"]+\.js)"/).flatten
scripts.uniq.each do |s|
  url = 'https://www.bseindia.com' + s
  puts "Checking #{s}..."
  begin
    content = URI.open(url).read
    if content =~ /ipoissues/i || content =~ /publicissues/i
      puts "  -> MATCH in #{s}!"
      content.scan(/.{0,50}(?:ipoissues|publicissues|api\.bseindia\.com\/[^"]+).{0,50}/i).first(10).each do |snippet|
        puts "     Snippet: #{snippet}"
      end
    end
  rescue => e
    puts "  Error: #{e.message}"
  end
end

