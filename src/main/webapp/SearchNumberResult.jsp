<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Account Details</title>

  <!-- Bootstrap CSS CDN -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

  <style>
    body {
      background: #f8f9fa;
    }
    .card {
      box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
    }
    th, td {
      padding: 12px;
    }
  </style>
</head>
<body>

  <div class="container my-5">
    <div class="row justify-content-center">
      <div class="col-md-6">

        <div class="card border-primary">
          
          <div class="card-header bg-primary text-white text-center">
            <h4>Account Details</h4>
          </div>

          <div class="card-body bg-white">
            
            <table class="table table-bordered">
              <tbody>
                <tr>
                  <th>Account Number</th>
                  <td>${data.accno}</td>
                </tr>
                <tr>
                  <th>Account Type</th>
                  <td>${data.acctype}</td>
                </tr>
                <tr>
                  <th>Balance</th>
                  <td>${data.balance}</td>
                </tr>
                <tr>
                  <th>Name</th>
                  <td>${data.name}</td>
                </tr>
              </tbody>
            </table>

            <!-- ✅ Back Button -->
            <div class="text-center mt-4">
              <button class="btn btn-secondary px-4" onclick="history.back()">
                ← Back
              </button>
            </div>

          </div>
        </div>

      </div>
    </div>
  </div>

</body>
</html>