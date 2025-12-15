<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Login Bantuan Sosial</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            min-height: 100vh;
            background: linear-gradient(135deg, #2c7be5, #5ec8f2);
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .login-card {
            width: 100%;
            max-width: 420px;
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
        }
        .login-header {
            background-color: #2c7be5;
            color: #fff;
            border-top-left-radius: 16px;
            border-top-right-radius: 16px;
            text-align: center;
            padding: 24px;
        }
        .login-header h3 {
            margin: 0;
            font-weight: 600;
        }
        .login-header p {
            margin: 0;
            font-size: 14px;
            opacity: 0.9;
        }
        .form-control {
            border-radius: 10px;
        }
        .btn-login {
            background-color: #2c7be5;
            border: none;
            border-radius: 10px;
            padding: 10px;
            font-weight: 600;
        }
        .btn-login:hover {
            background-color: #1a68d1;
        }
        .login-footer {
            text-align: center;
            font-size: 13px;
            color: #777;
            margin-top: 15px;
        }
    </style>
</head>
<body>

<div class="card login-card">
    <div class="login-header">
        <h3>Login Bantuan Sosial</h3>
        <p>Abiyoso Center Cimahi</p>
    </div>
    <div class="card-body p-4">
        <form action="Pengajuan.jsp" method="post">
            <div class="mb-3">
                <label class="form-label">NIK</label>
                <input type="text" name="nik" class="form-control" placeholder="Masukkan NIK" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Password</label>
                <input type="password" name="password" class="form-control" placeholder="Masukkan Password" required>
            </div>

            <% 
                String error = request.getParameter("error");
                if ("gagal".equals(error)) {
            %>
                <div class="alert alert-danger py-2">NIK atau Password salah!</div>
            <% } else if ("kosong".equals(error)) { %>
                <div class="alert alert-warning py-2">Data tidak boleh kosong!</div>
            <% } else if ("server".equals(error)) { %>
                <div class="alert alert-danger py-2">Terjadi kesalahan server!</div>
            <% } %>

            <div class="d-grid mt-4">
                <button type="submit" class="btn btn-login">Login</button>
            </div>
        </form>

        <div class="login-footer">
            © 2025 Sistem Informasi Bantuan Sosial
        </div>
    </div>
</div>

</body>
</html>