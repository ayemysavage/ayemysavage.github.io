/* Small helpers only: the menu on a phone, and the build facts. The page works
   with JavaScript off, so nothing here may hide content. */

(function () {
  var toggle = document.getElementById("navToggle");
  var nav = document.getElementById("nav");

  if (toggle && nav) {
    toggle.addEventListener("click", function () {
      var open = nav.classList.toggle("open");
      toggle.setAttribute("aria-expanded", open ? "true" : "false");
    });

    nav.addEventListener("click", function (event) {
      if (event.target.tagName !== "A") return;
      nav.classList.remove("open");
      toggle.setAttribute("aria-expanded", "false");
    });
  }

  // The build facts come from build.json, which update-build.sh writes from the
  // game repo. If the file is missing, the numbers already in the page stay.
  var fields = document.querySelectorAll("[data-build]");

  if (fields.length && window.fetch) {
    fetch("build.json", { cache: "no-store" })
      .then(function (res) { return res.ok ? res.json() : null; })
      .then(function (data) {
        if (!data) return;
        fields.forEach(function (el) {
          var value = data[el.getAttribute("data-build")];
          if (value === undefined || value === null || value === "") return;
          el.textContent = String(value);
        });
      })
      .catch(function () {});
  }
})();
