<%@page import="classes.JDBC, classes.Html, java.sql.ResultSet, java.util.Locale"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Daftar Eksperimen</title>
    </head>
    <body>
        <h2>Daftar Eksperimen</h2>
        <p><a href="tambaheksperimen.jsp">Tambah Eksperimen</a></p>
        <%
            try (JDBC db = new JDBC()) {
                String sql = "SELECT COUNT(*) AS total, AVG(akurasi) AS rata_rata, "
                            + "MAX(akurasi) AS tertinggi FROM eksperimen";
                try (ResultSet ringkasan = db.getData(sql)) {
                    if (ringkasan != null && ringkasan.next()) {
                        int total = ringkasan.getInt("total");
                        String rata = total == 0 ? "-" :
                                String.format(Locale.US, "%.2f%%", ringkasan.getDouble("rata_rata"));
                        String tertinggi = total == 0 ? "-" :
                                String.format(Locale.US, "%.2f%%", ringkasan.getDouble("tertinggi"));
        %>
        <ul>
            <li>Total eksperimen: <%= total %></li>
            <li>Rata-rata akurasi: <%= rata %></li>
            <li>Akurasi tertinggi: <%= tertinggi %></li>
        </ul>
        <%
                    }
                }
        %>
        <table border="1" cellpadding="6" cellspacing="0">
            <tr>
                <th>ID</th>
                <th>Nama Model</th>
                <th>Algoritma</th>
                <th>Akurasi (%)</th>
                <th>Status</th>
                <th>Aksi</th>
            </tr>
            <%
                try (ResultSet rs = db.getData(
                        "SELECT id, nama_model, algoritma, akurasi FROM eksperimen ORDER BY id")) {
                    if (rs == null) {
                        out.print("<tr><td colspan='6'>" + Html.escape(db.message) + "</td></tr>");
                    } else {
                        while (rs.next()) {
                            int id = rs.getInt("id");
                            double akurasi = rs.getDouble("akurasi");
                            String status = akurasi >= 80 ? "Baik" : "Perlu Ditingkatkan";
            %>
            <tr>
                <td><%= id %></td>
                <td><%= Html.escape(rs.getString("nama_model")) %></td>
                <td><%= Html.escape(rs.getString("algoritma")) %></td>
                <td><%= akurasi %></td>
                <td><%= status %></td>
                <td><a href="editeksperimen.jsp?id=<%= id %>">Update</a></td>
            </tr>
            <%
                        }
                    }
                }
            %>
        </table>
        <% } %>
    </body>
</html>
