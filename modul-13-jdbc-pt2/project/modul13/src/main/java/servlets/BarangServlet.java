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
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String menu = request.getParameter("m");
        boolean ubah = "upd".equals(menu);
        boolean hapus = "del".equals(menu);
        if (menu != null && !ubah && !hapus) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Aksi barang tidak dikenal.");
            return;
        }

        int id = 0;
        if (ubah || hapus) {
            try {
                id = Integer.parseInt(request.getParameter("id"));
            } catch (NumberFormatException e) {
                // ID yang kosong atau bukan angka tetap bernilai nol.
            }
            if (id < 1) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "ID barang tidak valid.");
                return;
            }
        }

        String nama = request.getParameter("nama");
        if (!hapus && (nama == null || nama.isBlank() || nama.strip().length() > 20)) {
            request.setAttribute("pesan", "Nama barang wajib diisi, maksimal 20 karakter.");
            String form = ubah ? "editbarang.jsp" : "tambahbarang.jsp";
            request.getRequestDispatcher(form).forward(request, response);
            return;
        }

        try (JDBC db = new JDBC()) {
            int hasil;
            if (ubah) {
                hasil = db.runQuery("UPDATE barang SET nama = ? WHERE id_barang = ?", nama.strip(), id);
            } else if (hapus) {
                hasil = db.runQuery("DELETE FROM barang WHERE id_barang = ?", id);
            } else {
                hasil = db.runQuery("INSERT INTO barang (nama) VALUES (?)", nama.strip());
            }

            if (hasil < 0) {
                response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                        "Perubahan data barang gagal disimpan.");
                return;
            }
            if (hasil == 0) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Barang tidak ditemukan.");
                return;
            }
        }
        response.sendRedirect("daftarbarang.jsp");
    }
}
