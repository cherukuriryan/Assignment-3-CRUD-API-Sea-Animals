package com.example.seaanimals.animals;

import org.springframework.web.bind.annotation.*;
import org.springframework.http.ResponseEntity;
import java.util.List;

@RestController
@RequestMapping("/api/animals")
@CrossOrigin(origins = "*")

public class AnimalController
 {

    private final AnimalService service;

    public AnimalController(AnimalService service)
     {
     this.service = service;
    }

    @GetMapping
    public List<Animal> getAll()
    
    {
        return service.getAll();
    }

    @GetMapping("/{animalId}")
    public ResponseEntity<Animal> getById(@PathVariable Long animalId)
    
    {
        Animal a = service.getById(animalId);
        if (a == null)
         {
            return ResponseEntity.notFound().build();
        }
        return ResponseEntity.ok(a);
    }

    @PostMapping
    public Animal create(@RequestBody Animal a) 
    
    {
        return service.create(a);
    }

    @PutMapping("/{animalId}")
    public ResponseEntity<Animal> update(@PathVariable Long animalId, @RequestBody Animal a)
     {
        Animal updated = service.update(animalId, a);
        if (updated == null)
          {
        return ResponseEntity.notFound().build();
        }
        return ResponseEntity.ok(updated);
    }

    @DeleteMapping("/{animalId}")
    public void delete(@PathVariable Long animalId) 
    
    {
        service.delete(animalId);
    }

    @GetMapping("/category/{species}")
    public List<Animal> bySpecies(@PathVariable String species)
    
    {
        return service.bySpecies(species);
    }

    @GetMapping("/search/{substring}")
    public List<Animal> search(@PathVariable String substring)
    
    {
         return service.searchByName(substring);
    }
}
