using Coursera.Application.Common.Constans;
using Microsoft.AspNetCore.Identity;
using Microsoft.Extensions.Logging;

namespace Coursera.Infrastructure.Identity
{
    public class RoleSeeder
    {
        private const string AdminUserName = "admin";
        private const string DefaultAdminEmail = "admin@coursera.com";

        // The old hard-coded password. It is public in the repository history, so an
        // account still using it is treated as compromised.
        private const string LeakedDefaultPassword = "Admin@Admin0";

        /// <summary>
        /// Ensures the roles exist and that the admin account uses the password from
        /// configuration ("Admin:Password"), never a value written in source code.
        /// </summary>
        public static async Task SeedAsync(
            RoleManager<IdentityRole<Guid>> roleManager,
            UserManager<ApplicationUser> userManager,
            string? adminPassword,
            string? adminEmail,
            ILogger logger)
        {
            foreach (var role in new[] { Roles.Admin, Roles.User })
            {
                if (!await roleManager.RoleExistsAsync(role))
                    await roleManager.CreateAsync(new IdentityRole<Guid>(role));
            }

            var hasConfiguredPassword = !string.IsNullOrWhiteSpace(adminPassword);
            var admin = await userManager.FindByNameAsync(AdminUserName);

            if (admin is null)
            {
                if (!hasConfiguredPassword)
                {
                    logger.LogWarning("No admin account exists and Admin:Password is not set; skipping admin creation.");
                    return;
                }

                admin = new ApplicationUser("System", "Admin", AdminUserName, adminEmail ?? DefaultAdminEmail);
                var created = await userManager.CreateAsync(admin, adminPassword!);
                if (!created.Succeeded)
                {
                    logger.LogError("Could not create the admin account: {Errors}",
                        string.Join("; ", created.Errors.Select(e => e.Description)));
                    return;
                }
                await userManager.AddToRoleAsync(admin, Roles.Admin);
                return;
            }

            if (!await userManager.IsInRoleAsync(admin, Roles.Admin))
                await userManager.AddToRoleAsync(admin, Roles.Admin);

            if (hasConfiguredPassword)
            {
                if (!await userManager.CheckPasswordAsync(admin, adminPassword!))
                {
                    await userManager.RemovePasswordAsync(admin);
                    var set = await userManager.AddPasswordAsync(admin, adminPassword!);
                    if (set.Succeeded)
                    {
                        await userManager.UpdateSecurityStampAsync(admin);
                        logger.LogInformation("Admin password updated from configuration.");
                    }
                    else
                    {
                        logger.LogError("Admin:Password was rejected by the password policy: {Errors}",
                            string.Join("; ", set.Errors.Select(e => e.Description)));
                    }
                }
            }
            else if (await userManager.CheckPasswordAsync(admin, LeakedDefaultPassword))
            {
                logger.LogWarning("The admin account still uses the public default password. Set Admin:Password to replace it.");
            }
        }
    }
}
