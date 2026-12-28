# Command-line demo for ARA 5771 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5771"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5771.summary(lang)
puts Ara5771.privacy_note(lang)
puts
puts "== Ideas =="
Ara5771::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5771.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5771.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5771.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5771::Task.new("venue", true), Ara5771::Task.new("cake")]
guests = [Ara5771::Guest.new("Ana", 1, true), Ara5771::Guest.new("Bob", 1)]
moments = [Ara5771::Moment.new("19:00", "arrival"), Ara5771::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5771.tasks_done(tasks)}/#{tasks.size} (#{Ara5771.progress(Ara5771.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5771.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5771.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5771.budget_share(195.5, guests.size)}"
puts Ara5771.retrospective(moments, lang)
puts Ara5771.welcome("Allyson", lang)
