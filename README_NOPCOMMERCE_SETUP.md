# nopCommerce E-commerce Platform - Complete Setup

## 🎉 Setup Status: COMPLETE & RUNNING

Your nopCommerce e-commerce platform is **successfully installed and running!**

**Access it now at:** 🌐 **http://localhost:5000**

---

## 📦 What Has Been Installed

### ✅ Completed Tasks

| Task | Status | Details |
|------|--------|---------|
| **Repository Cloned** | ✅ Complete | nopCommerce v5.00 from GitHub |
| **.NET SDK** | ✅ Verified | .NET 9.0.305 (compatible) |
| **SQL Server LocalDB** | ✅ Available | MSSQLLocalDB ready for use |
| **NuGet Packages** | ✅ Restored | All 30+ projects & dependencies |
| **Solution Build** | ✅ Success | Release configuration, 2 minor warnings |
| **Application Running** | ✅ Active | http://localhost:5000 |

---

## 🚀 IMMEDIATE NEXT STEP

### Complete the Installation Wizard

1. **Open your web browser**
2. **Navigate to**: http://localhost:5000
3. **Follow the installation wizard**

The wizard will guide you through:
- Language selection
- Database configuration
- Store setup
- Admin account creation

⏱️ **Estimated time**: 5-10 minutes

---

## 📊 Quick Reference: Database Configuration

When you reach the database step in the wizard, use these values:

```
Server name:        (localdb)\MSSQLLocalDB
Database name:      nopCommerce
Authentication:     ☑ Use Windows authentication
Sample data:        ☑ Install sample data (recommended)
```

**📄 Detailed guide**: See `DATABASE_SETUP_GUIDE.md`

---

## 📁 Project Structure

```
D:\DotNet\NopCommerce/
│
├── src/
│   ├── Libraries/
│   │   ├── Nop.Core/           ← Domain models & core logic
│   │   ├── Nop.Data/           ← Entity Framework data access
│   │   └── Nop.Services/       ← Business logic services
│   │
│   ├── Presentation/
│   │   ├── Nop.Web/            ← Main web application ⭐
│   │   │   ├── App_Data/       ← Configuration & data files
│   │   │   ├── Themes/         ← UI themes
│   │   │   ├── Plugins/        ← Compiled plugins
│   │   │   └── wwwroot/        ← Static files (CSS, JS, images)
│   │   └── Nop.Web.Framework/  ← Web infrastructure
│   │
│   ├── Plugins/                ← Plugin source code
│   │   ├── Nop.Plugin.Payments.*
│   │   ├── Nop.Plugin.Shipping.*
│   │   ├── Nop.Plugin.Tax.*
│   │   └── Nop.Plugin.Widgets.*
│   │
│   ├── Tests/
│   │   └── Nop.Tests/          ← Unit & integration tests
│   │
│   └── NopCommerce.sln         ← Main solution file
│
├── SETUP_INSTRUCTIONS.md       ← Comprehensive setup guide
├── DATABASE_SETUP_GUIDE.md     ← Database configuration details
└── README_NOPCOMMERCE_SETUP.md ← This file
```

---

## 🌐 Application URLs

| Location | URL | Notes |
|----------|-----|-------|
| **Installation Wizard** | http://localhost:5000 | First-run only |
| **Storefront** | http://localhost:5000 | Public-facing store |
| **Admin Panel** | http://localhost:5000/admin | After installation |

---

## 🎯 System Architecture

### Technology Stack

- **Framework**: ASP.NET Core 9.0 (MVC)
- **ORM**: Entity Framework Core
- **Database**: SQL Server / LocalDB
- **DI Container**: Autofac (optional) or built-in ASP.NET Core DI
- **Caching**: In-memory (default) / Redis / SQL Server
- **Template Engine**: Razor Views

### Design Patterns Used

- **Repository Pattern**: Data access abstraction
- **Service Layer**: Business logic separation
- **Plugin Architecture**: Modular extensibility
- **Dependency Injection**: Loose coupling
- **Domain-Driven Design**: Core business logic

### Key Features

✅ **Multi-store support** - Run multiple stores from one installation  
✅ **Multi-language** - 56+ languages supported  
✅ **Multi-currency** - International commerce ready  
✅ **Responsive design** - Mobile-optimized themes  
✅ **SEO optimized** - Built-in SEO features  
✅ **Plugin system** - Extend without modifying core  
✅ **Theme engine** - Easy UI customization  
✅ **REST API** - Headless commerce support  

---

## 🔧 Development Workflow

### Running the Application

**Currently running in background**

To stop:
```powershell
# Find dotnet processes
Get-Process dotnet

# Stop specific process (replace PID)
Stop-Process -Id <PID>
```

To start manually:
```bash
cd src/Presentation/Nop.Web
dotnet run --configuration Release
```

### Debugging

Open in Visual Studio or Cursor:
```bash
# Open solution
src/NopCommerce.sln
```

Set `Nop.Web` as startup project and press **F5** to debug.

