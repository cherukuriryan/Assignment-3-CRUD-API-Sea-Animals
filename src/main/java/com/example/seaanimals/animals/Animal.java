package com.example.seaanimals.animals;

import jakarta.persistence.*;
import java.util.Date;
import org.springframework.format.annotation.DateTimeFormat;

@Entity
@Table(name = "animals")
public class Animal 
{

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long animalId;

    @Column(nullable = false)
    private String name;

    @Column(nullable = false)
    private String description;

    private String species;

    private double age;

    @Temporal(TemporalType.DATE)
    @DateTimeFormat(pattern = "yyyy-MM-dd")
    private Date activeDate;

    public Animal()
     {
    }

    public Animal(String name, String description, String species, double age, Date activeDate) 
    {
        this.name = name;
        this.description = description;
        this.species = species;
        this.age = age;
        this.activeDate = activeDate;
    }

    public Long getAnimalId() 
    { return animalId; }
    public void setAnimalId(Long animalId)
     { this.animalId = animalId; }

    public String getName()
     { return name; }
    public void setName(String name)
     { this.name = name; }

    public String getDescription() 
    { return description; }
    public void setDescription(String description)
     { this.description = description; }

    public String getSpecies()
     { return species; }
    public void setSpecies(String species)
     { this.species = species; }

    public double getAge()
     { return age; }
    public void setAge(double age)
     { this.age = age; }

    public Date getActiveDate() 
    { return activeDate; }
    public void setActiveDate(Date activeDate)
     { this.activeDate = activeDate; }
}
