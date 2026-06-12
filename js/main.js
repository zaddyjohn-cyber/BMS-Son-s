/* BMS & Son's Heating and Air Conditioning — main.js */
(function () {
  "use strict";

  /* ---------- Sticky header shadow ---------- */
  var header = document.querySelector(".site-header");
  if (header) {
    var onScroll = function () {
      header.classList.toggle("scrolled", window.scrollY > 8);
    };
    window.addEventListener("scroll", onScroll, { passive: true });
    onScroll();
  }

  /* ---------- Services dropdown (desktop) ---------- */
  document.querySelectorAll(".nav-drop").forEach(function (drop) {
    var btn = drop.querySelector("button");
    if (!btn) return;
    btn.addEventListener("click", function (e) {
      e.stopPropagation();
      var open = drop.classList.toggle("open");
      btn.setAttribute("aria-expanded", open ? "true" : "false");
    });
    drop.addEventListener("mouseenter", function () {
      drop.classList.add("open");
      btn.setAttribute("aria-expanded", "true");
    });
    drop.addEventListener("mouseleave", function () {
      drop.classList.remove("open");
      btn.setAttribute("aria-expanded", "false");
    });
  });
  document.addEventListener("click", function () {
    document.querySelectorAll(".nav-drop.open").forEach(function (d) {
      d.classList.remove("open");
      var b = d.querySelector("button");
      if (b) b.setAttribute("aria-expanded", "false");
    });
  });
  document.addEventListener("keydown", function (e) {
    if (e.key === "Escape") {
      document.querySelectorAll(".nav-drop.open").forEach(function (d) { d.classList.remove("open"); });
      closeMobileNav();
    }
  });

  /* ---------- Mobile navigation ---------- */
  var mobileNav = document.getElementById("mobileNav");
  var navToggle = document.getElementById("navToggle");

  function openMobileNav() {
    if (!mobileNav) return;
    mobileNav.classList.add("open");
    document.body.style.overflow = "hidden";
    if (navToggle) navToggle.setAttribute("aria-expanded", "true");
  }
  function closeMobileNav() {
    if (!mobileNav) return;
    mobileNav.classList.remove("open");
    document.body.style.overflow = "";
    if (navToggle) navToggle.setAttribute("aria-expanded", "false");
  }
  if (navToggle) navToggle.addEventListener("click", openMobileNav);
  if (mobileNav) {
    mobileNav.addEventListener("click", function (e) {
      if (e.target.closest(".scrim") || e.target.closest(".close-btn") || e.target.closest("a")) {
        closeMobileNav();
      }
    });
  }

  /* ---------- Scroll reveal ---------- */
  var reveals = document.querySelectorAll(".reveal");
  if ("IntersectionObserver" in window && reveals.length) {
    var io = new IntersectionObserver(function (entries) {
      entries.forEach(function (entry) {
        if (entry.isIntersecting) {
          entry.target.classList.add("in");
          io.unobserve(entry.target);
        }
      });
    }, { threshold: 0.12, rootMargin: "0px 0px -36px 0px" });
    reveals.forEach(function (el) { io.observe(el); });
  } else {
    reveals.forEach(function (el) { el.classList.add("in"); });
  }

  /* ---------- FAQ accordion ---------- */
  document.querySelectorAll(".faq-item").forEach(function (item) {
    var q = item.querySelector(".faq-q");
    var a = item.querySelector(".faq-a");
    if (!q || !a) return;
    q.addEventListener("click", function () {
      var isOpen = item.classList.contains("open");
      // close siblings
      item.parentElement.querySelectorAll(".faq-item.open").forEach(function (other) {
        if (other !== item) {
          other.classList.remove("open");
          other.querySelector(".faq-a").style.maxHeight = null;
          other.querySelector(".faq-q").setAttribute("aria-expanded", "false");
        }
      });
      item.classList.toggle("open", !isOpen);
      q.setAttribute("aria-expanded", String(!isOpen));
      a.style.maxHeight = !isOpen ? a.scrollHeight + "px" : null;
    });
  });

  /* ---------- Contact / request-service form ---------- */
  var form = document.getElementById("serviceForm");
  if (form) {
    var status = document.getElementById("formStatus");
    form.addEventListener("submit", function (e) {
      e.preventDefault();
      if (!form.checkValidity()) {
        form.reportValidity();
        return;
      }
      var data = new FormData(form);
      var emergency = data.get("emergency") === "yes";

      // No backend is configured yet: build a pre-filled email as a reliable
      // fallback so no lead is lost. Replace with a form endpoint when ready.
      var lines = [
        "Service request from the BMS & Son's website",
        "",
        "Name: " + (data.get("name") || ""),
        "Phone: " + (data.get("phone") || ""),
        "Email: " + (data.get("email") || ""),
        "Service needed: " + (data.get("service") || ""),
        "Emergency: " + (emergency ? "YES" : "No"),
        "Preferred contact method: " + (data.get("contact_method") || ""),
        "",
        "Message:",
        (data.get("message") || "")
      ];
      var subject = (emergency ? "EMERGENCY — " : "") + "Service Request — " + (data.get("name") || "Website Visitor");
      var mailto = "mailto:?subject=" + encodeURIComponent(subject) + "&body=" + encodeURIComponent(lines.join("\n"));

      if (status) {
        status.className = "form-status ok";
        status.innerHTML = emergency
          ? "For emergencies, please call <a href=\"tel:9059552544\"><strong>905-955-2544</strong></a> now for the fastest response. Your request details have also been prepared below."
          : "Thank you — your request has been prepared. We will be in touch as soon as possible. For anything urgent, call <a href=\"tel:9054769843\"><strong>905-476-9843</strong></a>.";
      }
      window.location.href = mailto;
    });
  }

  /* ---------- Highlight current page in nav ---------- */
  var current = (window.location.pathname.split("/").pop() || "index.html").toLowerCase();
  document.querySelectorAll(".main-nav > a").forEach(function (link) {
    var href = (link.getAttribute("href") || "").toLowerCase();
    if (href === current) link.classList.add("active");
  });

  /* ---------- Section background videos (heating, cooling, water heater) ---------- */
  // Mobile-first: the clips only download on larger screens and when the visitor
  // isn't on Data Saver. On phones the lightweight animated/photo fallback shows
  // instead — saving ~0.8 MB and the video decode on every mobile visit.
  var LOOP_SECONDS = 7;
  // Phones (< 901px) never download the clips; on larger screens they load
  // unless the visitor has Data Saver / a 2G connection turned on.
  var conn = navigator.connection || navigator.webkitConnection || navigator.mozConnection;
  var allowVideo = window.matchMedia("(min-width: 901px)").matches &&
                   !(conn && (conn.saveData || /^(slow-2g|2g)$/.test(conn.effectiveType || "")));
  document.querySelectorAll(".tp-video, .gs-video").forEach(function (vid) {
    vid.addEventListener("loadeddata", function () {
      vid.style.display = "block";
      vid.classList.add("tp-in");
      var p = vid.play();
      if (p && p.catch) p.catch(function () {});
    });
    vid.addEventListener("timeupdate", function () {
      if (vid.currentTime >= LOOP_SECONDS) vid.currentTime = 0;
    });
    // If the file is missing or invalid, keep it hidden (the animation/photo stays).
    vid.addEventListener("error", function () { vid.style.display = "none"; });

    if (allowVideo) {
      var source = vid.querySelector("source[data-src]");
      if (source) {
        source.src = source.getAttribute("data-src");
        vid.load();
      }
    }
  });

  /* ---------- Footer year ---------- */
  var yearEl = document.getElementById("year");
  if (yearEl) yearEl.textContent = String(new Date().getFullYear());
})();
