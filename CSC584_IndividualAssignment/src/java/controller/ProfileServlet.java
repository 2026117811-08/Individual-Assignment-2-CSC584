package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.ProfileBean;
import util.DBConnection;

@WebServlet(urlPatterns = {"/ProfileServlet"})
public class ProfileServlet extends HttpServlet {

  
    private ProfileBean getProfileById(Connection conn, String studentID) throws Exception {
        String sql = "SELECT * FROM Profile WHERE studentID = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, studentID);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                ProfileBean p = new ProfileBean();
                p.setStudentID(rs.getString("studentID"));
                p.setName(rs.getString("name"));
                p.setProgramme(rs.getString("programme"));
                p.setEmail(rs.getString("email"));
                p.setHobbies(rs.getString("hobbies"));
                p.setIntro(rs.getString("intro"));
                return p;
            }
        }
        return null;
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        String studentId = request.getParameter("studentID");

        // Delete action
        if ("delete".equals(action)) {
            String deleteSql = "DELETE FROM Profile WHERE studentID = ?";
            try (Connection conn = DBConnection.getConnection();
                 PreparedStatement ps = conn.prepareStatement(deleteSql)) {
                ps.setString(1, studentId);
                ps.executeUpdate();
                response.sendRedirect("ProfileServlet?action=view");
                return;
            } catch (Exception e) {
                e.printStackTrace();
                response.getWriter().println("Delete Error: " + e.getMessage());
                return;
            }
        }

        
        String studentID =  request.getParameter("studentID");
        String name = request.getParameter("name");
        String programme = request.getParameter("programme");
        String email = request.getParameter("email");
        String hobbies = request.getParameter("hobbies");
        String intro = request.getParameter("intro");

        ProfileBean profile = new ProfileBean();
        profile.setStudentID(studentID);
        profile.setName(name);
        profile.setProgramme(programme);
        profile.setEmail(email);
        profile.setHobbies(hobbies);
        profile.setIntro(intro);

        //Update action
        if ("update".equals(action)) {
            String updateSql = "UPDATE Profile SET name=?, programme=?, email=?, hobbies=?, intro=? WHERE studentID=?";
            try (Connection conn = DBConnection.getConnection();
                 PreparedStatement ps = conn.prepareStatement(updateSql)) {
                ps.setString(1, profile.getName());
                ps.setString(2, profile.getProgramme());
                ps.setString(3, profile.getEmail());
                ps.setString(4, profile.getHobbies());
                ps.setString(5, profile.getIntro());
                ps.setString(6, profile.getStudentID());
                ps.executeUpdate();

                response.sendRedirect("ProfileServlet?action=view");
                return;
            } catch (Exception e) {
                e.printStackTrace();
                response.getWriter().println("Update Error: " + e.getMessage());
                return;
            }
        }

        // create action 
        String insertSql = "INSERT INTO Profile (studentID, name, programme, email, hobbies, intro) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(insertSql)) {
            ps.setString(1, profile.getStudentID());
            ps.setString(2, profile.getName());
            ps.setString(3, profile.getProgramme());
            ps.setString(4, profile.getEmail());
            ps.setString(5, profile.getHobbies());
            ps.setString(6, profile.getIntro());
            ps.executeUpdate();

            request.setAttribute("profile", profile);
            RequestDispatcher dispatcher = request.getRequestDispatcher("profile.jsp");
            dispatcher.forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Insert Error: " + e.getMessage());
        }
    }

    // =========================================================================
    // DO GET: Forward to viewProfiles.jsp, searchProfile.jsp, editProfile.jsp, or deleteProfile.jsp
    // =========================================================================
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        if (action == null) {
            action = "view";
        }

        try (Connection conn = DBConnection.getConnection()) {

            
            if ("edit".equals(action)) {
                String studentId = request.getParameter("studentID");
                ProfileBean p = getProfileById(conn, studentId);
                request.setAttribute("profile", p);
                request.getRequestDispatcher("editProfile.jsp").forward(request, response);
                return;
            }

            
            if ("confirmDelete".equals(action)) {
                String studentId = request.getParameter("studentID");
                ProfileBean p = getProfileById(conn, studentId);
                request.setAttribute("profile", p);
                request.getRequestDispatcher("deleteProfile.jsp").forward(request, response);
                return;
            }

            
            if ("search".equals(action)) {
                String keyword = request.getParameter("keyword");
                List<ProfileBean> searchResults = new ArrayList<>();

                if (keyword != null && !keyword.trim().isEmpty()) {
                    String searchSql = "SELECT * FROM Profile WHERE studentID LIKE ? OR name LIKE ?";
                    try (PreparedStatement ps = conn.prepareStatement(searchSql)) {
                        ps.setString(1, "%" + keyword.trim() + "%");
                        ps.setString(2, "%" + keyword.trim() + "%");
                        ResultSet rs = ps.executeQuery();
                        while (rs.next()) {
                            ProfileBean p = new ProfileBean();
                            p.setStudentID(rs.getString("studentID"));
                            p.setName(rs.getString("name"));
                            p.setProgramme(rs.getString("programme"));
                            p.setEmail(rs.getString("email"));
                            p.setHobbies(rs.getString("hobbies"));
                            p.setIntro(rs.getString("intro"));
                            searchResults.add(p);
                        }
                    }
                }
                request.setAttribute("searchResults", searchResults);
                request.getRequestDispatcher("searchProfile.jsp").forward(request, response);
                return;
            }

            
            List<ProfileBean> profileList = new ArrayList<>();
            String selectSql = "SELECT * FROM Profile";
            try (PreparedStatement ps = conn.prepareStatement(selectSql);
                 ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ProfileBean p = new ProfileBean();
                    p.setStudentID(rs.getString("studentID"));
                    p.setName(rs.getString("name"));
                    p.setProgramme(rs.getString("programme"));
                    p.setEmail(rs.getString("email"));
                    p.setHobbies(rs.getString("hobbies"));
                    p.setIntro(rs.getString("intro"));
                    profileList.add(p);
                }
            }
            request.setAttribute("profileList", profileList);
            request.getRequestDispatcher("viewProfiles.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Database Error: " + e.getMessage());
        }
    }
}