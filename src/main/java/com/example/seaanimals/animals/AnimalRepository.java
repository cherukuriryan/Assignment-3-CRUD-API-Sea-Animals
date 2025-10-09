package com.example.seaanimals.animals;

import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface AnimalRepository extends JpaRepository<Animal, Long>
 {
List<Animal> findBySpeciesIgnoreCase(String species);     

 List<Animal> findByNameContainingIgnoreCase(String substring); 
}
