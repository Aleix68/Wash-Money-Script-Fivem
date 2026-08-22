const toast = document.getElementById("toast");
const lavarBtn = document.getElementById("lavar");
let translations = {};

function translate(key) {
    return translations[key] || key;
}

function applyTranslations(data) {
    translations = data.translations || {};
    document.documentElement.lang = data.locale || "es";

    document.querySelectorAll("[data-i18n]").forEach((element) => {
        element.textContent = translate(element.dataset.i18n);
    });

    document.querySelectorAll("[data-i18n-placeholder]").forEach((element) => {
        element.placeholder = translate(element.dataset.i18nPlaceholder);
    });
}

function showToast(msg, duration = 3000) {
    toast.textContent = msg;
    toast.classList.add("visible");
    clearTimeout(toast._timer);
    toast._timer = setTimeout(() => toast.classList.remove("visible"), duration);
}

window.addEventListener('message', function(event) {
    const data = event.data;

    if (data.action === "show") {
        applyTranslations(data);
        document.getElementById("level").innerText = data.level;
        document.getElementById("xp").innerText = Number(data.xp).toLocaleString();
        document.getElementById("nextxp").innerText = Number(data.nextXP).toLocaleString();
        document.getElementById("progress").style.width = data.progress + "%";
        document.getElementById("percent").innerText = data.progress + "%";
        document.getElementById("cantidad").value = "";
        toast.classList.remove("visible");
        document.body.classList.add("visible");
    }

    if (data.action === "hide") {
        document.body.classList.remove("visible");
    }
});

lavarBtn.addEventListener("click", () => {
    const input = document.getElementById("cantidad");
    const cantidad = parseInt(input.value, 10);

    if (!cantidad || cantidad <= 0) {
        showToast(translate("invalidAmount"));
        input.focus();
        return;
    }

    lavarBtn.disabled = true;

    fetch(`https://${GetParentResourceName()}/lavar`, {
        method: "POST",
        body: JSON.stringify({ cantidad: cantidad })
    }).finally(() => {
        lavarBtn.disabled = false;
    });

    document.body.classList.remove("visible");
});

document.getElementById("cerrar").addEventListener("click", () => {
    fetch(`https://${GetParentResourceName()}/cerrar`, {
        method: "POST"
    });
    document.body.classList.remove("visible");
});
