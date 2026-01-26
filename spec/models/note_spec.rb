require "rails_helper"

RSpec.describe Note, type: :model do
  describe "associations" do
    it { should belong_to(:video) }
  end

  describe "validations" do
    let(:video) { create(:video) }

    it "is valid with valid attributes" do
      note = build(:note, video: video)
      expect(note).to be_valid
    end

    it "is invalid without content" do
      note = build(:note, video: video, content: nil)
      expect(note).not_to be_valid
      expect(note.errors[:content]).to include("can't be blank")
    end

    it "is invalid with empty content" do
      note = build(:note, video: video, content: "")
      expect(note).not_to be_valid
      expect(note.errors[:content]).to include("can't be blank")
    end

    it "is invalid with content exceeding maximum length" do
      long_content = "a" * 5001
      note = build(:note, video: video, content: long_content)
      expect(note).not_to be_valid
      expect(note.errors[:content]).to be_present
    end

    it "is valid with content at maximum length" do
      max_content = "a" * 5000
      note = build(:note, video: video, content: max_content)
      expect(note).to be_valid
    end

    it "is invalid without timestamp" do
      note = build(:note, video: video, timestamp: nil)
      expect(note).not_to be_valid
      expect(note.errors[:timestamp]).to include("can't be blank")
    end

    it "is invalid with negative timestamp" do
      note = build(:note, video: video, timestamp: -1)
      expect(note).not_to be_valid
      expect(note.errors[:timestamp]).to be_present
    end

    it "is invalid with non-integer timestamp" do
      note = build(:note, video: video, timestamp: 30.5)
      expect(note).not_to be_valid
      expect(note.errors[:timestamp]).to be_present
    end

    it "is valid with zero timestamp" do
      note = build(:note, video: video, timestamp: 0)
      expect(note).to be_valid
    end

    it "is valid with positive integer timestamp" do
      note = build(:note, video: video, timestamp: 120)
      expect(note).to be_valid
    end
  end
end
