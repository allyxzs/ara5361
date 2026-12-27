require "spec"
require "../src/ara5361"

describe Ara5361 do
  it "identifies itself in three languages" do
    Ara5361.summary("en").should contain("ARA 5361")
    Ara5361.summary("pt").should contain("ARA 5361")
    Ara5361.summary("es").should contain("ARA 5361")
  end

  it "has ideas in EN, PT and ES" do
    Ara5361::IDEAS.size.should eq(4)
    Ara5361::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5361.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5361::Task.new("a", true), Ara5361::Task.new("b")]
    Ara5361.tasks_done(tasks).should eq(1)
    guests = [Ara5361::Guest.new("Ana", 1, true), Ara5361::Guest.new("Bob", 2)]
    Ara5361.confirmed_count(guests).should eq(1)
    Ara5361.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5361.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5361::Moment.new("20:00", "toast"), Ara5361::Moment.new("19:00", "arrival")]
    Ara5361.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5361.search_ideas("", "en").size.should eq(4)
    Ara5361.privacy_note("en").should contain("device")
    Ara5361.privacy_note("pt").should contain("aparelho")
    Ara5361.privacy_note("es").should contain("dispositivo")
  end
end
