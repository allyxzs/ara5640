require "spec"
require "../src/ara5640"

describe Ara5640 do
  it "identifies itself in three languages" do
    Ara5640.summary("en").should contain("ARA 5640")
    Ara5640.summary("pt").should contain("ARA 5640")
    Ara5640.summary("es").should contain("ARA 5640")
  end

  it "has ideas in EN, PT and ES" do
    Ara5640::IDEAS.size.should eq(4)
    Ara5640::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5640.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5640::Task.new("a", true), Ara5640::Task.new("b")]
    Ara5640.tasks_done(tasks).should eq(1)
    guests = [Ara5640::Guest.new("Ana", 1, true), Ara5640::Guest.new("Bob", 2)]
    Ara5640.confirmed_count(guests).should eq(1)
    Ara5640.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5640.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5640::Moment.new("20:00", "toast"), Ara5640::Moment.new("19:00", "arrival")]
    Ara5640.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5640.search_ideas("", "en").size.should eq(4)
    Ara5640.privacy_note("en").should contain("device")
    Ara5640.privacy_note("pt").should contain("aparelho")
    Ara5640.privacy_note("es").should contain("dispositivo")
  end
end
