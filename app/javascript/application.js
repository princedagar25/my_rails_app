// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails"
import "controllers"


document.addEventListener("turbo:load", () => {
  // Re-enable Bootstrap dropdowns
  document.querySelectorAll('[data-bs-toggle="dropdown"]').forEach((dropdownToggleEl) => {
    new bootstrap.Dropdown(dropdownToggleEl)
  });

  // Attach closeModal function to window to be used in inline onclick
  window.closeModal = function() {
    const modal = document.getElementById("commentModal");
    if (modal) modal.remove();
    const backdrop = document.querySelector('.modal-backdrop');
    if (backdrop) backdrop.remove();
  };

  window.closeLikeModal = function() {
    const modal = document.getElementById("likeModal");
    if (modal) modal.remove();
    const backdrop = document.querySelector('.modal-backdrop');
    if (backdrop) backdrop.remove();
  };

});

// Also, clean up modal and backdrop before Turbo renders new content
document.addEventListener("turbo:before-render", () => {
  const existing = document.querySelector('#commentModal');
  if (existing) existing.remove();
  const backdrop = document.querySelector('.modal-backdrop');
  if (backdrop) backdrop.remove();
});




document.addEventListener("turbo:before-render", () => {
  const modal = document.querySelector('#likeModal');
  if (modal) modal.remove();
  const backdrop = document.querySelector('.modal-backdrop');
  if (backdrop) backdrop.remove();
});



