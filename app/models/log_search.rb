require "json"

class LogSearch
  LogEntry = Data.define(:timestamp, :level, :message, :source)

  DATA_PATH = Rails.root.join("db/sample_logs.json")

  def initialize(scope: load_entries)
    @scope = scope
  end

  def call(from: nil, to: nil, query: nil)
    entries = @scope
    from_time = parse_time(from)
    to_time = parse_time(to)
    normalized_query = query.to_s.strip.downcase

    entries = entries.select { |entry| entry.timestamp >= from_time } if from_time
    entries = entries.select { |entry| entry.timestamp <= to_time } if to_time
    entries = entries.select { |entry| entry.message.downcase.include?(normalized_query) } if normalized_query.present?

    entries.sort_by(&:timestamp).reverse
  end

  private

  def load_entries
    JSON.parse(File.read(DATA_PATH)).map do |row|
      LogEntry.new(
        timestamp: Time.zone.parse(row.fetch("timestamp")),
        level: row.fetch("level"),
        message: row.fetch("message"),
        source: row.fetch("source")
      )
    end
  end

  def parse_time(value)
    return if value.blank?

    Time.zone.parse(value)
  rescue ArgumentError
    nil
  end
end
