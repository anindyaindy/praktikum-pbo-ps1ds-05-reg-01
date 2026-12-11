package servlets;

import classes.JDBC;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "BarangServlet", urlPatterns = {"/BarangServlet"})
public class BarangServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        response.sendRedirect("tambahbarang.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String nama = request.getParameter("nama");
        if (nama == null || nama.isBlank() || nama.strip().length() > 20) {
            request.setAttribute("pesan", "Nama barang wajib diisi, maksimal 20 karakter.");
            request.getRequestDispatcher("tambahbarang.jsp").forward(request, response);
            return;
        }

        try (JDBC db = new JDBC()) {
            if (db.runQuery("INSERT INTO barang (nama) VALUES (?)", nama.strip()) != 1) {
                response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                        "Data barang gagal disimpan.");
                return;
            }
        }
        response.sendRedirect("daftarbarang.jsp");
    }
}
