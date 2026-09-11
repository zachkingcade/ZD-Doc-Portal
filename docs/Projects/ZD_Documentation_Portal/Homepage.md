# ZD Documentation Portal Homepage

**[Repository Link](https://github.com/zachkingcade/ZD-Doc-Portal)**

## Commands

* `mkdocs serve` - Start the live-reloading docs server.
* `mkdocs build` - Build the documentation site.
* `mkdocs -h` - Print help message and exit.

## File Naming
Markdown files within this project will be titled using Pascal_Snake_Case. <br>
Asset files will be titled using plain PascalCase.

## Project Layout

    mkdocs.yml          
    docs/
        index.md        
        Sections        
            SubPages    

## Navigation Config
In mkdocs.yml there is a navigation object, it's structure should closely mirror that of the project itself. When a new section of the structure is added a new section in the nav should be and vice-versa. An exmaple at the time of creation of this documentation is listed below: <br>

```Text
nav:
   - Home: index.md

   - Projects:
      - ZD Documentation Portal: Projects/Documentation_Portal/Homepage.md

   - Standards:
      - Springboot: Standards/Springboot-Standards.md
```