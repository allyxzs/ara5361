# Command-line demo for ARA 5361 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5361"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5361.summary(lang)
puts Ara5361.privacy_note(lang)
puts
puts "== Ideas =="
Ara5361::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5361.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5361.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5361.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5361::Task.new("venue", true), Ara5361::Task.new("cake")]
guests = [Ara5361::Guest.new("Ana", 1, true), Ara5361::Guest.new("Bob", 1)]
moments = [Ara5361::Moment.new("19:00", "arrival"), Ara5361::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5361.tasks_done(tasks)}/#{tasks.size} (#{Ara5361.progress(Ara5361.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5361.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5361.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5361.budget_share(195.5, guests.size)}"
puts Ara5361.retrospective(moments, lang)
puts Ara5361.welcome("Allyson", lang)
