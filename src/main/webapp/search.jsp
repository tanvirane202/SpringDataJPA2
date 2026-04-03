<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Search Account</title>
  <!-- Bootstrap CSS CDN -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    body {
      background: linear-gradient(135deg, #fdfbfb, #ebedee); /* Light gradient background */
      min-height: 100vh;
    }
  </style>
</head>
<body>

  <div class="container py-5">
    <div class="row justify-content-center">
      <div class="col-md-6">
        <div class="card shadow-lg rounded-4">
          <div class="card-header bg-info text-white text-center">
            <h3>Search by Account Number</h3>
          </div>
          <div class="card-body">
            <form action="/searchno" method="post">
              <div class="mb-3">
                <label for="accno" class="form-label">Account Number</label>
                <input type="number" class="form-control" id="accno" name="accno" required placeholder="Enter your account number">
              </div>
              <div class="d-grid">
                <button type="submit" class="btn btn-info">Search</button>
              </div>
            </form>
            <div class="mt-3 text-center">
            <a href="/" class="btn btn-info">Back to home</a>
            </div>
          </div>
          <div class="card-footer text-center text-muted">
            Enter a valid account number to search details.
          </div>
        </div>
      </div>
    </div>
  </div>

</body>
</html>
