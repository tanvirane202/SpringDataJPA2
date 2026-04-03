<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Deposit Form</title>
  <!-- Bootstrap CSS CDN -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    body {
      background: linear-gradient(135deg, #d0f0c0, #f5fff5); /* Soft green gradient */
      min-height: 100vh;
    }
  </style>
</head>
<body>

  <div class="container py-5">
    <div class="row justify-content-center">
      <div class="col-md-6">
        <div class="card shadow-lg rounded-4">
          <div class="card-header bg-success text-white text-center">
            <h3>Deposit Amount</h3>
          </div>
          <div class="card-body">
            <form action="depoamt" method="post">
              <div class="mb-3">
                <label for="accno" class="form-label">Account Number</label>
                <input type="number" class="form-control" id="accno" name="accno" required>
              </div>
              <div class="mb-3">
                <label for="amount" class="form-label">Deposit Amount</label>
                <input type="number" class="form-control" id="amount" name="amount" required min="1">
              </div>
              <div class="d-grid">
                <button type="submit" class="btn btn-success">Submit</button>
              </div>
            </form>
             <div class="mt-3 text-center">
            <a href="/" class="btn btn-success">Back to home</a>
            </div>
          </div>
          <div class="card-footer text-center text-muted">
            Please ensure your details are correct before submitting.
          </div>
        </div>
      </div>
    </div>
  </div>

</body>
</html>
