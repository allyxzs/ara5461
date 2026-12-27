# Command-line demo for ARA 5461 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5461"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5461.summary(lang)
puts Ara5461.privacy_note(lang)
puts
puts "== Ideas =="
Ara5461::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5461.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5461.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5461.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5461::Task.new("venue", true), Ara5461::Task.new("cake")]
guests = [Ara5461::Guest.new("Ana", 1, true), Ara5461::Guest.new("Bob", 1)]
moments = [Ara5461::Moment.new("19:00", "arrival"), Ara5461::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5461.tasks_done(tasks)}/#{tasks.size} (#{Ara5461.progress(Ara5461.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5461.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5461.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5461.budget_share(195.5, guests.size)}"
puts Ara5461.retrospective(moments, lang)
puts Ara5461.welcome("Allyson", lang)
