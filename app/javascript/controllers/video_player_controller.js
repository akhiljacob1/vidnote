import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["player", "timestampInput"]

  connect() {
    if (this.hasPlayerTarget) {
      this.initializePlayer()
    }
  }

  initializePlayer() {
    const playbackId = this.playerTarget.dataset.muxPlaybackId
    this.muxPlayer = document.createElement("mux-player")
    this.muxPlayer.setAttribute("stream-type", "on-demand")
    this.muxPlayer.setAttribute("playback-id", playbackId)
    this.muxPlayer.setAttribute("metadata-video-title", "Video")
    this.muxPlayer.setAttribute("controls", "")
    
    this.playerTarget.appendChild(this.muxPlayer)
    
    // Store reference globally for access from other controllers
    window.videoPlayer = this.muxPlayer
  }

  captureTimestamp(event) {
    const mainPlayer = document.querySelector('#mux-player mux-player') || window.videoPlayer
    if (mainPlayer) {
      const currentTime = Math.floor(mainPlayer.currentTime || 0)
      const timestampInput = document.getElementById('note_timestamp')
      
      if (timestampInput) {
        timestampInput.value = currentTime
        
        // Update display if it exists
        const display = document.querySelector('[data-note-form-target="timestampDisplay"]')
        if (display) {
          display.textContent = this.formatTimestamp(currentTime)
        }
      }
    }
  }

  seekTo(event) {
    const timestamp = parseInt(event.currentTarget.dataset.timestamp)
    const mainPlayer = document.querySelector('#mux-player mux-player') || window.videoPlayer
    if (mainPlayer && !isNaN(timestamp)) {
      mainPlayer.currentTime = timestamp
      mainPlayer.play()
    }
  }

  formatTimestamp(seconds) {
    const minutes = Math.floor(seconds / 60)
    const secs = Math.floor(seconds % 60)
    return `${String(minutes).padStart(2, '0')}:${String(secs).padStart(2, '0')}`
  }
}
