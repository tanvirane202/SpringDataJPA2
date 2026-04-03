<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Account Form</title>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  
  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

  <style>
    body {
      background: linear-gradient(to right, #c9d6ff, #e2e2e2);
      font-family: 'Segoe UI', sans-serif;
    }
    .navbar {
      background-color: #003366;
    }
    .navbar-brand, .nav-link {
      color: #ffffff !important;
    }
    .form-container {
      background-color: #ffffff;
      border-radius: 15px;
      padding: 30px;
      margin-top: 30px;
      box-shadow: 0 4px 10px rgba(0,0,0,0.2);
    }
  </style>
</head>
<body>

  <!-- Navbar -->
  <nav class="navbar navbar-expand-lg">
    <div class="container-fluid">
      <a class="navbar-brand" href="#">Bank System</a>
      <button class="navbar-toggler text-white" type="button" data-bs-toggle="collapse" data-bs-target="#navbarMenu">
        <span class="navbar-toggler-icon"></span>
      </button>
      <div class="collapse navbar-collapse" id="navbarMenu">
        <ul class="navbar-nav ms-auto">
          <li class="nav-item"><a class="nav-link" href="/withdraw">Withdraw</a></li>
          <li class="nav-item"><a class="nav-link" href="/deposit">Deposit</a></li>
          <li class="nav-item"><a class="nav-link" href="/search">Search</a></li>
          <li class="nav-item"><a class="nav-link" href="transfer">Transfer</a></li>
          <li class="nav-item"><a class="nav-link" href="/report">Report</a></li>
          <li class="nav-item"><a class="nav-link" href="/close">Close Account</a></li>
        </ul>
      </div>
    </div>
  </nav>

  <!-- Form -->
  <div class="container">
    <div class="row justify-content-center">
      <div class="col-md-6 form-container">
        <h3 class="text-center mb-4 text-primary">Add New Account</h3>
        <form action="/addacc" method="post">
          <div class="mb-3">
            <label for="accno" class="form-label">Account Number</label>
            <input type="number" class="form-control" id="accno" name="accno" required>
          </div>
          <div class="mb-3">
            <label for="name" class="form-label">Account Holder Name</label>
            <input type="text" class="form-control" id="name" name="name" autocomplete="off" required>
          </div>
          <div class="mb-3">
            <label for="acctype" class="form-label">Account Type</label>
            <select class="form-select" id="acctype" name="acctype" required>
              <option value="">-- Select --</option>
              <option value="Saving">Saving</option>
              <option value="Current">Current</option>
              <option value="Fixed Deposit">Fixed Deposit</option>
              <option value="PPF">PPF</option>
            </select>
          </div>
          <div class="mb-3">
            <label for="balance" class="form-label">Balance</label>
            <input type="number" class="form-control" id="balance" name="balance" required>
          </div>
          <div class="d-grid">
            <button type="submit" class="btn btn-success">Submit Account</button>
          </div>
        </form>
      </div>
    </div>
  </div>

  <!-- Bootstrap JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>