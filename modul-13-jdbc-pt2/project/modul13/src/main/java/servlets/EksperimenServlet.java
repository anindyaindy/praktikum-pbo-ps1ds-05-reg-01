package servlets;

import classes.JDBC;
import java.io.IOException;
import java.util.Objects;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "EksperimenServlet", urlPatterns = {"/EksperimenServlet"})
public class EksperimenServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String menu = request.getParameter("m");
        boolean ubah = "upd".equals(menu);
        if (menu != null && !ubah) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Aksi eksperimen tidak dikenal.");
            return;
        }

        int id = 0;
        if (ubah) {
            try {
                id = Integer.parseInt(request.getParameter("id"));
            } catch (NumberFormatException e) {
                // ID yang kosong atau bukan angka tetap bernilai nol.
            }
            if (id < 1) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "ID eksperimen tidak valid.");
                return;
            }
        }

        String nama = Objects.toString(request.getParameter("nama_model"), "").strip();
        String algoritma = Objects.toString(request.getParameter("algoritma"), "").strip();
        double akurasi = bacaAkurasi(request.getParameter("akurasi"));

        String pesan = null;
        if (nama.isEmpty() || nama.length() > 50 || algoritma.isEmpty() || algoritma.length() > 30) {
            pesan = "Isi Nama Model dan Algoritma sesuai batas karakter.";
        } else if (!Double.isFinite(akurasi) || akurasi < 0 || akurasi > 100) {
            pesan = "Akurasi harus berupa angka antara 0 sampai 100.";
        }

        if (pesan != null) {
            request.setAttribute("pesan", pesan);
            String form = ubah ? "editeksperimen.jsp" : "tambaheksperimen.jsp";
            request.getRequestDispatcher(form).forward(request, response);
            return;
        }

        try (JDBC db = new JDBC()) {
            int hasil;
            if (ubah) {
                hasil = db.runQuery(
                        "UPDATE eksperimen SET nama_model = ?, algoritma = ?, akurasi = ? WHERE id = ?",
                        nama, algoritma, akurasi, id);
            } else {
                hasil = db.runQuery(
                        "INSERT INTO eksperimen (nama_model, algoritma, akurasi) VALUES (?, ?, ?)",
                        nama, algoritma, akurasi);
            }
            if (hasil < 0) {
                response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                        "Data eksperimen gagal disimpan.");
                return;
            }
            if (hasil == 0) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Eksperimen tidak ditemukan.");
                return;
            }
        }
        response.sendRedirect("daftareksperimen.jsp");
    }

    private double bacaAkurasi(String input) {
        try {
            return Double.parseDouble(Objects.toString(input, ""));
        } catch (NumberFormatException e) {
            return Double.NaN;
        }
    }
}
