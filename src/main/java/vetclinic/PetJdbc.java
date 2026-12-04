package vetclinic;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class PetJdbc {

    private static Connection getConnection() throws SQLException {
        String url = "jdbc:mysql://localhost:3306/vetclinic";
        String username = System.getenv("MYSQL_USER");
        String password = System.getenv("MYSQL_PASS");
        return DriverManager.getConnection(url, username, password);
    }

    public static void listAllPets() {
        String sql = "SELECT pet_id, name, species, owner_id FROM pet";

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            System.out.printf("%-4s%-8s%-7s%s%n", "ID", "Namn", "Art", "Ägare");

            while (rs.next()) {
                System.out.printf("%-4d%-8s%-7s%d%n",
                        rs.getInt("pet_id"),
                        rs.getString("name"),
                        rs.getString("species"),
                        rs.getInt("owner_id"));
            }
        } catch (SQLException e) {
            System.out.println("Databasfel: " + e.getMessage());
        }
    }

    public static void findPetsByName(String name) {
        String sql = "SELECT pet_id, name, species, owner_id FROM pet WHERE name = ?";

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, name);

            try (ResultSet rs = ps.executeQuery()) {
                System.out.printf("%-4s%-8s%-7s%s%n", "ID", "Namn", "Art", "Ägare");

                while (rs.next()) {
                    System.out.printf("%-4d%-8s%-7s%d%n",
                            rs.getInt("pet_id"),
                            rs.getString("name"),
                            rs.getString("species"),
                            rs.getInt("owner_id"));
                }
            }
        } catch (SQLException e) {
            System.out.println("Databasfel: " + e.getMessage());
        }
    }
}
