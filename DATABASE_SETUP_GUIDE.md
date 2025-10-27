# nopCommerce Database Setup - Quick Reference

## 🎯 Installation Wizard Database Configuration

When you access **http://localhost:5000** and reach the database configuration step, use these exact settings:

### SQL Server LocalDB Configuration

```
┌─────────────────────────────────────────────────────────────┐
│ DATABASE CONFIGURATION                                       │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│ Database System:                                             │
│   ☑ SQL Server                                              │
│                                                              │
│ Create database if doesn't exist:                           │
│   ☑ Checked                                                 │
│                                                              │
│ Server name:                                                 │
│   (localdb)\MSSQLLocalDB                                    │
│                                                              │
│ Database name:                                               │
│   nopCommerce                                               │
│                                                              │
│ Use integrated Windows authentication:                      │
│   ☑ Checked (RECOMMENDED)                                   │
│                                                              │
│ SQL Server username:                                         │
│   [Leave empty when using Windows authentication]          │
│                                                              │
│ SQL Server password:                                         │
│   [Leave empty when using Windows authentication]          │
│                                                              │
│ Specify custom collation:                                   │
│   [Leave empty - use default]                               │
│                                                              │
│ Install sample data:                                         │
│   ☑ Checked (HIGHLY RECOMMENDED for development)           │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

## 📋 Copy-Paste Ready Values

| Field | Value |
|-------|-------|
| **Server name** | `(localdb)\MSSQLLocalDB` |
| **Database name** | `nopCommerce` |
| **Use Windows authentication** | ✅ Yes |
| **Install sample data** | ✅ Yes |

## 🔍 Alternative Database Options (If LocalDB Fails)

### Option 1: SQL Server Express

If LocalDB is not working, use SQL Server Express:

**Server name**: `localhost\SQLEXPRESS` or `.\SQLEXPRESS`

### Option 2: Full SQL Server Instance

If you have SQL Server installed:

**Server name**: `localhost` or your SQL Server instance name

### Option 3: SQL Server with SQL Authentication

If Windows authentication doesn't work:

1. Uncheck "Use integrated Windows authentication"
2. Enter SQL Server username (e.g., `sa`)
3. Enter SQL Server password

## ⚠️ Common Issues & Solutions

### Issue: "A network-related or instance-specific error occurred"

**Solutions:**
1. Start LocalDB manually:
   ```powershell
   sqllocaldb start MSSQLLocalDB
   ```

2. Create a new LocalDB instance:
   ```powershell
   sqllocaldb create MSSQLLocalDB
   sqllocaldb start MSSQLLocalDB
   ```

3. Verify LocalDB is running:
   ```powershell
   sqllocaldb info MSSQLLocalDB
   ```

### Issue: "Login failed for user"

**Solutions:**
1. Use Windows Authentication instead of SQL Authentication
2. Check SQL Server service is running
3. Verify user has permissions to create databases

### Issue: "Database already exists"

**Solutions:**
1. Use a different database name (e.g., `nopCommerce_Dev`)
2. Or drop the existing database:
   ```sql
   DROP DATABASE nopCommerce;
   ```

### Issue: Installation takes too long

**Expected:**
- Database creation: 30-60 seconds
- Sample data installation: 2-5 minutes
- **Total time: 3-6 minutes**

If it exceeds 10 minutes, check SQL Server CPU/disk usage.

## 🗄️ Database Connection Strings Reference

After installation, the connection string is saved in:
```
src/Presentation/Nop.Web/App_Data/dataSettings.json
```

### LocalDB Connection String Format:
```json
{
  "DataProvider": "sqlserver",
  "ConnectionString": "Data Source=(localdb)\\MSSQLLocalDB;Initial Catalog=nopCommerce;Integrated Security=True;Persist Security Info=False;TrustServerCertificate=True"
}
```

### SQL Server Express Connection String Format:
```json
{
  "DataProvider": "sqlserver",
  "ConnectionString": "Data Source=localhost\\SQLEXPRESS;Initial Catalog=nopCommerce;Integrated Security=True;Persist Security Info=False;TrustServerCertificate=True"
}
```

## 🔧 Manual Database Configuration (Advanced)

If you prefer to create the database manually before running the installer:

### Using SQL Server Management Studio (SSMS)

1. Connect to `(localdb)\MSSQLLocalDB`
2. Right-click "Databases" → "New Database"
3. Database name: `nopCommerce`
4. Click OK
5. The installer will detect the existing database and create tables

### Using PowerShell

```powershell
# Install SqlServer module if not already installed
Install-Module -Name SqlServer -Scope CurrentUser

