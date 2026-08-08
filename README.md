# Learn Ruby Tutorial Project Documentation

## Overview

This repository contains a small but interesting Ruby-based project that does two things:

1. It acts as a self-contained tutorial generator for a Ruby learning website.
2. It includes a small SQL practice file for database basics.

At its core, the main Ruby script transforms a series of chapter-generation methods into static HTML pages that can be opened in a browser. The project is educational, lightweight, and highly readable, making it a useful example of how Ruby can be used to generate content dynamically.

---

## Project Purpose

The main script, [program.rb](program.rb), is essentially a static site generator. It builds a collection of HTML pages that resemble a tutorial book about learning Ruby. Each chapter is written as a method inside a class, and the script outputs pages such as:

- main.html
- chap_00.html
- chap_01.html
- chap_02.html
- ...
- chap_11.html
- format.html

The generated pages include:

- chapter headings
- navigation links
- code examples
- syntax-highlighted Ruby code
- sample input/output blocks
- translated tutorial references

The SQL file, [practise.sql](practise.sql), is a simple practice file demonstrating essential SQL statements such as creating a database, creating a table, inserting data, and selecting data.

---

## Repository Structure

The workspace currently contains the following files:

- [program.rb](program.rb) — the main Ruby tutorial generator
- [practise.sql](practise.sql) — a small SQL practice script
- [README.md](README.md) — project documentation

The repository is intentionally simple and does not use Rails, gems, or external frameworks. Everything is contained in one Ruby file and one SQL file.

---

## Main File: program.rb

### Role of the File

[program.rb](program.rb) is the heart of the project. It defines a class called `LearnToProgramTutorial`, which is responsible for:

- building HTML pages
- formatting tutorial content
- rendering code blocks
- executing sample Ruby code
- generating navigation and chapter pages
- writing output files to disk

### Why This File Matters

This file is not just a script that prints text. It is a miniature document-generation engine. It takes content written in Ruby methods and converts it into HTML pages that can be viewed in a browser.

### Key Characteristics

- Self-contained: no external libraries beyond Ruby’s standard library
- Educational: designed to teach Ruby concepts through examples
- Extensible: new chapters can easily be added
- Static output: generates HTML files rather than running as a web app

---

## Core Components in program.rb

### 1. Required Libraries

The script begins by requiring standard Ruby libraries:

- `cgi` for HTML escaping
- `stringio` for capturing output and simulating input streams

These are important because the program needs to safely display code and support interactive examples.

### 2. Configuration Constants

Several constants define links and metadata used throughout the tutorial:

- `LINK_ADDR` — a link prefix for tutorial pages
- `FRLTP_ADDR` — the book’s official page
- `RUBY_DL_ADDR` — Ruby download page
- `TRANSLATIONS` — a list of translated versions of the book

These constants help build the tutorial navigation and references.

### 3. The Main Class: LearnToProgramTutorial

The class `LearnToProgramTutorial` contains the bulk of the logic. It manages the following responsibilities:

- page construction
- HTML generation
- escaping special characters
- syntax highlighting
- code execution for examples
- rendering headings, paragraphs, code blocks, and outputs

This class uses a simple custom DSL-like approach. For example, methods such as `h1`, `h2`, `p`, `ul`, `li`, `pre`, and `div` are called as if they were HTML tags. The implementation of these methods is handled dynamically by `method_missing`.

### 4. Syntax Highlighting

One of the most interesting features is the `syntaxColor` method. It takes a string of Ruby code and wraps important tokens in HTML spans with classes such as:

- `L2Pcomment`
- `L2Pstring`
- `L2Pnumber`
- `L2Pkeyword`
- `L2Pdefinition`

This gives the generated tutorial pages a polished, readable appearance.

### 5. Code Execution Engine

The `executeCode` method is a powerful part of the script. It:

- wraps sample code in a rescue block
- captures standard output
- simulates input when needed
- intercepts methods like `puts`, `gets`, and `read`
- returns the result so the tutorial can display example output

