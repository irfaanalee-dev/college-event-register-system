let isRefreshing = false;

async function refreshData() {

    if (isRefreshing || document.hidden) {
        return;
    }

    isRefreshing = true;

    try {
        const response = await fetch(window.location.href, {
            cache: "no-store"
        });

        if (response.redirected) {
            window.location.href = response.url;
            return;
        }

        if (!response.ok) {
            return;
        }

        const html = await response.text();

        const parser = new DOMParser();
        const newDocument = parser.parseFromString(html, "text/html");

        document.querySelectorAll("[data-auto-refresh]").forEach(currentSection => {

            const id = currentSection.id;
            const newSection = newDocument.getElementById(id);

            if (!newSection || currentSection.innerHTML === newSection.innerHTML) {
                return;
            }

            // Preserve faculty dropdown selection
            if (currentSection.tagName === "SELECT") {

                if (document.activeElement === currentSection) {
                    return;
                }

                const selectedValue = currentSection.value;

                currentSection.innerHTML = newSection.innerHTML;

                const optionExists = Array.from(currentSection.options)
                    .some(option => option.value === selectedValue);

                currentSection.value = optionExists ? selectedValue : "";

            } else {
                currentSection.innerHTML = newSection.innerHTML;
            }
        });

    } catch (error) {
        console.error("Automatic update failed:", error);

    } finally {
        isRefreshing = false;
    }
}

setInterval(refreshData, 5000);

document.addEventListener("visibilitychange", () => {
    if (!document.hidden) {
        refreshData();
    }
});