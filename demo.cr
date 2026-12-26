# Command-line demo for ARA 4379 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4379"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4379.summary(lang)
puts Ara4379.privacy_note(lang)
puts
puts "== Ideas =="
Ara4379::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4379.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4379.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4379.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4379::Task.new("venue", true), Ara4379::Task.new("cake")]
guests = [Ara4379::Guest.new("Ana", 1, true), Ara4379::Guest.new("Bob", 1)]
moments = [Ara4379::Moment.new("19:00", "arrival"), Ara4379::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4379.tasks_done(tasks)}/#{tasks.size} (#{Ara4379.progress(Ara4379.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4379.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4379.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4379.budget_share(195.5, guests.size)}"
puts Ara4379.retrospective(moments, lang)
puts Ara4379.welcome("Allyson", lang)
