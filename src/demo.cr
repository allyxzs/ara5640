# Command-line demo for ARA 5640 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5640"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5640.summary(lang)
puts Ara5640.privacy_note(lang)
puts
puts "== Ideas =="
Ara5640::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5640.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5640.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5640.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5640::Task.new("venue", true), Ara5640::Task.new("cake")]
guests = [Ara5640::Guest.new("Ana", 1, true), Ara5640::Guest.new("Bob", 1)]
moments = [Ara5640::Moment.new("19:00", "arrival"), Ara5640::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5640.tasks_done(tasks)}/#{tasks.size} (#{Ara5640.progress(Ara5640.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5640.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5640.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5640.budget_share(195.5, guests.size)}"
puts Ara5640.retrospective(moments, lang)
puts Ara5640.welcome("Allyson", lang)
