# Command-line demo for ARA 5578 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5578"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5578.summary(lang)
puts Ara5578.privacy_note(lang)
puts
puts "== Ideas =="
Ara5578::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5578.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5578.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5578.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5578::Task.new("venue", true), Ara5578::Task.new("cake")]
guests = [Ara5578::Guest.new("Ana", 1, true), Ara5578::Guest.new("Bob", 1)]
moments = [Ara5578::Moment.new("19:00", "arrival"), Ara5578::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5578.tasks_done(tasks)}/#{tasks.size} (#{Ara5578.progress(Ara5578.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5578.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5578.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5578.budget_share(195.5, guests.size)}"
puts Ara5578.retrospective(moments, lang)
puts Ara5578.welcome("Allyson", lang)
