import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import profile.bean.ProfileBean;

@WebServlet("/ProfileServlet")
public class ProfileServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        ProfileBean pb = new ProfileBean(); 
        pb.setName(request.getParameter("name"));
        pb.setStudentId(request.getParameter("studentId"));
        pb.setProgram(request.getParameter("program"));
        pb.setEmail(request.getParameter("email"));
        pb.setHobbies(request.getParameter("hobbies"));
        pb.setIntroduction(request.getParameter("introduction"));

        try {
            Class.forName("org.apache.derby.jdbc.ClientDriver");
            Connection conn = DriverManager.getConnection("jdbc:derby://localhost:1527/student_profiles", "app", "app");
            
            String sql = "INSERT INTO profile (studentId, name, program, email, hobbies, introduction) VALUES (?, ?, ?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, pb.getStudentId());
            ps.setString(2, pb.getName());
            ps.setString(3, pb.getProgram());
            ps.setString(4, pb.getEmail());
            ps.setString(5, pb.getHobbies());
            ps.setString(6, pb.getIntroduction());
            
            ps.executeUpdate();
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("userProfile", pb);
        request.setAttribute("profileName", pb.getName());
        request.getRequestDispatcher("profile.jsp").forward(request, response);
    }
}