require "rails_helper"

RSpec.describe "Logs", type: :request do
  it "renders the logs page with sample entries" do
    get logs_path

    expect(response).to have_http_status(:ok)
    expect(response.body).to include("Log Search")
    expect(response.body).to include("Payment sync failed")
  end

  it "shows empty state when nothing matches" do
    get logs_path, params: { query: "no-such-entry" }

    expect(response).to have_http_status(:ok)
    expect(response.body).to include("No logs found for the current filters.")
  end
end
