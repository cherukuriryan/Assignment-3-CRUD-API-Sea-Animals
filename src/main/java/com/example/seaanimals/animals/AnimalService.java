package com.example.seaanimals.animals;

import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class AnimalService
 {

    private final AnimalRepository repo;

    public AnimalService(AnimalRepository repo)
     {
        this.repo = repo;
    }

    public List<Animal> getAll()

     {
        return repo.findAll();
    }

    public Animal getById(Long animalId)
    
     {
    return repo.findById(animalId).orElse(null);
    }

    public Animal create(Animal a)
    
     {
        a.setAnimalId(null);
        return repo.save(a);
    }

      public Animal update(Long animalId, Animal data)
     {
    return repo.findById(animalId).map(existing ->
         {
            existing.setName(data.getName());

            existing.setDescription(data.getDescription());

            existing.setSpecies(data.getSpecies());

            existing.setAge(data.getAge());

            existing.setActiveDate(data.getActiveDate());

            return repo.save(existing);
        }).orElse(null);
    }

    public void delete(Long animalId) 
    
    {
        repo.deleteById(animalId);
    }

    public List<Animal> bySpecies(String species)
    
     {
    return repo.findBySpeciesIgnoreCase(species);
    }

    public List<Animal> searchByName(String substring)
    
     {
        return repo.findByNameContainingIgnoreCase(substring);
    }
}
