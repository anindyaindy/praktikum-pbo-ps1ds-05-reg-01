<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="id">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Tambah Barang</title>
    </head>
    <body>
        <h2>Form Tambah Barang</h2>
        <% if (request.getAttribute("pesan") != null) { %>
        <p role="alert"><%= request.getAttribute("pesan") %></p>
        <% } %>
        <form method="post" action="BarangServlet">
            <label for="nama-barang">Nama Barang:</label>
            <input type="text" id="nama-barang" name="nama" maxlength="20" required /><br /><br />
            <input type="submit" value="Tambah" />
        </form>
        <br />
        <a href="daftarbarang.jsp">&larr; Kembali ke Daftar Barang</a>
    </body>
</html>
