import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["sidebar", "toggleButton"]

  toggle() {
    this.sidebarTarget.classList.toggle('-translate-x-full')
    this.sidebarTarget.classList.toggle('translate-x-0')
  }

  collapse() {
    this.sidebarTarget.classList.add('-translate-x-full')
    this.sidebarTarget.classList.remove('translate-x-0')
  }

  expand() {
    this.sidebarTarget.classList.remove('-translate-x-full')
    this.sidebarTarget.classList.add('translate-x-0')
  }
}
