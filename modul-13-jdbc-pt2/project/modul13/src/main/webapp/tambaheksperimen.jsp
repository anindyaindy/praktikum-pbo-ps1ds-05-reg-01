<%@page import="classes.Html"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Tambah Eksperimen</title>
    </head>
    <body>
        <h2>Form Tambah Eksperimen</h2>
        <% if (request.getAttribute("pesan") != null) { %>
        <p role="alert"><%= request.getAttribute("pesan") %></p>
        <% } %>
        <form method="post" action="EksperimenServlet">
            <label>Nama Model: <input name="nama_model" maxlength="50" required
                   value="<%= Html.escape(request.getParameter("nama_model")) %>" /></label><br /><br />
            <label>Algoritma: <input name="algoritma" maxlength="30" required
                   value="<%= Html.escape(request.getParameter("algoritma")) %>" /></label><br /><br />
            <label>Akurasi (%): <input type="number" name="akurasi" min="0" max="100" step="any" required
                   value="<%= Html.escape(request.getParameter("akurasi")) %>" /></label><br /><br />
            <button type="submit">Tambah</button>
        </form>
        <p><a href="daftareksperimen.jsp">&larr; Kembali ke Daftar Eksperimen</a></p>
    </body>
</html>