### Building

```bash
# Rebuild entire solution
dotnet build src/NopCommerce.sln --configuration Release

# Rebuild specific project
dotnet build src/Presentation/Nop.Web --configuration Release
```

### Testing

```bash
# Run all tests
dotnet test src/NopCommerce.sln

# Run with coverage
dotnet test src/NopCommerce.sln --collect:"XPlat Code Coverage"
```

---

## 🔌 Plugin Development

### Creating a Custom Plugin

1. **Create new Class Library** in `src/Plugins/`
   ```bash
   cd src/Plugins
   dotnet new classlib -n Nop.Plugin.Widgets.MyWidget
   ```

2. **Add references** to required projects:
   ```xml
   <ItemGroup>
     <ProjectReference Include="..\..\Libraries\Nop.Core\Nop.Core.csproj" />
     <ProjectReference Include="..\..\Libraries\Nop.Services\Nop.Services.csproj" />
     <ProjectReference Include="..\..\Presentation\Nop.Web.Framework\Nop.Web.Framework.csproj" />
   </ItemGroup>
   ```

3. **Create plugin.json**:
   ```json
   {
     "Group": "Widgets",
     "FriendlyName": "My Custom Widget",
     "SystemName": "Widgets.MyWidget",
     "Version": "1.0",
     "SupportedVersions": [ "5.00" ],
     "Author": "Your Name",
     "DisplayOrder": 1,
     "FileName": "Nop.Plugin.Widgets.MyWidget.dll"
   }
   ```

4. **Implement IPlugin**:
   ```csharp
   public class MyWidgetPlugin : BasePlugin, IWidgetPlugin
   {
       public Task<IList<string>> GetWidgetZonesAsync()
       {
           return Task.FromResult<IList<string>>(new List<string> 
           { 
               PublicWidgetZones.HomepageTop 
           });
       }
   }
   ```

5. **Build** the solution - plugin will be automatically copied to `Nop.Web/Plugins/`

📚 **Full guide**: https://docs.nopcommerce.com/en/developer/plugins/index.html

---

## 🎨 Theme Customization

### Theme Location

```
src/Presentation/Nop.Web/Themes/DefaultClean/
```

### Theme Structure

```
DefaultClean/
├── Content/           ← CSS files
├── Scripts/          ← JavaScript files
├── Views/            ← Razor view templates
│   ├── Shared/
│   ├── Catalog/
│   ├── Customer/
│   └── ...
└── theme.config      ← Theme configuration
```

### Customizing Views

Override any view by copying it from:
```
src/Presentation/Nop.Web/Views/
```

To:
```
src/Presentation/Nop.Web/Themes/DefaultClean/Views/
```

The theme view takes precedence over the default view.

📚 **Full guide**: https://docs.nopcommerce.com/en/developer/design/index.html

---

## 🗄️ Database Information

### Connection Details

After installation, connection info is stored in:
```
src/Presentation/Nop.Web/App_Data/dataSettings.json
```

⚠️ **DO NOT commit this file to version control**

### Database Schema

nopCommerce creates ~320 tables:

**Core Tables:**
- Customer, Product, Category, Order
- ShoppingCartItem, Address, Store

**Configuration:**
- Setting, Language, Currency
- Country, StateProvince

**Content:**
- Topic, NewsItem, Picture, Download

### Database Tools

**Connect using:**
- SQL Server Management Studio (SSMS)
- Azure Data Studio
- Visual Studio Server Explorer
- PowerShell SqlServer module

**Connection string:**
```
Server=(localdb)\MSSQLLocalDB;Database=nopCommerce;Integrated Security=true;
```

---

## 📚 Documentation & Resources

### Official Documentation

| Resource | URL |
|----------|-----|
| **Main Docs** | https://docs.nopcommerce.com/ |
| **Developer Guide** | https://docs.nopcommerce.com/en/developer/ |
| **Plugin Development** | https://docs.nopcommerce.com/en/developer/plugins/ |
| **Theme Development** | https://docs.nopcommerce.com/en/developer/design/ |
| **Web API** | https://docs.nopcommerce.com/en/developer/web-api/ |

### Community

- **Official Forums**: https://www.nopcommerce.com/boards/
- **GitHub**: https://github.com/nopSolutions/nopCommerce
- **Stack Overflow**: Tag `nopcommerce`
- **YouTube Channel**: nopCommerce Official

### Premium Resources

- **nopCommerce Marketplace**: Themes & plugins
- **Professional Support**: Available from nopCommerce team
- **Training**: Official courses and certifications

---

## 🛠️ Common Administrative Tasks

### Reset Installation

```powershell
# 1. Stop the application
# 2. Delete configuration file
Remove-Item "src/Presentation/Nop.Web/App_Data/dataSettings.json"
# 3. Drop database (optional)
# 4. Restart application
```

### Clear Cache

From Admin Panel:
1. Go to **System → System Information**
2. Click **Clear cache**

