<%@page import="classes.Html"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="id">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Modul 13 - JDBC Part 2</title>
    </head>
    <body>
        <h2>Form Input Mahasiswa</h2>
        <form action="PrakServlet" method="POST">
            <label for="nim">NIM:</label><br />
            <input type="text" id="nim" name="nim" required /><br /><br />
            <label for="nama">Nama:</label><br />
            <input type="text" id="nama" name="nama" required /><br /><br />
            <button type="submit">Kirim</button>
        </form>

        <%
            String nim = (String) request.getAttribute("nim");
            String nama = (String) request.getAttribute("nama");

            if (nim != null && nama != null) {
        %>
        <hr />
        <h3>Hasil dari Servlet:</h3>
        <p><strong>NIM:</strong> <%= Html.escape(nim) %></p>
        <p><strong>Nama:</strong> <%= Html.escape(nama) %></p>
        <% } %>
        <p>
            <a href="jdbc.jsp">Uji JDBC</a> |
            <a href="daftarbarang.jsp">Daftar Barang</a> |
            <a href="daftareksperimen.jsp">Daftar Eksperimen</a>
        </p>
    </body>
</html>