This allows the tutorial to demonstrate Ruby behavior interactively inside the generated HTML.

### 6. Helper Methods for Structured Content

The script defines helper methods like:

- `para` for paragraphs
- `prog` and `progN` for showing runnable code examples
- `input`, `code`, and `output` for formatting inline content
- `makeLink` for internal chapter links

These helper methods make the tutorial content more expressive and easier to write.

---

## How the Script Works

### Step 1: Define the Tutorial Content

The script contains chapter generation methods such as:

- `generateSetup`
- `generateNumbers`
- `generateLetters`
- `generateVariables`
- `generateConversion`
- `generateMethods`
- `generateFlowControl`
- `generateArrays`
- `generateDefMethod`
- `generateClasses`
- `generateBlocksProcs`
- `generateBeyond`
- `generateMain`
- `generateFormattingPage`

Each of these methods writes tutorial content using helper methods and strings.

### Step 2: Build a Page

The `generate` method assembles a full page structure including:

- HTML skeleton
- head section
- navigation
- main content area
- footer

### Step 3: Write Files to Disk

At the bottom of the file, the script loops through the `CHAPTERS` array and writes each generated page to a file.

This is why running the script creates numerous `.html` files in the project directory.

### Step 4: Output HTML Files

When you run the script, it writes output like:

- main.html
- chap_00.html
- chap_01.html
- chap_02.html
- ...

These are static files you can open directly in a browser.

---

## Chapter Structure

The tutorial is organized into chapters through the `CHAPTERS` array. Each chapter entry includes:

1. a short chapter identifier
2. a human-readable title
3. a method name used to generate the content

The chapter list includes:

| Chapter | Title | Purpose |
| --- | --- | --- |
| main | Main Page | Landing page and overview |
| 00 | Getting Started | Installation and introductory concepts |
| 01 | Numbers | Numeric operations |
| 02 | Letters | Strings and text |
| 03 | Variables and Assignment | Variables and values |
| 04 | Mixing It Up | Type conversion and mixing data |
| 05 | More About Methods | Methods and function-like behavior |
| 06 | Flow Control | Conditionals and loops |
| 07 | Arrays and Iterators | Arrays and iteration |
| 08 | Writing Your Own Methods | Defining custom methods |
| 09 | Classes | Object-oriented basics |
| 10 | Blocks and Procs | Blocks and proc objects |
| 11 | Beyond This Tutorial | Summary and next steps |
| format | Formatting Page | Debugging and formatting test page |

This structure makes the tutorial easy to extend and maintain.

---

## Important Methods and Their Roles

Below is a practical guide to the most important methods in the script.

### `initialize`

Creates the initial state for a new page object by setting:

- `@depth` for nested HTML structure
- `@page` for collecting output lines

### `puts(string, escapeThis=false)`

Adds content to the page buffer. If `escapeThis` is true, the content is HTML-escaped before being added.

### `escapeHTML`

Protects HTML-sensitive characters such as `<`, `>`, `&`, and `"` so that code examples and text render safely.

### `syntaxColor`

Applies syntax highlighting to Ruby source snippets and turns them into HTML with special spans.

### `input`, `code`, `output`

These methods format inline example content so that the tutorial can distinguish between:

- user input
- code snippets
- program output

### `executeCode`

Runs sample Ruby code in a controlled environment and captures the output. This is one of the most elegant pieces of the project because it allows educational examples to behave like miniature terminal sessions.

### `prog` and `progN`

These methods render runnable code examples. They support:

- fake output
- remarks
- trial runs with sample input

These helpers make it easy to show code and its corresponding output inside the tutorial pages.

### `method_missing`

This method provides the tag-like syntax used in the chapter generators. Instead of writing raw HTML everywhere, the tutorial content can simply call methods like `h1 { ... }` and `p { ... }`.

### `generate`

Assembles the final HTML page based on the selected chapter and the content generation method.

### `menuBookLink`, `menuTOC`, `menuTranslations`

These methods generate the tutorial navigation menu, table of contents, and translation links.

---

## How to Run the Project

