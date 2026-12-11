<%@page import="classes.JDBC, classes.Html, java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Daftar Barang</title>
    </head>
    <body>
        <h2>Daftar Barang</h2>
        <p><a href="tambahbarang.jsp">+ Tambah Barang Baru</a></p>

        <table border="1" cellpadding="6" cellspacing="0">
            <tr>
                <th>ID</th>
                <th>Nama</th>
            </tr>
            <%
                try (JDBC db = new JDBC();
                        ResultSet rs = db.getData("SELECT id_barang, nama FROM barang ORDER BY id_barang")) {
                    if (rs == null) {
                        out.print("<tr><td colspan='2'>" + Html.escape(db.message) + "</td></tr>");
                    } else {
                        while (rs.next()) {
                            out.print("<tr>");
                            out.print("<td>" + rs.getInt("id_barang") + "</td>");
                            out.print("<td>" + Html.escape(rs.getString("nama")) + "</td>");
                            out.print("</tr>");
                        }
                    }
                }
            %>
        </table>
    </body>
</html>
