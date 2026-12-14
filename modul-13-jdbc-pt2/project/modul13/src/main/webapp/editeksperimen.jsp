<%@page import="classes.JDBC, classes.Html, java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    int id;
    try {
        id = Integer.parseInt(request.getParameter("id"));
    } catch (NumberFormatException e) {
        response.sendError(400, "ID eksperimen tidak valid.");
        return;
    }

    String nama;
    String algoritma;
    String akurasi;
    try (JDBC db = new JDBC();
            ResultSet rs = db.getData(
                    "SELECT nama_model, algoritma, akurasi FROM eksperimen WHERE id = ?", id)) {
        if (rs == null) {
            response.sendError(500, "Data eksperimen gagal dibaca.");
            return;
        }
        if (!rs.next()) {
            response.sendError(404, "Eksperimen tidak ditemukan.");
            return;
        }
        nama = rs.getString("nama_model");
        algoritma = rs.getString("algoritma");
        akurasi = String.valueOf(rs.getDouble("akurasi"));
    }
    if (request.getAttribute("pesan") != null) {
        nama = request.getParameter("nama_model");
        algoritma = request.getParameter("algoritma");
        akurasi = request.getParameter("akurasi");
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Edit Eksperimen</title>
    </head>
    <body>
        <h2>Form Edit Eksperimen</h2>
        <% if (request.getAttribute("pesan") != null) { %>
        <p role="alert"><%= request.getAttribute("pesan") %></p>
        <% } %>
        <form method="post" action="EksperimenServlet?m=upd&amp;id=<%= id %>">
            <label>Nama Model: <input name="nama_model" maxlength="50" required
                   value="<%= Html.escape(nama) %>" /></label><br /><br />
            <label>Algoritma: <input name="algoritma" maxlength="30" required
                   value="<%= Html.escape(algoritma) %>" /></label><br /><br />
            <label>Akurasi (%): <input type="number" name="akurasi" min="0" max="100" step="any" required
                   value="<%= Html.escape(akurasi) %>" /></label><br /><br />
            <button type="submit">Simpan</button>
        </form>
        <p><a href="daftareksperimen.jsp">&larr; Kembali ke Daftar Eksperimen</a></p>
    </body>
</html>
