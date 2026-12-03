package vetclinic;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;
import jakarta.persistence.PersistenceConfiguration;

import java.util.List;

public class PetJpa {

    public static void listAllPets() {
        PersistenceConfiguration config = new PersistenceConfiguration("vetclinic")
                .managedClass(Pet.class)
                .property("hibernate.show_sql", "true")
                .property("hibernate.format_sql", "true")
                .property("jakarta.persistence.jdbc.url", System.getenv("MYSQL_URL"))
                .property("jakarta.persistence.jdbc.user", System.getenv("MYSQL_USER"))
                .property("jakarta.persistence.jdbc.password", System.getenv("MYSQL_PASS"));

        try (EntityManagerFactory emf = Persistence.createEntityManagerFactory(config);
             EntityManager em = emf.createEntityManager()) {

            List<Pet> pets = em.createQuery("FROM Pet", Pet.class).getResultList();

            System.out.printf("%-4s%-8s%-7s%s%n", "ID", "Namn", "Art", "Ägare");

            for (Pet pet : pets) {
                System.out.printf("%-4d%-8s%-7s%d%n",
                        pet.getId(),
                        pet.getName(),
                        pet.getSpecies(),
                        pet.getOwnerId());
            }
        }
    }
}
