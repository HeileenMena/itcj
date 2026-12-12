(() => {
    "use strict";

    const shell = document.getElementById("appShell");
    const toggle = document.getElementById("sidebarToggle");

    if (shell && toggle) {
        toggle.addEventListener("click", () => {
            const isMobile = window.matchMedia("(max-width: 800px)").matches;

            if (isMobile) {
                shell.classList.toggle("sidebar-mobile-open");
                toggle.setAttribute(
                    "aria-expanded",
                    shell.classList.contains("sidebar-mobile-open") ? "true" : "false"
                );
            } else {
                shell.classList.toggle("sidebar-collapsed");
                toggle.setAttribute(
                    "aria-expanded",
                    shell.classList.contains("sidebar-collapsed") ? "false" : "true"
                );
            }
        });

        document.addEventListener("click", (event) => {
            if (
                window.matchMedia("(max-width: 800px)").matches &&
                shell.classList.contains("sidebar-mobile-open") &&
                !event.target.closest("#sidebar") &&
                !event.target.closest("#sidebarToggle")
            ) {
                shell.classList.remove("sidebar-mobile-open");
                toggle.setAttribute("aria-expanded", "false");
            }
        });
    }


    // Cambio de periodo académico.
    const periodSelect = document.getElementById("periodSelect");

    if (periodSelect) {
        periodSelect.addEventListener("change", () => {
            const selectedPeriod = periodSelect.value;

            if (!selectedPeriod) return;

            const url = new URL(window.location.href);

            url.searchParams.set("periodo_id", selectedPeriod);

            window.location.assign(url.toString());
        });
    }

})();
