# Contributing to Student Information Web Application

First off, thank you for considering contributing to the Student Information Web Application! It's people like you that make this project better for everyone.

## Table of Contents
- [Code of Conduct](#code-of-conduct)
- [How Can I Contribute?](#how-can-i-contribute)
- [Development Setup](#development-setup)
- [Pull Request Process](#pull-request-process)
- [Coding Guidelines](#coding-guidelines)
- [Reporting Bugs](#reporting-bugs)
- [Suggesting Enhancements](#suggesting-enhancements)

## Code of Conduct

This project and everyone participating in it is governed by our Code of Conduct. By participating, you are expected to uphold this code.

### Our Standards

**Examples of behavior that contributes to creating a positive environment include:**
- Using welcoming and inclusive language
- Being respectful of differing viewpoints and experiences
- Gracefully accepting constructive criticism
- Focusing on what is best for the community
- Showing empathy towards other community members

**Examples of unacceptable behavior include:**
- The use of sexualized language or imagery and unwelcome sexual attention or advances
- Trolling, insulting/derogatory comments, and personal or political attacks
- Public or private harassment
- Publishing others' private information without explicit permission

## How Can I Contribute?

### Reporting Bugs

Before creating bug reports, please check the issue list as you might find out that you don't need to create one. When you are creating a bug report, please include as many details as possible:

- **Use a clear and descriptive title**
- **Describe the exact steps which reproduce the problem**
- **Provide specific examples to demonstrate the steps**
- **Describe the behavior you observed after following the steps**
- **Explain which behavior you expected to see instead and why**
- **Include screenshots if possible**

### Suggesting Enhancements

Enhancement suggestions are tracked as GitHub issues. When creating an enhancement suggestion, please include:

- **Use a clear and descriptive title**
- **Provide a step-by-step description of the suggested enhancement**
- **Provide specific examples to demonstrate the steps**
- **Describe the current behavior and explain which behavior you expected to see instead**
- **Explain why this enhancement would be useful**

### Your First Code Contribution

Unsure where to begin contributing? You can start by looking through these `beginner` and `help-wanted` issues:

- **Beginner issues** - issues which should only require a few lines of code
- **Help wanted issues** - issues which should be a bit more involved than beginner issues

## Development Setup

### Prerequisites
- [.NET 8 SDK](https://dotnet.microsoft.com/download/dotnet/8.0)
- [Visual Studio 2022](https://visualstudio.microsoft.com/) or [Visual Studio Code](https://code.visualstudio.com/)
- [SQL Server LocalDB](https://docs.microsoft.com/en-us/sql/database-engine/configure-windows/sql-server-express-localdb)
- [Git](https://git-scm.com/)

### Setting Up Your Development Environment

1. **Fork the repository** on GitHub
2. **Clone your fork** locally:
   ```bash
   git clone https://github.com/your-username/student-information-webapp.git
   cd student-information-webapp
   ```

3. **Add the original repository as upstream**:
   ```bash
   git remote add upstream https://github.com/original-owner/student-information-webapp.git
   ```

4. **Install dependencies**:
   ```bash
   dotnet restore
   ```

5. **Set up the database**:
   - Execute the SQL script in `Database/InitializeDB.sql`
   - Or follow the database setup instructions in the main README

6. **Build and run the application**:
   ```bash
   dotnet build
   dotnet run
   ```

7. **Verify everything works** by visiting `https://localhost:5001`

## Pull Request Process

1. **Create a new branch** from `main` for your feature or bugfix:
   ```bash
   git checkout -b feature/your-feature-name
   # or
   git checkout -b bugfix/your-bugfix-name
   ```

2. **Make your changes** following the coding guidelines below

3. **Test your changes thoroughly**:
   - Ensure all existing functionality still works
   - Test your new feature/fix extensively
   - Run the application and verify it works as expected

4. **Commit your changes** with clear, descriptive commit messages:
   ```bash
   git add .
   git commit -m "Add feature: clear description of what you added"
   ```

5. **Push to your fork**:
   ```bash
   git push origin feature/your-feature-name
   ```

6. **Create a Pull Request** on GitHub:
   - Use a clear and descriptive title
   - Provide a detailed description of your changes
   - Reference any related issues
   - Add screenshots if applicable

7. **Respond to feedback** promptly and make requested changes if necessary

## Coding Guidelines

### C# Coding Standards

#### Naming Conventions
- **Classes**: Use PascalCase (e.g., `StudentController`, `StudentModel`)
- **Methods**: Use PascalCase (e.g., `GetStudentById`, `CreateStudent`)
- **Variables**: Use camelCase (e.g., `studentName`, `departmentId`)
- **Constants**: Use UPPER_CASE (e.g., `MAX_AGE`, `MIN_AGE`)
- **Properties**: Use PascalCase (e.g., `Name`, `Age`, `Department`)

#### Code Style
```csharp
// Good
public class Student
{
    public int Id { get; set; }
    public string Name { get; set; }
    
    public bool IsValid()
    {
        return !string.IsNullOrEmpty(Name) && Age > 0;
    }
}

// Use meaningful variable names
var activeStudents = students.Where(s => s.IsActive).ToList();

// Add comments for complex logic
// Calculate the average age excluding students under 18
var averageAge = students.Where(s => s.Age >= 18).Average(s => s.Age);
```

#### File Organization
- One class per file
- Organize using statements alphabetically
- Use proper namespace structure
- Keep methods concise and focused on a single responsibility

### HTML/Razor Guidelines
```html
<!-- Use semantic HTML -->
<main class="container">
    <section class="student-form">
        <h1>Add New Student</h1>
        <form asp-action="Create" method="post">
            <div class="form-group">
                <label asp-for="Name">Student Name</label>
                <input asp-for="Name" class="form-control" />
                <span asp-validation-for="Name" class="text-danger"></span>
            </div>
        </form>
    </section>
</main>
```

### CSS Guidelines
```css
/* Use consistent naming conventions */
.student-form { }
.student-form__input { }
.student-form__button { }

/* Use meaningful class names */
.btn-primary { }
.form-validation-error { }
.student-card { }
```

### JavaScript Guidelines
```javascript
// Use modern JavaScript (ES6+)
const students = [];

// Use meaningful function names
function validateStudentForm(formData) {
    return formData.name && formData.age && formData.department;
}

// Add comments for complex logic
$(document).ready(function() {
    // Initialize form validation when document is ready
    initializeFormValidation();
});
```

## Documentation

- **Update README.md** if you change functionality
- **Comment complex code** to explain the "why", not just the "what"
- **Update inline documentation** for public methods
- **Add XML documentation** for public APIs:

```csharp
/// <summary>
/// Creates a new student record in the database
/// </summary>
/// <param name="student">The student object to create</param>
/// <returns>The created student with assigned ID</returns>
public async Task<Student> CreateStudentAsync(Student student)
{
    // Implementation
}
```

## Testing

While we don't currently have automated tests, please:
- **Test all CRUD operations** manually
- **Test form validation** (both client and server-side)
- **Test with different data scenarios** (edge cases, invalid data, etc.)
- **Test responsive design** on different screen sizes
- **Test with different browsers** if possible

## Commit Message Guidelines

Write clear, concise commit messages:

```
feat: add student search functionality
fix: resolve validation error display issue
docs: update installation instructions
style: improve responsive design for mobile devices
refactor: simplify student controller logic
```

**Commit message format:**
- `feat`: New feature
- `fix`: Bug fix
- `docs`: Documentation changes
- `style`: Code style changes (formatting, etc.)
- `refactor`: Code refactoring
- `test`: Adding or updating tests
- `chore`: Maintenance tasks

## Questions?

If you have questions about contributing, feel free to:
- Create an issue with the `question` label
- Reach out to the maintainers
- Start a discussion in GitHub Discussions

Thank you for contributing to the Student Information Web Application! ???