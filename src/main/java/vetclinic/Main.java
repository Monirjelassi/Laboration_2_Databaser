package vetclinic;

public class Main {

    static void main() {
        PetJdbc.listAllPets();
        PetJpa.listAllPets();

        System.out.println();
        PetJdbc.findPetsByName("Rex");

        System.out.println();
        PetJdbc.findPetsByName("Rex' OR '1'='1");
    }
}
