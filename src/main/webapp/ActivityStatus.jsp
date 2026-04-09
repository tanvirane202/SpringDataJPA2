<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Account Status</title>
  
  <!-- Bootstrap CDN -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

  <div class="container mt-5">
    <div class="card shadow-lg rounded-4">
      
      <div class="card-header bg-primary text-white text-center">
        <h2>Account Management</h2>
      </div>

      <div class="card-body text-center">
        <hr>

        <h3 class="text-success mb-4">${msg}</h3>
        <p class="fs-5">
          Status: <span class="fw-bold text-primary">${status}</span>
        </p>

        <!-- ✅ Back Button -->
        <div class="mt-4">
          <button class="btn btn-secondary" onclick="history.back()">
            ← Back
          </button>
        </div>

      </div>
    </div>
  </div>

</body>
</html>