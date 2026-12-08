# LifeLine — Smart Blood Donor Finder & Management System

Classic ASP.NET MVC 4 / C# 5 application targeting .NET Framework 4.5, with MySQL (XAMPP) and ADO.NET via MySql.Data. No ASP.NET Core or SQL Server is used.

## Included features
- Session-based sign-in, registration and role-aware navigation (Admin, Donor, Requester).
- Donor profile and availability toggle; searchable directory filtered by blood group and city.
- Request creation, requester/donor tracking, and donor accept/decline actions.
- Admin overview and donation recording/history; summary counts and recent request reporting.
- Responsive dashboard, forms and tables.
- MySQL schema with foreign keys and indexes in `Database/blood_donor_finder.sql`.

## Requirements
- Visual Studio 2012 with ASP.NET MVC 4 tooling and .NET Framework 4.5 targeting pack.
- XAMPP MySQL/MariaDB running locally.
- NuGet package restore enabled. Project references MVC 4.0.40804 and MySql.Data 6.9.12 (the latter supports .NET 4.5).

## Setup
1. Start MySQL in XAMPP and open phpMyAdmin or the MySQL command line.
2. Import `Database/blood_donor_finder.sql`. It creates database `blood_donor_finder` and all tables.
3. Open `BloodDonorFinder/BloodDonorFinder.csproj` in Visual Studio 2012. Restore NuGet packages (right-click solution → Restore NuGet Packages; if there is no solution yet, open the project and allow package restore). Ensure the `packages` folder is created beside the project folder.
4. Check `Web.config` connection string `BloodDonorDb`; the default XAMPP settings are host `localhost`, port `3306`, user `root`, blank password. Change `Uid`/`Pwd` if your MySQL installation differs.
5. Build and run with IIS Express. Browse to `/Account/Register` and create a Donor and Requester account.
6. Promote one account to administrator by running this SQL, replacing the email:

   `UPDATE users SET role='Admin' WHERE email='your-admin@example.com';`

   Sign out and back in to load the Admin role.

## Notes
- The account registration form does not allow users to self-assign the Admin role.
- Passwords are stored as salted PBKDF2 hashes using .NET Framework's `Rfc2898DeriveBytes`; SQL never stores plain-text passwords.
- All dynamic SQL values are sent as ADO.NET parameters. Database table names in the count helper are restricted to a fixed allow-list.
- Configure a strong non-default MySQL password and HTTPS before deploying beyond localhost. The application is intended as a local/demo starting point; review access control, privacy, audit logging, and medical workflow requirements before production use.
- Visual Studio 2012 does not support newer C# syntax; source code uses compatible syntax.
