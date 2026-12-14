<%@page import="classes.JDBC, classes.Html"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="id">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Uji Query JDBC</title>
    </head>
    <body>
        <%
            JDBC db = new JDBC();
            if (db.isConnected) {
                try {
                    out.print("<h2>" + Html.escape(db.message) + "</h2>");
                    db.runQuery("INSERT INTO barang (nama) VALUES (?)", "PC");
                    out.print("<p>" + Html.escape(db.message) + "</p>");
                } finally {
                    db.disconnect();
                }
                out.print("<p>" + Html.escape(db.message) + "</p>");
            } else {
                out.print("<h2>Database Connection Failed</h2>");
                out.print("<p>" + Html.escape(db.message) + "</p>");
            }
        %>
    </body>
</html>