Or manually:
```powershell
Remove-Item "src/Presentation/Nop.Web/App_Data/Plugins" -Recurse -Force
```

### Backup Store

1. **Database**: Backup via SQL Server
2. **Uploaded Files**: Copy `Nop.Web/wwwroot/images/`
3. **Configuration**: Copy `App_Data/dataSettings.json`
4. **Plugins**: Copy `App_Data/plugins.json`

### Update nopCommerce

⚠️ **Before updating:**
1. Backup database
2. Backup customizations
3. Read release notes
4. Test in development first

---

## 🐛 Troubleshooting

### Application Won't Start

```powershell
# Check .NET version
dotnet --version

# Check port availability
Get-NetTCPConnection -LocalPort 5000 -State Listen

# Check for errors
Get-Content "src/Presentation/Nop.Web/logs/*.txt" -Tail 50
```

### Database Connection Issues

```powershell
# Start LocalDB
sqllocaldb start MSSQLLocalDB

# Check LocalDB status
sqllocaldb info MSSQLLocalDB

# Test connection
Invoke-Sqlcmd -ServerInstance "(localdb)\MSSQLLocalDB" -Query "SELECT @@VERSION"
```

### Build Errors

```powershell
# Clean solution
dotnet clean src/NopCommerce.sln

# Clear NuGet cache
dotnet nuget locals all --clear

# Restore and rebuild
dotnet restore src/NopCommerce.sln
dotnet build src/NopCommerce.sln --configuration Release
```

### Plugin Issues

```powershell
# Clear plugin cache
Remove-Item "src/Presentation/Nop.Web/Plugins/**/*.dll" -Force

# Rebuild solution
dotnet build src/NopCommerce.sln --configuration Release
```

---

## 🎓 Learning Path

### Week 1: Exploration
- ✅ Complete installation wizard
- ✅ Explore admin panel
- ✅ Browse storefront
- ✅ Review sample products and categories
- 📖 Read architecture documentation

### Week 2: Basic Customization
- 🎨 Modify theme CSS
- 📝 Edit view templates
- ⚙️ Configure store settings
- 🔧 Install third-party plugins

### Week 3: Plugin Development
- 🔌 Create a simple widget plugin
- 📦 Build a payment method plugin
- 🚀 Deploy plugin to store
- 🧪 Test plugin functionality

### Week 4: Advanced Topics
- 🗄️ Database optimization
- 🔐 Security hardening
- 📊 Performance tuning
- 🌐 Multi-store setup

---

## ⚡ Performance Optimization (Future)

### Recommended for Production

1. **Enable output caching**
2. **Use Redis** for distributed caching
3. **Configure CDN** for static assets
4. **Enable GZIP** compression
5. **Optimize images** and minify CSS/JS
6. **Database indexing** and query optimization
7. **Load balancing** for high traffic
8. **Use SQL Server** instead of LocalDB

---

## 🔐 Security Best Practices

1. ✅ Use **strong admin passwords**
2. ✅ Enable **two-factor authentication**
3. ✅ Keep nopCommerce **updated**
4. ✅ Use **HTTPS** in production
5. ✅ Regular **security audits**
6. ✅ Limit **admin panel access** by IP
7. ✅ Regular **database backups**
8. ✅ Monitor **application logs**

---

## 📝 Version & Environment Info

```
nopCommerce Version:    5.00
.NET SDK Version:       9.0.305
Target Framework:       .NET 9.0
Database:               SQL Server LocalDB
OS:                     Windows 10/11
Repository Commit:      592c394
Installation Date:      October 26, 2025
```

---

## 🎊 Success! What's Next?

### Immediate Actions

1. 🌐 **Access** http://localhost:5000
2. 📝 **Complete** the installation wizard
3. 🔐 **Login** to admin panel
4. 🛒 **Explore** the storefront with sample data

### This Week

- Configure payment methods
- Set up shipping options
- Customize theme colors
- Add your products

### This Month

- Create custom plugin
- Optimize for your business
- Learn the API
- Plan production deployment

---

## 📞 Getting Help

If you encounter issues:

1. **Check** the troubleshooting section above
2. **Review** detailed guides:
   - `SETUP_INSTRUCTIONS.md`
   - `DATABASE_SETUP_GUIDE.md`
3. **Search** official forums
4. **Ask** on Stack Overflow with tag `nopcommerce`
5. **Report bugs** on GitHub

---

## ✅ Installation Checklist

- [x] Repository cloned
- [x] .NET SDK verified
- [x] SQL Server LocalDB confirmed
- [x] NuGet packages restored
- [x] Solution built successfully
- [x] Application running
- [ ] **Installation wizard completed** ← YOU ARE HERE
- [ ] Admin panel accessible
- [ ] Storefront working
- [ ] Sample data loaded

---

**🎉 Congratulations on setting up nopCommerce!**

**👉 Next step:** Open http://localhost:5000 and complete the installation wizard!

For detailed instructions, see `SETUP_INSTRUCTIONS.md`

Happy coding! 🚀

