<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Welcome - ASHWIN</title>
  <style>
    html, body {
      height: 100%;
      margin: 0;
      overflow: hidden;
      font-family: "Segoe UI", Roboto, sans-serif;
      color: white;
    }

    body {
      background: linear-gradient(-45deg, #ee7752, #e73c7e, #23a6d5, #23d5ab);
      background-size: 400% 400%;
      animation: gradientBG 10s ease infinite;
      display: flex;
      flex-direction: column;
      justify-content: center;
      align-items: center;
    }

    @keyframes gradientBG {
      0% { background-position: 0% 50%; }
      50% { background-position: 100% 50%; }
      100% { background-position: 0% 50%; }
    }

    h1 {
      font-size: 4em;
      letter-spacing: 4px;
      text-transform: uppercase;
      text-shadow: 0 0 20px rgba(255,255,255,0.6);
      animation: glow 3s ease-in-out infinite alternate;
    }

    @keyframes glow {
      from { text-shadow: 0 0 10px #fff, 0 0 20px #ff6b6b, 0 0 30px #ff6b6b; }
      to { text-shadow: 0 0 20px #fff, 0 0 30px #ffd56b, 0 0 40px #ffd56b; }
    }

    .clock {
      font-size: 2em;
      margin-top: 20px;
      background: rgba(0,0,0,0.3);
      padding: 10px 20px;
      border-radius: 12px;
      box-shadow: 0 0 10px rgba(255,255,255,0.3);
    }

    canvas {
      position: absolute;
      top: 0;
      left: 0;
      z-index: 0;
    }

    .content {
      position: relative;
      z-index: 2;
      text-align: center;
    }
  </style>
</head>
<body>
<canvas id="stars"></canvas>

<div class="content">
  <h1>WELCOME, ASHWIN 🌟</h1>
  <div class="clock" id="clock"></div>
</div>

<script>
  // ========== Animated STAR Background ==========
  const canvas = document.getElementById("stars");
  const ctx = canvas.getContext("2d");
  let w, h, stars = [];

  function resize() {
    w = canvas.width = window.innerWidth;
    h = canvas.height = window.innerHeight;
    stars = Array.from({length: 80}, () => ({
      x: Math.random() * w,
      y: Math.random() * h,
      r: Math.random() * 2,
      d: Math.random() * 1
    }));
  }

  function drawStars() {
    ctx.clearRect(0, 0, w, h);
    ctx.fillStyle = "white";
    for (let s of stars) {
      ctx.beginPath();
      ctx.arc(s.x, s.y, s.r, 0, Math.PI * 2);
      ctx.fill();
    }
    moveStars();
    requestAnimationFrame(drawStars);
  }

  function moveStars() {
    for (let s of stars) {
      s.y += s.d;
      if (s.y > h) s.y = 0;
    }
  }

  window.addEventListener("resize", resize);
  resize();
  drawStars();

  // ========== Live Clock ==========
  function updateClock() {
    const now = new Date();
    const time = now.toLocaleTimeString();
    document.getElementById("clock").innerText = time;
  }
  setInterval(updateClock, 1000);
  updateClock();
</script>
</body>
</html>

