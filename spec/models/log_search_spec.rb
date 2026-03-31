require "rails_helper"

RSpec.describe LogSearch do
  let(:scope) do
    [
      described_class::LogEntry.new(
        timestamp: Time.zone.parse("2026-03-30 09:00:00 UTC"),
        level: "INFO",
        source: "web",
        message: "Started request"
      ),
      described_class::LogEntry.new(
        timestamp: Time.zone.parse("2026-03-30 10:00:00 UTC"),
        level: "ERROR",
        source: "worker",
        message: "Timeout while processing job"
      ),
      described_class::LogEntry.new(
        timestamp: Time.zone.parse("2026-03-30 11:00:00 UTC"),
        level: "WARN",
        source: "web",
        message: "Slow request detected"
      )
    ]
  end

  subject(:search) { described_class.new(scope: scope) }

  it "filters by message substring" do
    results = search.call(query: "timeout")

    expect(results.map(&:message)).to eq(["Timeout while processing job"])
  end

  it "filters by time range" do
    results = search.call(from: "2026-03-30T09:30", to: "2026-03-30T10:30")

    expect(results.map(&:timestamp)).to eq([Time.zone.parse("2026-03-30 10:00:00 UTC")])
  end
end
