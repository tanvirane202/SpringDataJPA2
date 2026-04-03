<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Transfer Money</title>
  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    body {
      background: linear-gradient(to right, #ffecd2, #fcb69f);
      min-height: 100vh;
    }
    .form-container {
      max-width: 550px;
      margin: 80px auto;
      background-color: #ffffff;
      padding: 35px;
      border-radius: 15px;
      box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
    }
  </style>
</head>
<body>

  <div class="form-container">
    <h3 class="text-center text-danger mb-4">Transfer Money</h3>
    <form action="/transferamt" method="post">
      <div class="mb-3">
        <label for="fromAcc" class="form-label">From Account Number</label>
        <input type="number" class="form-control" id="accno" name="fno" placeholder="Enter source account number" required>
      </div>

      <div class="mb-3">
        <label for="toAcc" class="form-label">To Account Number</label>
        <input type="number" class="form-control" id="accno" name="tno" placeholder="Enter destination account number" required>
      </div>

      <div class="mb-3">
        <label for="amount" class="form-label">Amount to Transfer</label>
        <input type="number" class="form-control" id="amount" name="amount" placeholder="Enter amount" required>
      </div>

      <button type="submit" class="btn btn-danger w-100">Transfer</button>
    </form>
     <div class="mt-3 text-center">
            <a href="/" class="btn btn-danger">Back to home</a>
            </div>
  </div>

  <!-- Optional Bootstrap JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
