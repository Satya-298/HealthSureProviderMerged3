<%@ page language="java"
         contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Password Reset Successful</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0">

  <style>
    /* full-screen gradient background */
    body {
      margin: 0;
      padding: 0;
      height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
      background: linear-gradient(135deg, #667eea, #764ba2);
      font-family: sans-serif;
      overflow: hidden;
    }

    /* floating circles for subtle motion */
    body::before,
    body::after {
      content: '';
      position: absolute;
      border-radius: 50%;
      background: rgba(255,255,255,0.15);
      animation: float 8s infinite ease-in-out;
    }
    body::before {
      width: 300px; height: 300px;
      top: -100px; left: -100px;
    }
    body::after {
      width: 200px; height: 200px;
      bottom: -80px; right: -80px;
      animation-duration: 10s;
    }
    @keyframes float {
      0%,100% { transform: translate(0,0) scale(1); }
      50%     { transform: translate(20px,20px) scale(1.1); }
    }

    /* toast popup styling */
    .toast {
      position: relative;
      z-index: 1;
      background: #48bb78;
      color: #fff;
      padding: 1rem 2rem;
      border-radius: .5rem;
      box-shadow: 0 8px 20px rgba(0,0,0,0.1);
      opacity: 0;
      animation: fadeInOut 2s ease forwards;
      font-size: 1.125rem;
    }

    @keyframes fadeInOut {
      0%   { opacity: 0; transform: translateY(-20px); }
      10%  { opacity: 1; transform: translateY(0); }
      90%  { opacity: 1; transform: translateY(0); }
      100% { opacity: 0; transform: translateY(-20px); }
    }
  </style>
</head>
<body>
  <div class="toast">Your password has been reset successfully!</div>

  <script>
    // after 2 seconds, send user back to the login page
    setTimeout(function() {
      window.location.href = 'Login.jsf';
    }, 2000);
  </script>
</body>
</html>
