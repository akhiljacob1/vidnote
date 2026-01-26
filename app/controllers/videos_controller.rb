class VideosController < ApplicationController
  def show
    @video = Video.first
    @notes = @video.notes.order(:timestamp)
  end
end
