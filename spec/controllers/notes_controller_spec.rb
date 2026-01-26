require "rails_helper"

RSpec.describe NotesController, type: :controller do
  let(:video) { create(:video) }

  describe "POST #create" do
    context "with valid parameters" do
      let(:valid_params) do
        {
          video_id: video.id,
          note: {
            content: "This is a test note",
            timestamp: 45
          }
        }
      end

      it "creates a new note" do
        expect {
          post :create, params: valid_params
        }.to change(Note, :count).by(1)
      end

      it "associates the note with the video" do
        post :create, params: valid_params
        note = Note.last
        expect(note.video).to eq(video)
      end

      it "sets the correct attributes" do
        post :create, params: valid_params
        note = Note.last
        expect(note.content).to eq("This is a test note")
        expect(note.timestamp).to eq(45)
      end

      context "with turbo_stream format" do
        it "responds with turbo_stream" do
          post :create, params: valid_params, format: :turbo_stream
          expect(response).to have_http_status(:success)
          expect(response.content_type).to include("text/vnd.turbo-stream.html")
        end
      end

      context "with html format" do
        it "redirects to video path" do
          post :create, params: valid_params, format: :html
          expect(response).to redirect_to(video_path(video))
        end
      end
    end

    context "with invalid parameters" do
      let(:invalid_params) do
        {
          video_id: video.id,
          note: {
            content: "",
            timestamp: 45
          }
        }
      end

      it "does not create a new note" do
        expect {
          post :create, params: invalid_params
        }.not_to change(Note, :count)
      end

      context "with turbo_stream format" do
        it "renders the form with errors" do
          post :create, params: invalid_params, format: :turbo_stream
          expect(response).to have_http_status(:success)
          expect(response.content_type).to include("text/vnd.turbo-stream.html")
          
          # Verify the note has errors
          expect(assigns(:note)).not_to be_valid
          expect(assigns(:note).errors[:content]).to be_present
          
          # Verify the turbo_stream replaces the form
          expect(response.body).to include('turbo-stream action="replace" target="note_form"')
        end
      end
    end
  end

  describe "DELETE #destroy" do
    let!(:note) { create(:note, video: video) }

    it "deletes the note" do
      expect {
        delete :destroy, params: { id: note.id, video_id: video.id }
      }.to change(Note, :count).by(-1)
    end

    context "with turbo_stream format" do
      it "responds with turbo_stream" do
        delete :destroy, params: { id: note.id, video_id: video.id }, format: :turbo_stream
        expect(response).to have_http_status(:success)
        expect(response.content_type).to include("text/vnd.turbo-stream.html")
      end
    end

    context "with html format" do
      it "redirects to video path" do
        delete :destroy, params: { id: note.id, video_id: video.id }, format: :html
        expect(response).to redirect_to(video_path(video))
      end
    end
  end
end
