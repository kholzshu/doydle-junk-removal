document.querySelectorAll("form[data-form]").forEach((form) => {
  form.addEventListener("submit", (event) => {
    event.preventDefault();
    const success = form.querySelector(".form-success");
    if (success) {
      success.hidden = false;
      form.reset();
      success.scrollIntoView({ behavior: "smooth", block: "nearest" });
    }
  });
});