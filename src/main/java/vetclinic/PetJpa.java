package vetclinic;

import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;
import jakarta.persistence.PersistenceConfiguration;

public class PetJpa {

    public static void listAllPets() {
        PersistenceConfiguration config = new PersistenceConfiguration("vetclinic")
                .managedClass(Pet.class)
                .property("hibernate.show_sql", "true")
                .property("hibernate.format_sql", "true")
                .property("jakarta.persistence.jdbc.url", System.getenv("MYSQL_URL"))
                .property("jakarta.persistence.jdbc.user", System.getenv("MYSQL_USER"))
                .property("jakarta.persistence.jdbc.password", System.getenv("MYSQL_PASS"));

        try (EntityManagerFactory emf = Persistence.createEntityManagerFactory(config)) {
            System.out.println("Hibernate startad");
        }
    }
}
