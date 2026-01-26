# Vidnote

A demo video note-taking application built with Ruby on Rails. Watch videos and add timestamped notes that allow you to jump back to specific moments in the video.

## Features

- **Video Playback**: Watch videos using Mux Player
- **Timestamped Notes**: Add notes while watching; timestamps are automatically captured when you focus the note field
- **Quick Navigation**: Click any note's timestamp to jump to that moment in the video
- **Inline Editing**: Edit notes directly in the list using Turbo Frames
- **Real-time Updates**: Notes are added and updated instantly using Turbo Streams
- **Responsive Design**: Optimized for both desktop and mobile with Tailwind CSS

## Tech Stack

- **Backend**: Ruby on Rails 8.0
- **Frontend**: Hotwire (Turbo Frames/Streams), Stimulus.js
- **Styling**: Tailwind CSS
- **Video**: Mux Player
- **Database**: PostgreSQL
- **Testing**: RSpec, FactoryBot, Shoulda Matchers

## Setup

1. Install dependencies:
   ```bash
   bundle install
   ```

2. Set up the database:
   ```bash
   rails db:create db:migrate db:seed
   ```

3. Start the server:
   ```bash
   bin/dev
   ```

4. Visit `http://localhost:3000`

## Usage

- Focus the note field to capture the current video timestamp
- Type your note and submit (or press Cmd/Ctrl + Enter)
- Click any note's timestamp to seek to that moment in the video
- Click "Edit" on any note to modify it inline
- Delete notes using the delete button
