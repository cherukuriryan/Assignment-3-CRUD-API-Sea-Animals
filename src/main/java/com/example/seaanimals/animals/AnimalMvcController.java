package com.example.seaanimals.animals;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/animals")  
public class AnimalMvcController 
{

    private final AnimalService service;

    public AnimalMvcController(AnimalService service)
    {
        this.service = service;
    }

    
    @GetMapping
    public String list(Model model)
     {
        model.addAttribute("animalList", service.getAll());
        return "animal-list";  
    }

   
    @GetMapping("/{animalId}")
    public String details(@PathVariable Long animalId, Model model)
     {
        Animal a = service.getById(animalId);
        model.addAttribute("animal", a);
        return "animal-details"; 
    }

    
    @GetMapping("/new")
    public String showCreateForm(Model model)
     {
        model.addAttribute("animal", new Animal());
        return "animal-create";  
    }

    
    @PostMapping("/new")
    public String create(@ModelAttribute Animal animal)
     {
        Animal saved = service.create(animal);
        return "redirect:/animals/" + saved.getAnimalId();
    }

   
    @GetMapping("/update/{animalId}")
    public String showUpdateForm(@PathVariable Long animalId, Model model) 
    {
        model.addAttribute("animal", service.getById(animalId));
        return "animal-update";  
    }

    
    @PostMapping("/update")
    public String update(@ModelAttribute Animal animal) 
    {
        Long id = animal.getAnimalId();
        service.update(id, animal);
        return "redirect:/animals/" + id;
    }

    
    @GetMapping("/delete/{animalId}")
    public String delete(@PathVariable Long animalId)
     {
        service.delete(animalId);
        return "redirect:/animals";
    }
}
