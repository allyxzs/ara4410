# Command-line demo for ARA 4410 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4410"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4410.summary(lang)
puts Ara4410.privacy_note(lang)
puts
puts "== Ideas =="
Ara4410::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4410.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4410.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4410.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4410::Task.new("venue", true), Ara4410::Task.new("cake")]
guests = [Ara4410::Guest.new("Ana", 1, true), Ara4410::Guest.new("Bob", 1)]
moments = [Ara4410::Moment.new("19:00", "arrival"), Ara4410::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4410.tasks_done(tasks)}/#{tasks.size} (#{Ara4410.progress(Ara4410.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4410.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4410.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4410.budget_share(195.5, guests.size)}"
puts Ara4410.retrospective(moments, lang)
puts Ara4410.welcome("Allyson", lang)
