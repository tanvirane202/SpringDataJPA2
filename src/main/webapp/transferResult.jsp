<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Transfer Result</title>
  <!-- Bootstrap CSS CDN -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

  <div class="container mt-5">
    <div class="card shadow-lg rounded-4">
      <div class="card-body">
        <h2 class="card-title text-center text-success">✅ ${msg}</h2>
        <hr>
        <div class="mt-4 fs-5">
          <p><strong>From Account Number:</strong> <span class="text-primary">${f}</span></p>
          <p><strong>To Account Number:</strong> <span class="text-primary">${t}</span></p>
          <p><strong>Amount Transferred:</strong> <span class="text-warning">₹${amt}</span></p>
        </div>
      </div>
    </div>
  </div>

</body>
</html>
