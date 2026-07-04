document.querySelectorAll(".slideshow").forEach((slideshow) => {
  const slides = slideshow.querySelectorAll(".slide");
  const dots = slideshow.querySelectorAll(".dot");
  const prevBtn = slideshow.querySelector(".slideshow-btn.prev");
  const nextBtn = slideshow.querySelector(".slideshow-btn.next");
  let current = 0;
  let timer;

  function showSlide(index) {
    current = (index + slides.length) % slides.length;
    slides.forEach((slide, i) => slide.classList.toggle("active", i === current));
    dots.forEach((dot, i) => dot.classList.toggle("active", i === current));
  }

  function nextSlide() {
    showSlide(current + 1);
  }

  function startAutoplay() {
    clearInterval(timer);
    timer = setInterval(nextSlide, 5000);
  }

  prevBtn.addEventListener("click", () => {
    showSlide(current - 1);
    startAutoplay();
  });

  nextBtn.addEventListener("click", () => {
    nextSlide();
    startAutoplay();
  });

  dots.forEach((dot, i) => {
    dot.addEventListener("click", () => {
      showSlide(i);
      startAutoplay();
    });
  });

  showSlide(0);
  startAutoplay();
});