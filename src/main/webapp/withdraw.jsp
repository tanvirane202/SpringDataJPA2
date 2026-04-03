<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Withdraw Amount</title>
  <!-- Bootstrap CSS CDN -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    body {
      background: linear-gradient(to right, #74ebd5, #acb6e5);
      min-height: 100vh;
    }
    .form-container {
      max-width: 500px;
      margin: auto;
      margin-top: 80px;
      background-color: #ffffff;
      border-radius: 15px;
      box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
      padding: 30px;
    }
  </style>
</head>
<body>

  <div class="form-container">
    <h3 class="text-center mb-4 text-primary">Withdraw Amount</h3>
    <form action="/withdrawAmt" method="post">
      <div class="mb-3">
        <label for="accno" class="form-label">Account Number</label>
        <input type="number" class="form-control" id="accno" name="accno" placeholder="Enter your account number" required>
      </div>

      <div class="mb-3">
        <label for="amount" class="form-label">Amount to Withdraw</label>
        <input type="number" class="form-control" id="amount" name="amount" placeholder="Enter amount" required>
      </div>

      <button type="submit" class="btn btn-primary w-100">Withdraw</button>
    </form>
    
    <div class="text-center btn-home">
      <a href="/" class="btn btn-outline-primary mt-3">← Back to Home</a>
    </div>
  </div>

  <!-- Bootstrap JS (Optional if needed) -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
