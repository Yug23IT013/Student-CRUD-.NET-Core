# 🎓 Student Information Web Application

A modern, full-featured ASP.NET Core 8 MVC web application for comprehensive student information management with CRUD operations.

![.NET](https://img.shields.io/badge/.NET-8.0-512BD4)
![ASP.NET Core](https://img.shields.io/badge/ASP.NET%20Core-8.0-purple)
![Bootstrap](https://img.shields.io/badge/Bootstrap-5.1.0-563D7C)
![SQL Server](https://img.shields.io/badge/SQL%20Server-LocalDB-CC2927)
![License](https://img.shields.io/badge/License-MIT-green)

## 📋 Table of Contents
- [Features](#-features)
- [Technologies Used](#-technologies-used)
- [Prerequisites](#-prerequisites)
- [Installation & Setup](#-installation--setup)
- [Database Setup](#-database-setup)
- [Usage](#-usage)
- [Project Structure](#-project-structure)
- [Screenshots](#-screenshots)
- [Contributing](#-contributing)
- [License](#-license)
- [Contact](#-contact)

## ✨ Features

### Core Functionality
- ✅ **Complete CRUD Operations** - Create, Read, Update, Delete students
- ✅ **Student Management** - Comprehensive student information handling
- ✅ **Form Validation** - Both client-side and server-side validation
- ✅ **Responsive Design** - Mobile-friendly Bootstrap UI
- ✅ **Search & Filter** - Easy student data retrieval
- ✅ **Error Handling** - Robust error management and user feedback

### Technical Features
- 🛡️ **Data Validation** - Input validation with custom error messages
- 🎨 **Modern UI/UX** - Clean, intuitive interface design
- 📱 **Mobile Responsive** - Optimized for all device sizes
- 🔒 **Secure** - Built with ASP.NET Core security best practices
- ⚡ **Performance** - Optimized database queries and efficient data handling

## 🛠 Technologies Used

### Backend
- **ASP.NET Core 8.0** - Web framework
- **C# 12** - Programming language
- **ADO.NET** - Database connectivity
- **SQL Server LocalDB** - Database
- **MVC Pattern** - Architecture pattern

### Frontend
- **HTML5** - Markup language
- **CSS3** - Styling
- **Bootstrap 5.1** - CSS framework
- **jQuery** - JavaScript library
- **jQuery Validation** - Form validation

### Development Tools
- **Visual Studio 2022** - IDE
- **SQL Server Management Studio** - Database management
- **Git** - Version control

## 📋 Prerequisites

Before running this application, ensure you have the following installed:

- [.NET 8 SDK](https://dotnet.microsoft.com/download/dotnet/8.0)
- [Visual Studio 2022](https://visualstudio.microsoft.com/) (Community, Professional, or Enterprise)
- [SQL Server LocalDB](https://docs.microsoft.com/en-us/sql/database-engine/configure-windows/sql-server-express-localdb) (included with Visual Studio)
- [Git](https://git-scm.com/) (for cloning the repository)

## 🚀 Installation & Setup

### 1. Clone the Repository
```bash
git clone https://github.com/Yug23IT013/student-information-webapp.git
cd student-information-webapp
```

### 2. Restore Dependencies
```bash
dotnet restore
```

### 3. Database Setup
Execute the SQL script located in `Database/InitializeDB.sql`:

**Using SQL Server Management Studio:**
1. Connect to `(localdb)\mssqllocaldb`
2. Open and execute `Database/InitializeDB.sql`

**Using Visual Studio:**
1. Open Server Explorer
2. Connect to `(localdb)\mssqllocaldb`
3. Execute the initialization script

### 4. Update Connection String (if needed)
Verify the connection string in `appsettings.json`:
```json
{
  "ConnectionStrings": {
    "DefaultConnection": "Server=(localdb)\\mssqllocaldb;Database=StudentDBCORE;Trusted_Connection=True;MultipleActiveResultSets=true"
  }
}
```

### 5. Build and Run
```bash
dotnet build
dotnet run
```

The application will be available at `https://localhost:5001` or `http://localhost:5000`.

## 🗄 Database Schema

The application uses a single table `StudentCore` with the following structure:

| Column | Type | Constraints |
|--------|------|-------------|
| Id | int | Primary Key, Identity |
| Name | nvarchar(100) | Required, Max 100 chars |
| Age | int | Required, Range 5-100 |
| Department | nvarchar(50) | Required, Max 50 chars |
| CreatedDate | datetime2 | Default: Current timestamp |
| ModifiedDate | datetime2 | Default: Current timestamp |

## 🎯 Usage

### Student Management Operations

#### Adding a New Student
1. Navigate to **Students** → **Create New**
2. Fill in the required information:
   - **Name**: Student's full name (required, max 100 characters)
   - **Age**: Student's age (required, between 5-100)
   - **Department**: Student's department (required, max 50 characters)
3. Click **Save** to add the student

#### Viewing Students
- **All Students**: Navigate to **Students** to view the complete list
- **Student Details**: Click **Details** next to any student for detailed view

#### Editing Student Information
1. Click **Edit** next to the student you want to modify
2. Update the necessary fields
3. Click **Save** to confirm changes

#### Deleting a Student
1. Click **Delete** next to the student you want to remove
2. Confirm the deletion on the confirmation page

### Validation Rules
- **Name**: Required field, maximum 100 characters
- **Age**: Required field, must be between 5 and 100
- **Department**: Required field, maximum 50 characters

## 📁 Project Structure

```
StudentInfoWebApp/
├── 📁 Controllers/
│   ├── HomeController.cs          # Home page controller
│   └── StudentsController.cs      # Main student operations controller
├── 📁 Models/
│   ├── Student.cs                 # Student entity model
│   └── ErrorViewModel.cs          # Error handling model
├── 📁 Views/
│   ├── 📁 Home/
│   │   ├── Index.cshtml          # Home page view
│   │   └── Privacy.cshtml        # Privacy policy page
│   ├── 📁 Students/
│   │   ├── Index.cshtml          # Student list view
│   │   ├── Create.cshtml         # Add student form
│   │   ├── Edit.cshtml           # Edit student form
│   │   ├── Details.cshtml        # Student details view
│   │   └── Delete.cshtml         # Delete confirmation view
│   ├── 📁 Shared/
│   │   ├── _Layout.cshtml        # Master layout template
│   │   ├── _ValidationScriptsPartial.cshtml
│   │   └── Error.cshtml          # Error page template
│   ├── _ViewImports.cshtml       # Global view imports
│   └── _ViewStart.cshtml         # View initialization
├── 📁 wwwroot/
│   ├── 📁 css/                   # Custom stylesheets
│   ├── 📁 js/                    # Custom JavaScript files
│   └── 📁 lib/                   # Third-party libraries (Bootstrap, jQuery)
├── 📁 Database/
│   └── InitializeDB.sql          # Database initialization script
├── 📁 Properties/
│   └── launchSettings.json       # Application launch settings
├── .gitignore                    # Git ignore file
├── appsettings.json              # Application configuration
├── appsettings.Development.json  # Development configuration
├── CONTRIBUTING.md               # Contribution guidelines
├── LICENSE                       # MIT License
├── Program.cs                    # Application entry point
├── README.md                     # Project documentation
└── StudentInfoWebApp.csproj      # Project file
```

## 📸 Screenshots

### Home Page
*Landing page with navigation to student management features*

### Student List View
*Complete list of all students with action buttons for each record*

### Create/Edit Student Form
*User-friendly form with validation for adding or editing student information*

### Student Details View
*Detailed view of individual student information*

## 🔧 Configuration

### Application Settings
The application can be configured through `appsettings.json`:

```json
{
  "Logging": {
    "LogLevel": {
      "Default": "Information",
      "Microsoft.AspNetCore": "Warning"
    }
  },
  "AllowedHosts": "*",
  "ConnectionStrings": {
    "DefaultConnection": "Server=(localdb)\\mssqllocaldb;Database=StudentDBCORE;Trusted_Connection=True;MultipleActiveResultSets=true"
  }
}
```

## 🚀 Deployment

### IIS Deployment
1. Publish the application:
   ```bash
   dotnet publish -c Release -o ./publish
   ```
2. Copy published files to IIS web directory
3. Configure IIS application pool for .NET 8
4. Update connection string for production database

### Docker Deployment
Create a `Dockerfile` in the project root:

```dockerfile
FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS base
WORKDIR /app
EXPOSE 80
EXPOSE 443

FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src
COPY ["StudentInfoWebApp.csproj", "."]
RUN dotnet restore "StudentInfoWebApp.csproj"
COPY . .
WORKDIR "/src"
RUN dotnet build "StudentInfoWebApp.csproj" -c Release -o /app/build

FROM build AS publish
RUN dotnet publish "StudentInfoWebApp.csproj" -c Release -o /app/publish

FROM base AS final
WORKDIR /app
COPY --from=publish /app/publish .
ENTRYPOINT ["dotnet", "StudentInfoWebApp.dll"]
```

Then build and run:
```bash
docker build -t student-webapp .
docker run -d -p 8080:80 --name student-app student-webapp
```

## 🤝 Contributing

We welcome contributions! Please see [CONTRIBUTING.md](CONTRIBUTING.md) for details on how to contribute to this project.

### Quick Start for Contributors
1. Fork the repository
2. Create a feature branch: `git checkout -b feature/amazing-feature`
3. Commit your changes: `git commit -m 'Add some amazing feature'`
4. Push to the branch: `git push origin feature/amazing-feature`
5. Open a Pull Request

## 🐛 Troubleshooting

### Common Issues

#### Database Connection Error
**Problem**: Cannot connect to LocalDB
**Solution**: 
- Ensure SQL Server LocalDB is installed
- Verify connection string in `appsettings.json`
- Check if LocalDB service is running

#### 404 Errors
**Problem**: Views not found
**Solution**:
- Verify Views folder structure matches controller names
- Check that view files are in correct directories

#### Validation Not Working
**Problem**: Client-side validation fails
**Solution**:
- Verify jQuery validation scripts are included
- Check browser console for JavaScript errors

## 📈 Future Enhancements

- [ ] **Search Functionality** - Add advanced search and filtering
- [ ] **Pagination** - Implement data pagination for large datasets
- [ ] **Export Features** - Add PDF/Excel export capabilities
- [ ] **Authentication** - Implement user authentication and authorization
- [ ] **API Endpoints** - Create REST API for mobile applications
- [ ] **Unit Tests** - Add comprehensive test coverage
- [ ] **Docker Support** - Add containerization support

## 📜 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👨‍💻 Contact

**Yug Buha**
- GitHub: [@Yug23IT013](https://github.com/Yug23IT013)
- LinkedIn: [Yug Buha](https://www.linkedin.com/in/yugbuha001/)
- Email: yugbuha001@gmail.com

## 🙏 Acknowledgments

- Microsoft for ASP.NET Core framework
- Bootstrap team for the excellent CSS framework
- jQuery team for client-side scripting capabilities
- Community contributors and testers

---

<div align="center">
  <p>Made with ❤️ by Yug Buha</p>
  <p>⭐ Star this repository if it helped you!</p>
</div>