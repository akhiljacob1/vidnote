class VideosController < ApplicationController
  def show
    @video = Video.first
    @notes = @video.notes.reverse_order
  end
end
