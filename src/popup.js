// Get the visit button element
const visitButton = document.getElementById('visitButton');

// Add click event listener
visitButton.addEventListener('click', function() {
  // Open the official website in a new tab
  chrome.tabs.create({url: 'https://example.com/'});
});
