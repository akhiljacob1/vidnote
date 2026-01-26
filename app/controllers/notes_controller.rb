class NotesController < ApplicationController
  def create
    @video = Video.find(params[:video_id])
    @note = @video.notes.build(note_params)

    if @note.save
      @notes = @video.notes.reverse_order
      @new_note = @video.notes.new
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to video_path(@video) }
      end
    else
      respond_to do |format|
        format.turbo_stream { render turbo_stream: turbo_stream.replace("note_form", partial: "notes/form", locals: { video: @video, note: @note }) }
        format.html { render "videos/show", status: :unprocessable_entity }
      end
    end
  end

  def show
    @note = Note.find(params[:id])
  end

  def edit
    @note = Note.find(params[:id])
  end

  def update
    @note = Note.find(params[:id])

    if @note.update(note_params.except(:timestamp))
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to video_path(note.video) }
      end
    else
      respond_to do |format|
        format.turbo_stream { render turbo_stream: turbo_stream.replace(dom_id(@note), partial: "notes/edit_form", locals: { note: @note, video: note.video }) }
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @note = Note.find(params[:id])
    @video = @note.video
    @note.destroy

    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to video_path(@video) }
    end
  end

  private

  def note_params
    params.require(:note).permit(:timestamp, :content)
  end
end
