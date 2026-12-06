// If you want to use Phoenix channels, run `mix help phx.gen.channel`
// to get started and then uncomment the line below.
// import "./user_socket.js"

// You can include dependencies in two ways.
//
// The simplest option is to put them in assets/vendor and
// import them using relative paths:
//
//     import "../vendor/some-package.js"
//
// Alternatively, you can `npm install some-package --prefix assets` and import
// them using a path starting with the package name:
//
//     import "some-package"
//
// If you have dependencies that try to import CSS, esbuild will generate a separate `app.css` file.
// To load it, simply add a second `<link>` to your `root.html.heex` file.

// Include phoenix_html to handle method=PUT/DELETE in forms and buttons.
import "phoenix_html";
// Establish Phoenix Socket and LiveView configuration.
// import {Socket} from "phoenix"
// import {LiveSocket} from "phoenix_live_view"
// import {hooks as colocatedHooks} from "phoenix-colocated/kraluk_kurkierewicz"
// import topbar from "../vendor/topbar"

// const csrfToken = document.querySelector("meta[name='csrf-token']").getAttribute("content")
// const liveSocket = new LiveSocket("/live", Socket, {
//   longPollFallbackMs: 2500,
//   params: {_csrf_token: csrfToken},
//   hooks: {...colocatedHooks},
// })

// Show progress bar on live navigation and form submits
// topbar.config({barColors: {0: "#29d"}, shadowColor: "rgba(0, 0, 0, .3)"})
// window.addEventListener("phx:page-loading-start", _info => topbar.show(300))
// window.addEventListener("phx:page-loading-stop", _info => topbar.hide())

// connect if there are any LiveViews on the page
// liveSocket.connect()

// expose liveSocket on window for web console debug logs and latency simulation:
// >> liveSocket.enableDebug()
// >> liveSocket.enableLatencySim(1000)  // enabled for duration of browser session
// >> liveSocket.disableLatencySim()
// window.liveSocket = liveSocket

// The lines below enable quality of life phoenix_live_reload
// development features:
//
//     1. stream server logs to the browser console
//     2. click on elements to jump to their definitions in your code editor
//
// if (process.env.NODE_ENV === "development") {
//   window.addEventListener("phx:live_reload:attached", ({detail: reloader}) => {
//     // Enable server log streaming to client.
//     // Disable with reloader.disableServerLogs()
//     reloader.enableServerLogs()
//
//     // Open configured PLUG_EDITOR at file:line of the clicked element's HEEx component
//     //
//     //   * click with "c" key pressed to open at caller location
//     //   * click with "d" key pressed to open at function component definition location
//     let keyDown
//     window.addEventListener("keydown", e => keyDown = e.key)
//     window.addEventListener("keyup", _e => keyDown = null)
//     window.addEventListener("click", e => {
//       if(keyDown === "c"){
//         e.preventDefault()
//         e.stopImmediatePropagation()
//         reloader.openEditorAtCaller(e.target)
//       } else if(keyDown === "d"){
//         e.preventDefault()
//         e.stopImmediatePropagation()
//         reloader.openEditorAtDef(e.target)
//       }
//     }, true)
//
//     window.liveReloader = reloader
//   })
// }

// Handle flash close
document.querySelectorAll("[role=alert][data-flash]").forEach((el) => {
  el.addEventListener("click", () => {
    el.setAttribute("hidden", "");
  });
});

