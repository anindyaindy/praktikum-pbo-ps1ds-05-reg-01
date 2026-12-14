<%@page import="classes.JDBC, classes.Html, java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    int id;
    try {
        id = Integer.parseInt(request.getParameter("id"));
    } catch (NumberFormatException e) {
        response.sendError(400, "ID barang tidak valid.");
        return;
    }

    String nama;
    try (JDBC db = new JDBC();
            ResultSet rs = db.getData("SELECT nama FROM barang WHERE id_barang = ?", id)) {
        if (rs == null) {
            response.sendError(500, "Data barang gagal dibaca.");
            return;
        }
        if (!rs.next()) {
            response.sendError(404, "Barang tidak ditemukan.");
            return;
        }
        nama = rs.getString("nama");
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Edit Barang</title>
    </head>
    <body>
        <h2>Form Edit Barang</h2>
        <% if (request.getAttribute("pesan") != null) { %>
        <p role="alert"><%= request.getAttribute("pesan") %></p>
        <% } %>
        <form method="post" action="BarangServlet?m=upd&amp;id=<%= id %>">
            Nama Barang: <input type="text" name="nama" value="<%= Html.escape(nama) %>"
                                maxlength="20" required /><br /><br />
            <input type="submit" value="Edit" />
        </form>
        <p><a href="daftarbarang.jsp">&larr; Kembali ke Daftar Barang</a></p>
    </body>
</html>