# Create database
Invoke-Sqlcmd -ServerInstance "(localdb)\MSSQLLocalDB" -Query "CREATE DATABASE nopCommerce"

# Verify
Invoke-Sqlcmd -ServerInstance "(localdb)\MSSQLLocalDB" -Query "SELECT name FROM sys.databases WHERE name = 'nopCommerce'"
```

## 📊 Database Tables Created

After successful installation, nopCommerce creates approximately **320+ tables**, including:

### Core Tables:
- `Customer` - Customer accounts
- `Product` - Product catalog
- `Category` - Product categories
- `Order` - Order management
- `ShoppingCartItem` - Cart items
- `Address` - Customer addresses
- `Store` - Multi-store support

### Configuration Tables:
- `Setting` - Application settings
- `Language` - Localization
- `Currency` - Multi-currency support
- `Country`, `StateProvince` - Geographic data

### Content Tables:
- `Topic` - CMS pages
- `NewsItem` - News/blog
- `Picture` - Media storage
- `Download` - Downloadable products

## 🔐 Security Recommendations

1. **Do NOT commit** `dataSettings.json` to version control
2. Add to `.gitignore`:
   ```
   **/App_Data/dataSettings.json
   **/App_Data/plugins.json
   **/App_Data/Logs/
   ```

3. Use **Windows Authentication** for development (more secure)
4. Use **SQL Authentication with strong passwords** for production
5. **Backup database** regularly, especially before upgrades

## 🚀 Post-Installation Database Management

### Backup Database

```powershell
# Using LocalDB
$timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$backupPath = "D:\Backups\nopCommerce_$timestamp.bak"

Invoke-Sqlcmd -ServerInstance "(localdb)\MSSQLLocalDB" -Query "
BACKUP DATABASE nopCommerce 
TO DISK = '$backupPath' 
WITH FORMAT, COMPRESSION
"
```

### Restore Database

```powershell
Invoke-Sqlcmd -ServerInstance "(localdb)\MSSQLLocalDB" -Query "
RESTORE DATABASE nopCommerce 
FROM DISK = 'D:\Backups\nopCommerce_backup.bak' 
WITH REPLACE
"
```

### Reset Installation

To start fresh:

1. **Stop the application**
2. **Delete** `src/Presentation/Nop.Web/App_Data/dataSettings.json`
3. **Drop database** (optional):
   ```sql
   DROP DATABASE nopCommerce;
   ```
4. **Restart application** - installation wizard will appear again

## 📈 Database Size Expectations

### Initial Installation:
- **Without sample data**: ~50-100 MB
- **With sample data**: ~150-250 MB

### Production Store:
- Small store (< 1,000 products): ~500 MB - 2 GB
- Medium store (1,000-10,000 products): ~2-10 GB
- Large store (> 10,000 products): ~10+ GB

## 🎯 Next Steps After Database Setup

1. ✅ Complete the store information section
2. ✅ Create admin credentials
3. ✅ Access admin panel at http://localhost:5000/admin
4. ✅ Explore database schema using SSMS or Azure Data Studio
5. 📚 Read the database architecture documentation

---

**Ready to proceed?** Open http://localhost:5000 and complete the installation wizard!