### Requirements

You need Ruby installed on your machine.

You can verify that Ruby is available by running:

```bash
ruby -v
```

### Run the Script

From the project folder, run:

```bash
ruby program.rb
```

### Expected Result

The script will generate HTML files in the same directory. You can open them in any modern browser.

### Verification

The script was tested successfully with:

```bash
ruby -c program.rb
ruby program.rb
```

The output confirmed that the script parsed correctly and wrote the tutorial pages to disk.

---

## Output Files

Running the script creates a set of generated .html files. These represent the tutorial pages. The main generated files include:

- main.html
- chap_00.html
- chap_01.html
- chap_02.html
- chap_03.html
- chap_04.html
- chap_05.html
- chap_06.html
- chap_07.html
- chap_08.html
- chap_09.html
- chap_10.html
- chap_11.html
- format.html

These files are the final deliverables of the generator.

---

## The SQL File: practise.sql

### Purpose

[practise.sql](practise.sql) is a short SQL practice file that demonstrates the standard flow of creating and using a database table.

### What It Contains

The file includes:

1. `CREATE Database test_db;`
2. `USE test_db;`
3. `CREATE Table greetings (id INT PRIMARY KEY, message VARCHAR 255)`
4. `INSERT into greetings ...`
5. `SELECT message form greetings;`

### Notes About the SQL File

The SQL file appears to be a learning example and not a production-ready script. It contains a few issues that may need correction if you want to run it in a real SQL environment. For example:

- `VARCHAR 255` should usually be written as `VARCHAR(255)`
- `SELECT message form greetings;` should use `FROM` rather than `form`
- the `CREATE TABLE` statement likely needs a semicolon at the end

These are likely intentional mistakes for practice, but they should be corrected before running the file in a real database engine.

---

## Design Philosophy

This project is a good example of several important programming ideas:

- metaprogramming with dynamic method dispatch
- builder-style API design
- string-based output generation
- custom markup abstractions
- chapter-driven content architecture
- educational code examples

The code is not optimized for production web development, but it is clear, expressive, and valuable as a teaching example.

---

## Extending the Project

### Add a New Chapter

To add a new chapter:

1. Create a new generation method such as `generateMyNewChapter`
2. Add a new entry to the `CHAPTERS` array
3. Run the script again
4. Review the generated HTML file

### Customize the Look

The visual style is mostly defined through HTML classes and the generated markup. You can change the styling by editing the output structure or by wrapping the generated content in your own CSS later.

### Improve the Runner

You could expand the script to:

- support command-line arguments
- add a `--chapter` option
- generate pages to a `build/` folder
- support Markdown input instead of hardcoded Ruby methods
- add a more polished theme and CSS sheet

---

## Strengths of the Codebase

This project has several strengths:

- It demonstrates how Ruby can be used for content generation
- It is easy to read and study
- It showcases the flexibility of Ruby syntax and DSL design
- It provides a complete static tutorial experience without needing a framework

---

## Limitations and Caveats

As with any educational project, there are a few caveats:

- The script is a single-file generator and can become large over time
- It uses custom dynamic methods rather than a formal templating framework
- Some parts are legacy-style and may look unusual to modern Ruby developers
- The SQL file is a practice example and may require cleanup for real execution

---

## Suggested Next Steps

If you want to continue improving this project, here are some excellent next steps:

1. Add a proper CSS file for the generated pages
2. Create a more polished landing page
3. Fix the SQL practice file and turn it into a working example
4. Split the large Ruby script into smaller, more maintainable modules
5. Add a command-line interface for generating specific chapters

---

## Summary

This repository is a compact Ruby tutorial generator that produces static HTML pages for a beginner-friendly Ruby learning experience. It also includes a small SQL practice file for database fundamentals.

In short:

- [program.rb](program.rb) generates the tutorial website
- [practise.sql](practise.sql) provides basic SQL practice examples
- [README.md](README.md) documents the structure and workflow

The project is simple, educational, and a great example of Ruby’s expressive syntax and flexibility.
