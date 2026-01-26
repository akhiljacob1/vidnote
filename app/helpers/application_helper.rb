module ApplicationHelper
  def format_timestamp(seconds)
    minutes = (seconds / 60).to_i
    secs = (seconds % 60).to_i
    format("%02d:%02d", minutes, secs)
  end
end
