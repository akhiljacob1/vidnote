class VideosController < ApplicationController
  def show
    @video = Video.first
    @notes = @video.notes
  end
end
