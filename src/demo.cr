# Command-line demo for ARA 4312 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4312"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4312.summary(lang)
puts Ara4312.privacy_note(lang)
puts
puts "== Ideas =="
Ara4312::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4312.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4312.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4312.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4312::Task.new("venue", true), Ara4312::Task.new("cake")]
guests = [Ara4312::Guest.new("Ana", 1, true), Ara4312::Guest.new("Bob", 1)]
moments = [Ara4312::Moment.new("19:00", "arrival"), Ara4312::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4312.tasks_done(tasks)}/#{tasks.size} (#{Ara4312.progress(Ara4312.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4312.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4312.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4312.budget_share(195.5, guests.size)}"
puts Ara4312.retrospective(moments, lang)
puts Ara4312.welcome("Allyson", lang)
