<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Close Account</title>

  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <!-- Bootstrap Icons -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">

  <style>
    body {
      background: linear-gradient(135deg, #ffecd2 0%, #fcb69f 100%);
      font-family: 'Segoe UI', sans-serif;
      min-height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
    }

    .card {
      border-radius: 20px;
      box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
      animation: slideUp 0.6s ease;
    }

    .card-header {
      font-size: 1.5rem;
      font-weight: 600;
      letter-spacing: 0.5px;
    }

    .btn-danger {
      border-radius: 30px;
      font-weight: bold;
      transition: 0.3s ease-in-out;
    }

    .btn-danger:hover {
      background-color: #bb2d3b;
      transform: scale(1.03);
    }

    @keyframes slideUp {
      from {
        opacity: 0;
        transform: translateY(20px);
      }
      to {
        opacity: 1;
        transform: translateY(0);
      }
    }

    .input-group-text {
      background-color: #dc3545;
      color: white;
      border-top-left-radius: 10px;
      border-bottom-left-radius: 10px;
      border: none;
    }

    .form-control {
      border-left: none;
      border-radius: 10px;
    }

  </style>
</head>
<body>

  <div class="container">
    <div class="row justify-content-center">
      <div class="col-md-6">
        <div class="card shadow-lg">
          <div class="card-header bg-danger text-white text-center">
            <i class="bi bi-person-dash-fill me-2"></i>Close Account
          </div>
          <div class="card-body p-4">
            <form action="/closeacc" method="post">
              <div class="mb-4">
                <label for="accno" class="form-label">Account Number</label>
                <div class="input-group">
                  <span class="input-group-text"><i class="bi bi-hash"></i></span>
                  <input type="number" class="form-control" id="accno" name="accno" placeholder="Enter Account Number" required>
                </div>
              </div>
              <div class="d-grid">
                <button type="submit" class="btn btn-danger btn-lg"><i class="bi bi-trash3-fill me-1"></i> Close Account</button>
              </div>
            </form>
            
    <div class="text-center btn-home mt-3">
      <a href="/" class="btn btn-outline-danger">← Back to Home</a>
    </div>
          </div>
        </div>
      </div>
    </div>
  </div>

  <!-- Bootstrap JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
