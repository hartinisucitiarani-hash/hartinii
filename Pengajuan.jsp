<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Pengajuan Bantuan Sosial</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background: linear-gradient(135deg, #e9f2ff, #f8fbff);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .card {
            border-radius: 18px;
            box-shadow: 0 12px 30px rgba(0,0,0,0.1);
            border: none;
        }
        .card-header {
            border-radius: 18px 18px 0 0;
        }
        .header-title {
            font-weight: 600;
        }
        label {
            font-weight: 500;
        }
    </style>
</head>
<body>

<!-- NAVBAR -->
<nav class="navbar navbar-dark bg-primary shadow-sm">
    <div class="container">
        <span class="navbar-brand fw-semibold">Sistem Bantuan Sosial</span>
        <span class="text-white">
            NIK: <b><%= session.getAttribute("nik") != null ? session.getAttribute("nik") : "-" %></b>
        </span>
    </div>
</nav>

<!-- CONTENT -->
<div class="container mt-5 mb-5">
    <div class="card">
        <div class="card-header bg-primary text-white text-center py-4">
            <h4 class="header-title mb-1">Form Pengajuan Bantuan Sosial</h4>
            <small>Silakan isi data dengan benar dan lengkap</small>
        </div>

        <div class="card-body p-4">
            <form action="Status.jsp" method="post">

                <!-- NIK & NAMA -->
                <div class="row mb-3">
                    <div class="col-md-6">
                        <label class="form-label">NIK</label>
                        <input type="text" name="nik" class="form-control"
                               value="<%= session.getAttribute("nik") != null ? session.getAttribute("nik") : "" %>"
                               placeholder="Masukkan NIK"
                               required>
                    </div>

                    <div class="col-md-6">
                        <label class="form-label">Nama Lengkap</label>
                        <input type="text" name="nama" class="form-control"
                               placeholder="Nama sesuai KTP" required>
                    </div>
                </div>

                <!-- JENIS & PENGHASILAN -->
                <div class="row mb-3">
                    <div class="col-md-6">
                        <label class="form-label">Jenis Bantuan</label>
                        <select name="jenis_bantuan" class="form-select" required>
                            <option value="">-- Pilih Jenis Bantuan --</option>
                            <option value="Sembako">Bantuan Sembako</option>
                            <option value="Tunai">Bantuan Tunai</option>
                            <option value="Pendidikan">Bantuan Pendidikan</option>
                            <option value="Kesehatan">Bantuan Kesehatan</option>
                        </select>
                    </div>

                    <div class="col-md-6">
                        <label class="form-label">Penghasilan / Bulan</label>
                        <input type="number" name="penghasilan" class="form-control"
                               placeholder="Contoh: 1500000" required>
                    </div>
                </div>

                <!-- ALAMAT -->
                <div class="mb-3">
                    <label class="form-label">Alamat Lengkap</label>
                    <textarea name="alamat" class="form-control" rows="3"
                              placeholder="Alamat sesuai domisili" required></textarea>
                </div>

                <!-- ALASAN -->
                <div class="mb-4">
                    <label class="form-label">Alasan Pengajuan</label>
                    <textarea name="alasan" class="form-control" rows="4"
                              placeholder="Jelaskan kondisi ekonomi Anda" required></textarea>
                </div>

                <!-- STATUS -->
                <%
                    String status = request.getParameter("status");
                    if ("berhasil".equals(status)) {
                %>
                    <div class="alert alert-success text-center">
                        Pengajuan berhasil dikirim
                    </div>
                <% } else if ("gagal".equals(status)) { %>
                    <div class="alert alert-danger text-center">
                        Pengajuan gagal diproses
                    </div>
                <% } %>

                <!-- BUTTON -->
                <div class="d-grid">
                    <button type="submit" class="btn btn-primary btn-lg">
                        Kirim Pengajuan
                    </button>
                </div>

            </form>
        </div>
    </div>
</div>

</body>
</html>
