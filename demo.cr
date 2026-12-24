# Command-line demo for ARA 4068 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4068"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4068.summary(lang)
puts Ara4068.privacy_note(lang)
puts
puts "== Ideas =="
Ara4068::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4068.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4068.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4068.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4068::Task.new("venue", true), Ara4068::Task.new("cake")]
guests = [Ara4068::Guest.new("Ana", 1, true), Ara4068::Guest.new("Bob", 1)]
moments = [Ara4068::Moment.new("19:00", "arrival"), Ara4068::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4068.tasks_done(tasks)}/#{tasks.size} (#{Ara4068.progress(Ara4068.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4068.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4068.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4068.budget_share(195.5, guests.size)}"
puts Ara4068.retrospective(moments, lang)
puts Ara4068.welcome("Allyson", lang)
