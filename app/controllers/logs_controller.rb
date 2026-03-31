class LogsController < ApplicationController
  def index
    @filters = search_params.to_h.symbolize_keys
    @logs = LogSearch.new.call(**@filters)
  end

  private

  def search_params
    params.permit(:from, :to, :query)
  end
end