// Kraluk Kurkierewicz home page interactions.
// Guarded so it is a no-op on pages that don't render these elements.
(function () {
  // Mobile menu
  const nav = document.getElementById("nav");
  const toggle = document.getElementById("nav-toggle");
  if (nav && toggle) {
    toggle.addEventListener("click", () => {
      const open = nav.toggleAttribute("data-open");
      toggle.setAttribute("aria-expanded", open);
    });
    nav.addEventListener("click", (e) => {
      if (e.target.closest("a")) {
        nav.removeAttribute("data-open");
        toggle.setAttribute("aria-expanded", "false");
      }
    });
  }

  // Scroll-spy: underline the nav item whose section is currently in view.
  // No-op on pages without those sections (e.g. the blog), where the active
  // item is already marked server-side via aria-current.
  const spyLinks = Array.from(document.querySelectorAll("#nav a[data-nav]"));
  const linkBySection = {};
  const spySections = [];
  for (const link of spyLinks) {
    const section = document.getElementById(link.dataset.nav);
    if (section) {
      linkBySection[link.dataset.nav] = link;
      spySections.push(section);
    }
  }
  if (spySections.length && "IntersectionObserver" in window) {
    const spy = new IntersectionObserver(
      (entries) => {
        for (const entry of entries) {
          if (!entry.isIntersecting) continue;
          spyLinks.forEach((l) => l.removeAttribute("aria-current"));
          linkBySection[entry.target.id]?.setAttribute("aria-current", "page");
        }
      },
      { rootMargin: "-45% 0px -50% 0px", threshold: 0 },
    );
    spySections.forEach((s) => spy.observe(s));
  }

  // Overpayment calculator on /uslugi/zawyzony-metraz:
  // (contract area - real area) x price per m2. Accepts "55,81" and "8 249,75".
  const calc = document.getElementById("metraz-calc");
  if (calc) {
    const parse = (id) =>
      parseFloat(
        document.getElementById(id).value.replace(/\s/g, "").replace(",", "."),
      );
    const diffEl = document.getElementById("metraz-calc-diff");
    const resultEl = document.getElementById("metraz-calc-result");
    const noteEl = document.getElementById("metraz-calc-note");
    const num = (value) =>
      value.toLocaleString("pl-PL", {
        minimumFractionDigits: 2,
        maximumFractionDigits: 2,
      });

    const update = () => {
      const contract = parse("metraz-calc-contract");
      const real = parse("metraz-calc-real");
      const price = parse("metraz-calc-price");
      const valid = [contract, real, price].every((v) => Number.isFinite(v) && v > 0);

      if (!valid) {
        diffEl.textContent = "-";
        resultEl.textContent = "-";
        noteEl.textContent = "Uzupełnij wszystkie trzy pola liczbami większymi od zera.";
      } else if (real >= contract) {
        diffEl.textContent = "0,00 m²";
        resultEl.textContent = "0,00 zł";
        noteEl.textContent =
          "Powierzchnia bez ścianek nie jest mniejsza niż powierzchnia rozliczona przez dewelopera - brak nadpłaty.";
      } else {
        const diff = contract - real;
        diffEl.textContent = `${num(diff)} m²`;
        resultEl.textContent = `${num(diff * price)} zł`;
        noteEl.textContent =
          "Szacunek bez odsetek. O wyniku sprawy decyduje treść umowy i pomiar.";
      }
    };

    calc.addEventListener("input", update);
    calc.addEventListener("submit", (e) => e.preventDefault());
  }

  // Contact form - sends the message through the backend (Brevo).
  const form = document.getElementById("contact-form");
  const status = document.getElementById("form-status");
  if (form && status) {
    const csrfToken = document
      .querySelector("meta[name='csrf-token']")
      ?.getAttribute("content");
    const submitBtn = form.querySelector("button[type='submit']");

    form.addEventListener("submit", async (e) => {
      e.preventDefault();

      const payload = Object.fromEntries(new FormData(form).entries());

      if (submitBtn) submitBtn.disabled = true;
      status.hidden = true;

      try {
        const res = await fetch("/api/kontakt", {
          method: "POST",
          headers: {
            "content-type": "application/json",
            accept: "application/json",
            "x-csrf-token": csrfToken,
          },
          body: JSON.stringify(payload),
        });
        const data = await res.json().catch(() => ({}));

        status.textContent =
          data.message ||
          (res.ok
            ? "Wiadomość wysłana. Dziękujemy!"
            : "Nie udało się wysłać wiadomości. Spróbuj ponownie.");

        if (res.ok) {
          form.reset();
          // Custom Plausible goal: a real, successful contact-form send.
          window.plausible?.("Kontakt");
        }
      } catch {
        status.textContent =
          "Nie udało się wysłać wiadomości. Spróbuj ponownie.";
      } finally {
        status.hidden = false;
        if (submitBtn) submitBtn.disabled = false;
      }
    });
  }

  // Scroll-depth goal: fire "Scroll" once per milestone the visitor reaches.
  const scrollMilestones = [25, 50, 75, 90];
  const firedMilestones = new Set();

  const trackScrollDepth = () => {
    const doc = document.documentElement;
    const scrollable = doc.scrollHeight - window.innerHeight;
    if (scrollable <= 0) return;
    const percent = (window.scrollY / scrollable) * 100;

    for (const milestone of scrollMilestones) {
      if (percent >= milestone && !firedMilestones.has(milestone)) {
        firedMilestones.add(milestone);
        window.plausible?.("Scroll", { props: { glebokosc: `${milestone}%` } });
      }
    }

    if (firedMilestones.size === scrollMilestones.length) {
      window.removeEventListener("scroll", trackScrollDepth);
    }
  };

  window.addEventListener("scroll", trackScrollDepth, { passive: true });
})();
