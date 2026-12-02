for (const carousel of document.querySelectorAll("[data-carousel]")) {
    const slides = Array.from(carousel.querySelectorAll("[data-slide]"));
    const controls = carousel.querySelector("[data-carousel-controls]");
    const filters = carousel.querySelector("[data-carousel-filters]");
    const emptyMessage = carousel.querySelector("[data-carousel-empty]");
    const status = controls.querySelector("[data-page]");
    const dotContainer = controls.querySelector("[data-dots]");
    const previous = controls.querySelector("[data-prev]");
    const next = controls.querySelector("[data-next]");
    const itemsPerPage = Number(carousel.dataset.itemsPerPage ?? 1);
    let visibleSlides;
    let dots;
    let current = 0;

    function show(index) {
        const pageCount = dots.length;
        if (pageCount === 0) return;
        current = (index + pageCount) % pageCount;
        const first = current * itemsPerPage;
        const active = visibleSlides.slice(first, first + itemsPerPage);
        for (const slide of slides) slide.hidden = !active.includes(slide);
        dots.forEach((dot, position) => {
            if (position === current) dot.setAttribute("aria-current", "page");
            else dot.removeAttribute("aria-current");
        });
        status.textContent = `第 ${current + 1} 页，共 ${pageCount} 页`;
    }

    function select(kind) {
        for (const slide of slides) slide.hidden = true;
        visibleSlides = slides.filter(slide => kind ? slide.dataset.kind === kind : slide.dataset.categoryOnly !== "true");
        const pageCount = Math.ceil(visibleSlides.length / itemsPerPage);
        dots = Array.from({ length: pageCount }, (_, index) => {
            const dot = document.createElement("button");
            dot.type = "button";
            dot.className = "page-dot";
            dot.setAttribute("aria-label", `第 ${index + 1} 页`);
            dot.addEventListener("click", () => show(index));
            return dot;
        });
        dotContainer.replaceChildren(...dots);
        controls.hidden = pageCount === 0;
        previous.disabled = next.disabled = pageCount <= 1;
        if (emptyMessage) emptyMessage.hidden = pageCount > 0;
        show(0);
    }

    previous.addEventListener("click", () => show(current - 1));
    next.addEventListener("click", () => show(current + 1));
    if (filters) {
        const buttons = [...filters.querySelectorAll("button[data-kind]")];
        for (const button of buttons) {
            button.addEventListener("click", () => {
                for (const choice of buttons) choice.setAttribute("aria-pressed", String(choice === button));
                select(button.dataset.kind);
            });
        }
        filters.hidden = false;
    }
    select("");
}

let releaseRequest;
document.addEventListener("click", async event => {
    if (event.defaultPrevented || event.button !== 0 || event.metaKey || event.ctrlKey || event.shiftKey || event.altKey) return;
    const link = event.target.closest(".release-pages a[href], .selection-heading .home-filters a[href], .chart-filters a[href]");
    if (!link) return;
    event.preventDefault();
    releaseRequest?.abort();
    if (link.hasAttribute("aria-current")) return;

    const request = new AbortController();
    releaseRequest = request;
    try {
        const response = await fetch(link.href, { signal: request.signal });
        if (!response.ok) throw new Error("Could not load the homepage section");
        const next = new DOMParser().parseFromString(await response.text(), "text/html");
        const shelf = next.querySelector("#book-selection");
        const isChart = Boolean(link.closest(".chart-filters"));
        const chartSelector = isChart ? "#monthly-chart" : ".chart-filters";
        const chartPart = next.querySelector(chartSelector);
        if (!shelf || !chartPart) throw new Error("Incomplete homepage section");
        if (request.signal.aborted) return;

        document.querySelector("#book-selection").replaceWith(shelf);
        document.querySelector(chartSelector).replaceWith(chartPart);
        history.replaceState(history.state, "", link.href);
        if (event.detail === 0) {
            const focus = isChart ? chartPart.querySelector(".chart-filters [aria-current]")
                : shelf.querySelector(link.closest(".home-filters") ? ".home-filters [aria-current]" : ".release-pages [aria-current]");
            focus?.focus({ preventScroll: true });
        }
    } catch (error) {
        if (!request.signal.aborted) location.assign(link.href);
    } finally {
        if (releaseRequest === request) releaseRequest = undefined;
    }
});
