# Command-line demo for ARA 5348 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5348"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5348.summary(lang)
puts Ara5348.privacy_note(lang)
puts
puts "== Ideas =="
Ara5348::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5348.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5348.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5348.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5348::Task.new("venue", true), Ara5348::Task.new("cake")]
guests = [Ara5348::Guest.new("Ana", 1, true), Ara5348::Guest.new("Bob", 1)]
moments = [Ara5348::Moment.new("19:00", "arrival"), Ara5348::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5348.tasks_done(tasks)}/#{tasks.size} (#{Ara5348.progress(Ara5348.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5348.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5348.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5348.budget_share(195.5, guests.size)}"
puts Ara5348.retrospective(moments, lang)
puts Ara5348.welcome("Allyson", lang)
