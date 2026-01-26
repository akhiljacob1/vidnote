class VideosController < ApplicationController
  def show
    @video = Video.first
    @notes = @video.notes.reverse_order
    @new_note = @video.notes.new
  end
end
