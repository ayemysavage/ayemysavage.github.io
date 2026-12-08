/* Small helpers only: the menu on a phone, and a soft reveal as sections
   arrive. The page works with JavaScript off. */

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

  var reduce = window.matchMedia("(prefers-reduced-motion: reduce)").matches;
  var blocks = Array.prototype.slice.call(
    document.querySelectorAll(".section-head, .card, .facts li, .prose p, .callout, .about-copy, .coach-copy, .soon")
  );

  if (reduce || !("IntersectionObserver" in window)) return;

  blocks.forEach(function (el) { el.classList.add("reveal"); });

  var seen = new IntersectionObserver(function (entries) {
    entries.forEach(function (entry) {
      if (!entry.isIntersecting) return;
      entry.target.classList.add("in");
      seen.unobserve(entry.target);
    });
  }, { rootMargin: "0px 0px -60px 0px", threshold: 0.08 });

  blocks.forEach(function (el) { seen.observe(el); });
})();
