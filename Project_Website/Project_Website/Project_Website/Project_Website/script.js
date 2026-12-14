// Display current year in footer
document.addEventListener("DOMContentLoaded", function () {

    const footer = document.querySelector("footer p");

    if (footer) {
        footer.textContent =
            "Financial AI Project | Data Analytics Portfolio © " +
            new Date().getFullYear();
    }

    // Smooth scrolling for navigation links
    const links = document.querySelectorAll('nav a');

    links.forEach(function (link) {
        link.addEventListener("click", function () {
            console.log("Navigation clicked:", link.textContent);
        });
    });

    // Welcome message
    console.log("Welcome to Financial AI Project Website!");

});
