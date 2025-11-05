<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width,initial-scale=1" />
  <title>OneAmerican Virtual Login</title>
  <style>
    body { font-family: Arial, sans-serif; display:flex; min-height:100vh; align-items:center; justify-content:center; background:#f4f7fa; margin:0; }
    .card { background:white; padding:24px; border-radius:10px; box-shadow:0 6px 20px rgba(0,0,0,0.08); width:320px; text-align:center; }
    h2 { margin-bottom:16px; color:#0b66ff; }
    label { display:block; margin-top:10px; font-size:13px; color:#333; text-align:left; }
    input { width:100%; padding:10px; margin-top:6px; box-sizing:border-box; border:1px solid #d7dbe0; border-radius:6px; }
    button { width:100%; margin-top:14px; padding:10px; border-radius:6px; border:none; background:#0b66ff; color:white; font-weight:600; cursor:pointer; }
    button:hover { background:#084fd1; }
    .error { color:#b00020; margin-top:10px; font-size:13px; display:none; }
  </style>
</head>
<body>
  <div class="card">
    <h2>OneAmerican Virtual Login</h2>

    <label for="user">Username</label>
    <input id="user" autocomplete="username" placeholder="Enter username" />

    <label for="pass">Password</label>
    <input id="pass" type="password" autocomplete="current-password" placeholder="Enter password" />

    <button id="submit">Sign In</button>
    <div id="error" class="error">Incorrect username or password.</div>
  </div>

  <script>
    (function(){
      const correctUser = "eagle25";
      const correctPass = "123flyfree";

      const user = document.getElementById("user");
      const pass = document.getElementById("pass");
      const btn  = document.getElementById("submit");
      const err  = document.getElementById("error");

      function showError() { err.style.display = "block"; }
      function hideError() { err.style.display = "none"; }

      function tryLogin() {
        hideError();
        const u = (user.value || "").trim();
        const p = (pass.value || "");
        if (u === correctUser && p === correctPass) {
          // Redirect to crew page on success
          window.location.href = "https://sites.google.com/view/oneamericanva/crew";
        } else {
          showError();
        }
      }

      btn.addEventListener("click", tryLogin);
      [user, pass].forEach(el => el.addEventListener("keyup", e => {
        if (e.key === "Enter") tryLogin();
      }));
    })();
  </script>
</body>
</html>
