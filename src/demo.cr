# Command-line demo for ARA 5231 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5231"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5231.summary(lang)
puts Ara5231.privacy_note(lang)
puts
puts "== Ideas =="
Ara5231::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5231.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5231.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5231.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5231::Task.new("venue", true), Ara5231::Task.new("cake")]
guests = [Ara5231::Guest.new("Ana", 1, true), Ara5231::Guest.new("Bob", 1)]
moments = [Ara5231::Moment.new("19:00", "arrival"), Ara5231::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5231.tasks_done(tasks)}/#{tasks.size} (#{Ara5231.progress(Ara5231.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5231.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5231.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5231.budget_share(195.5, guests.size)}"
puts Ara5231.retrospective(moments, lang)
puts Ara5231.welcome("Allyson", lang)
