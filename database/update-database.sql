IF OBJECT_ID(N'[__EFMigrationsHistory]') IS NULL
BEGIN
    CREATE TABLE [__EFMigrationsHistory] (
        [MigrationId] nvarchar(150) NOT NULL,
        [ProductVersion] nvarchar(32) NOT NULL,
        CONSTRAINT [PK___EFMigrationsHistory] PRIMARY KEY ([MigrationId])
    );
END;
GO

BEGIN TRANSACTION;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260302022913_InitialCreate'
)
BEGIN
    CREATE TABLE [AspNetRoles] (
        [Id] uniqueidentifier NOT NULL,
        [Name] nvarchar(256) NULL,
        [NormalizedName] nvarchar(256) NULL,
        [ConcurrencyStamp] nvarchar(max) NULL,
        CONSTRAINT [PK_AspNetRoles] PRIMARY KEY ([Id])
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260302022913_InitialCreate'
)
BEGIN
    CREATE TABLE [AspNetUsers] (
        [Id] uniqueidentifier NOT NULL,
        [UserName] nvarchar(256) NULL,
        [NormalizedUserName] nvarchar(256) NULL,
        [Email] nvarchar(256) NULL,
        [NormalizedEmail] nvarchar(256) NULL,
        [EmailConfirmed] bit NOT NULL,
        [PasswordHash] nvarchar(max) NULL,
        [SecurityStamp] nvarchar(max) NULL,
        [ConcurrencyStamp] nvarchar(max) NULL,
        [PhoneNumber] nvarchar(max) NULL,
        [PhoneNumberConfirmed] bit NOT NULL,
        [TwoFactorEnabled] bit NOT NULL,
        [LockoutEnd] datetimeoffset NULL,
        [LockoutEnabled] bit NOT NULL,
        [AccessFailedCount] int NOT NULL,
        CONSTRAINT [PK_AspNetUsers] PRIMARY KEY ([Id])
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260302022913_InitialCreate'
)
BEGIN
    CREATE TABLE [Carts] (
        [Id] uniqueidentifier NOT NULL,
        [UserId] uniqueidentifier NOT NULL,
        [CreatedAt] datetime2 NOT NULL,
        CONSTRAINT [PK_Carts] PRIMARY KEY ([Id])
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260302022913_InitialCreate'
)
BEGIN
    CREATE TABLE [Categories] (
        [Id] uniqueidentifier NOT NULL,
        [Name] nvarchar(100) NOT NULL,
        [ImagePath] nvarchar(max) NOT NULL,
        CONSTRAINT [PK_Categories] PRIMARY KEY ([Id])
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260302022913_InitialCreate'
)
BEGIN
    CREATE TABLE [Instructors] (
        [Id] uniqueidentifier NOT NULL,
        [Name] nvarchar(100) NOT NULL,
        [Bio] nvarchar(1000) NOT NULL,
        [JobTitle] int NOT NULL,
        [ImagePath] nvarchar(max) NOT NULL,
        CONSTRAINT [PK_Instructors] PRIMARY KEY ([Id])
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260302022913_InitialCreate'
)
BEGIN
    CREATE TABLE [Orders] (
        [Id] uniqueidentifier NOT NULL,
        [UserId] uniqueidentifier NOT NULL,
        [Tax] decimal(18,2) NOT NULL,
        [FinalPrice] decimal(18,2) NOT NULL,
        [CreatedAt] datetime2 NOT NULL,
        [TotalPrice] decimal(18,2) NOT NULL,
        CONSTRAINT [PK_Orders] PRIMARY KEY ([Id])
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260302022913_InitialCreate'
)
BEGIN
    CREATE TABLE [AspNetRoleClaims] (
        [Id] int NOT NULL IDENTITY,
        [RoleId] uniqueidentifier NOT NULL,
        [ClaimType] nvarchar(max) NULL,
        [ClaimValue] nvarchar(max) NULL,
        CONSTRAINT [PK_AspNetRoleClaims] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_AspNetRoleClaims_AspNetRoles_RoleId] FOREIGN KEY ([RoleId]) REFERENCES [AspNetRoles] ([Id]) ON DELETE CASCADE
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260302022913_InitialCreate'
)
BEGIN
    CREATE TABLE [AspNetUserClaims] (
        [Id] int NOT NULL IDENTITY,
        [UserId] uniqueidentifier NOT NULL,
        [ClaimType] nvarchar(max) NULL,
        [ClaimValue] nvarchar(max) NULL,
        CONSTRAINT [PK_AspNetUserClaims] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_AspNetUserClaims_AspNetUsers_UserId] FOREIGN KEY ([UserId]) REFERENCES [AspNetUsers] ([Id]) ON DELETE CASCADE
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260302022913_InitialCreate'
)
BEGIN
    CREATE TABLE [AspNetUserLogins] (
        [LoginProvider] nvarchar(450) NOT NULL,
        [ProviderKey] nvarchar(450) NOT NULL,
        [ProviderDisplayName] nvarchar(max) NULL,
        [UserId] uniqueidentifier NOT NULL,
        CONSTRAINT [PK_AspNetUserLogins] PRIMARY KEY ([LoginProvider], [ProviderKey]),
        CONSTRAINT [FK_AspNetUserLogins_AspNetUsers_UserId] FOREIGN KEY ([UserId]) REFERENCES [AspNetUsers] ([Id]) ON DELETE CASCADE
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260302022913_InitialCreate'
)
BEGIN
    CREATE TABLE [AspNetUserRoles] (
        [UserId] uniqueidentifier NOT NULL,
        [RoleId] uniqueidentifier NOT NULL,
        CONSTRAINT [PK_AspNetUserRoles] PRIMARY KEY ([UserId], [RoleId]),
        CONSTRAINT [FK_AspNetUserRoles_AspNetRoles_RoleId] FOREIGN KEY ([RoleId]) REFERENCES [AspNetRoles] ([Id]) ON DELETE CASCADE,
        CONSTRAINT [FK_AspNetUserRoles_AspNetUsers_UserId] FOREIGN KEY ([UserId]) REFERENCES [AspNetUsers] ([Id]) ON DELETE CASCADE
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260302022913_InitialCreate'
)
BEGIN
    CREATE TABLE [AspNetUserTokens] (
        [UserId] uniqueidentifier NOT NULL,
        [LoginProvider] nvarchar(450) NOT NULL,
        [Name] nvarchar(450) NOT NULL,
        [Value] nvarchar(max) NULL,
        CONSTRAINT [PK_AspNetUserTokens] PRIMARY KEY ([UserId], [LoginProvider], [Name]),
        CONSTRAINT [FK_AspNetUserTokens_AspNetUsers_UserId] FOREIGN KEY ([UserId]) REFERENCES [AspNetUsers] ([Id]) ON DELETE CASCADE
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260302022913_InitialCreate'
)
BEGIN
    CREATE TABLE [CartItems] (
        [Id] uniqueidentifier NOT NULL,
        [CartId] uniqueidentifier NOT NULL,
        [CourseId] uniqueidentifier NOT NULL,
        [Price] decimal(18,2) NOT NULL,
        CONSTRAINT [PK_CartItems] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_CartItems_Carts_CartId] FOREIGN KEY ([CartId]) REFERENCES [Carts] ([Id]) ON DELETE CASCADE
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260302022913_InitialCreate'
)
BEGIN
    CREATE TABLE [Courses] (
        [Id] uniqueidentifier NOT NULL,
        [Name] nvarchar(200) NOT NULL,
        [Description] nvarchar(2000) NOT NULL,
        [Price] decimal(18,2) NOT NULL,
        [Rating] decimal(18,2) NOT NULL,
        [Level] int NOT NULL,
        [ImagePath] nvarchar(max) NOT NULL,
        [CreatedAt] datetime2 NOT NULL,
        [CategoryId] uniqueidentifier NOT NULL,
        [InstructorId] uniqueidentifier NOT NULL,
        CONSTRAINT [PK_Courses] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_Courses_Categories_CategoryId] FOREIGN KEY ([CategoryId]) REFERENCES [Categories] ([Id]) ON DELETE NO ACTION,
        CONSTRAINT [FK_Courses_Instructors_InstructorId] FOREIGN KEY ([InstructorId]) REFERENCES [Instructors] ([Id]) ON DELETE NO ACTION
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260302022913_InitialCreate'
)
BEGIN
    CREATE TABLE [OrderItems] (
        [Id] uniqueidentifier NOT NULL,
        [OrderId] uniqueidentifier NOT NULL,
        [CourseId] uniqueidentifier NOT NULL,
        [Price] decimal(18,2) NOT NULL,
        CONSTRAINT [PK_OrderItems] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_OrderItems_Orders_OrderId] FOREIGN KEY ([OrderId]) REFERENCES [Orders] ([Id]) ON DELETE CASCADE
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260302022913_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_AspNetRoleClaims_RoleId] ON [AspNetRoleClaims] ([RoleId]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260302022913_InitialCreate'
)
BEGIN
    EXEC(N'CREATE UNIQUE INDEX [RoleNameIndex] ON [AspNetRoles] ([NormalizedName]) WHERE [NormalizedName] IS NOT NULL');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260302022913_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_AspNetUserClaims_UserId] ON [AspNetUserClaims] ([UserId]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260302022913_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_AspNetUserLogins_UserId] ON [AspNetUserLogins] ([UserId]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260302022913_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_AspNetUserRoles_RoleId] ON [AspNetUserRoles] ([RoleId]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260302022913_InitialCreate'
)
BEGIN
    CREATE INDEX [EmailIndex] ON [AspNetUsers] ([NormalizedEmail]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260302022913_InitialCreate'
)
BEGIN
    EXEC(N'CREATE UNIQUE INDEX [UserNameIndex] ON [AspNetUsers] ([NormalizedUserName]) WHERE [NormalizedUserName] IS NOT NULL');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260302022913_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_CartItems_CartId] ON [CartItems] ([CartId]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260302022913_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Courses_CategoryId] ON [Courses] ([CategoryId]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260302022913_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Courses_InstructorId] ON [Courses] ([InstructorId]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260302022913_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_OrderItems_OrderId] ON [OrderItems] ([OrderId]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260302022913_InitialCreate'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260302022913_InitialCreate', N'8.0.0');
END;
GO

COMMIT;
GO

BEGIN TRANSACTION;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260302112212_AddUserFields'
)
BEGIN
    ALTER TABLE [AspNetUsers] ADD [FirstName] nvarchar(100) NOT NULL DEFAULT N'';
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260302112212_AddUserFields'
)
BEGIN
    ALTER TABLE [AspNetUsers] ADD [LastName] nvarchar(100) NOT NULL DEFAULT N'';
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260302112212_AddUserFields'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260302112212_AddUserFields', N'8.0.0');
END;
GO

COMMIT;
GO

BEGIN TRANSACTION;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260308040953_Add'
)
BEGIN
    ALTER TABLE [AspNetUsers] ADD [RefreshToken] nvarchar(max) NULL;
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260308040953_Add'
)
BEGIN
    ALTER TABLE [AspNetUsers] ADD [RefreshTokenExpiryTime] datetime2 NOT NULL DEFAULT '0001-01-01T00:00:00.0000000';
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260308040953_Add'
)
BEGIN
    CREATE INDEX [IX_CartItems_CourseId] ON [CartItems] ([CourseId]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260308040953_Add'
)
BEGIN
    ALTER TABLE [CartItems] ADD CONSTRAINT [FK_CartItems_Courses_CourseId] FOREIGN KEY ([CourseId]) REFERENCES [Courses] ([Id]) ON DELETE CASCADE;
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260308040953_Add'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260308040953_Add', N'8.0.0');
END;
GO

COMMIT;
GO

BEGIN TRANSACTION;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260314122241_m0'
)
BEGIN
    DECLARE @var0 sysname;
    SELECT @var0 = [d].[name]
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[AspNetUsers]') AND [c].[name] = N'RefreshToken');
    IF @var0 IS NOT NULL EXEC(N'ALTER TABLE [AspNetUsers] DROP CONSTRAINT [' + @var0 + '];');
    ALTER TABLE [AspNetUsers] DROP COLUMN [RefreshToken];
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260314122241_m0'
)
BEGIN
    DECLARE @var1 sysname;
    SELECT @var1 = [d].[name]
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[AspNetUsers]') AND [c].[name] = N'RefreshTokenExpiryTime');
    IF @var1 IS NOT NULL EXEC(N'ALTER TABLE [AspNetUsers] DROP CONSTRAINT [' + @var1 + '];');
    ALTER TABLE [AspNetUsers] DROP COLUMN [RefreshTokenExpiryTime];
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260314122241_m0'
)
BEGIN
    CREATE TABLE [RefreshTokens] (
        [Id] uniqueidentifier NOT NULL,
        [Token] nvarchar(max) NOT NULL,
        [ExpiryDate] datetime2 NOT NULL,
        [IsRevoked] bit NOT NULL,
        [UserId] uniqueidentifier NOT NULL,
        [ApplicationUserId] uniqueidentifier NULL,
        CONSTRAINT [PK_RefreshTokens] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_RefreshTokens_AspNetUsers_ApplicationUserId] FOREIGN KEY ([ApplicationUserId]) REFERENCES [AspNetUsers] ([Id])
    );
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260314122241_m0'
)
BEGIN
    CREATE INDEX [IX_RefreshTokens_ApplicationUserId] ON [RefreshTokens] ([ApplicationUserId]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260314122241_m0'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260314122241_m0', N'8.0.0');
END;
GO

COMMIT;
GO

BEGIN TRANSACTION;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260314131352_AddRefreshTokens'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260314131352_AddRefreshTokens', N'8.0.0');
END;
GO

COMMIT;
GO

BEGIN TRANSACTION;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261211195529_HardenCartsOrdersAndRefreshTokens'
)
BEGIN
    WITH ranked AS (
        SELECT Id, ROW_NUMBER() OVER (PARTITION BY UserId ORDER BY CreatedAt, Id) AS rn
        FROM Carts)
    DELETE FROM CartItems WHERE CartId IN (SELECT Id FROM ranked WHERE rn > 1);
    WITH ranked AS (
        SELECT Id, ROW_NUMBER() OVER (PARTITION BY UserId ORDER BY CreatedAt, Id) AS rn
        FROM Carts)
    DELETE FROM Carts WHERE Id IN (SELECT Id FROM ranked WHERE rn > 1);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261211195529_HardenCartsOrdersAndRefreshTokens'
)
BEGIN
    WITH ranked AS (
        SELECT Id, ROW_NUMBER() OVER (PARTITION BY CartId, CourseId ORDER BY Id) AS rn
        FROM CartItems)
    DELETE FROM CartItems WHERE Id IN (SELECT Id FROM ranked WHERE rn > 1);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261211195529_HardenCartsOrdersAndRefreshTokens'
)
BEGIN
    DELETE FROM RefreshTokens
    WHERE IsRevoked = 1
       OR ExpiryDate <= SYSUTCDATETIME()
       OR UserId NOT IN (SELECT Id FROM AspNetUsers)
       OR LEN(Token) > 500;
    WITH ranked AS (
        SELECT Id, ROW_NUMBER() OVER (PARTITION BY Token ORDER BY Id) AS rn
        FROM RefreshTokens)
    DELETE FROM RefreshTokens WHERE Id IN (SELECT Id FROM ranked WHERE rn > 1);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261211195529_HardenCartsOrdersAndRefreshTokens'
)
BEGIN
    ALTER TABLE [RefreshTokens] DROP CONSTRAINT [FK_RefreshTokens_AspNetUsers_ApplicationUserId];
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261211195529_HardenCartsOrdersAndRefreshTokens'
)
BEGIN
    DROP INDEX [IX_RefreshTokens_ApplicationUserId] ON [RefreshTokens];
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261211195529_HardenCartsOrdersAndRefreshTokens'
)
BEGIN
    DROP INDEX [IX_CartItems_CartId] ON [CartItems];
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261211195529_HardenCartsOrdersAndRefreshTokens'
)
BEGIN
    DECLARE @var2 sysname;
    SELECT @var2 = [d].[name]
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[RefreshTokens]') AND [c].[name] = N'ApplicationUserId');
    IF @var2 IS NOT NULL EXEC(N'ALTER TABLE [RefreshTokens] DROP CONSTRAINT [' + @var2 + '];');
    ALTER TABLE [RefreshTokens] DROP COLUMN [ApplicationUserId];
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261211195529_HardenCartsOrdersAndRefreshTokens'
)
BEGIN
    DECLARE @var3 sysname;
    SELECT @var3 = [d].[name]
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[RefreshTokens]') AND [c].[name] = N'Token');
    IF @var3 IS NOT NULL EXEC(N'ALTER TABLE [RefreshTokens] DROP CONSTRAINT [' + @var3 + '];');
    ALTER TABLE [RefreshTokens] ALTER COLUMN [Token] nvarchar(500) NOT NULL;
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261211195529_HardenCartsOrdersAndRefreshTokens'
)
BEGIN
    CREATE UNIQUE INDEX [IX_RefreshTokens_Token] ON [RefreshTokens] ([Token]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261211195529_HardenCartsOrdersAndRefreshTokens'
)
BEGIN
    CREATE INDEX [IX_RefreshTokens_UserId] ON [RefreshTokens] ([UserId]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261211195529_HardenCartsOrdersAndRefreshTokens'
)
BEGIN
    CREATE INDEX [IX_Orders_CreatedAt] ON [Orders] ([CreatedAt]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261211195529_HardenCartsOrdersAndRefreshTokens'
)
BEGIN
    CREATE INDEX [IX_Orders_UserId] ON [Orders] ([UserId]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261211195529_HardenCartsOrdersAndRefreshTokens'
)
BEGIN
    CREATE INDEX [IX_OrderItems_CourseId] ON [OrderItems] ([CourseId]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261211195529_HardenCartsOrdersAndRefreshTokens'
)
BEGIN
    CREATE UNIQUE INDEX [IX_Carts_UserId] ON [Carts] ([UserId]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261211195529_HardenCartsOrdersAndRefreshTokens'
)
BEGIN
    CREATE UNIQUE INDEX [IX_CartItems_CartId_CourseId] ON [CartItems] ([CartId], [CourseId]);
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261211195529_HardenCartsOrdersAndRefreshTokens'
)
BEGIN
    ALTER TABLE [RefreshTokens] ADD CONSTRAINT [FK_RefreshTokens_AspNetUsers_UserId] FOREIGN KEY ([UserId]) REFERENCES [AspNetUsers] ([Id]) ON DELETE CASCADE;
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261211195529_HardenCartsOrdersAndRefreshTokens'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261211195529_HardenCartsOrdersAndRefreshTokens', N'8.0.0');
END;
GO

COMMIT;
GO

BEGIN TRANSACTION;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261211235609_ResetDemoCatalog'
)
BEGIN
    DELETE FROM [CartItems];
    DELETE FROM [Carts];
    DELETE FROM [OrderItems];
    DELETE FROM [Orders];
    DELETE FROM [Courses];
    DELETE FROM [Instructors];
    DELETE FROM [Categories];
    DELETE FROM [RefreshTokens];
    DELETE FROM [AspNetUsers] WHERE [Id] NOT IN (SELECT ur.[UserId] FROM [AspNetUserRoles] ur INNER JOIN [AspNetRoles] r ON r.[Id] = ur.[RoleId] WHERE r.[Name] = N'Admin');
    INSERT INTO [Categories] ([Id],[Name],[ImagePath]) VALUES ('CA734EFE-72AA-5D4A-92A4-E5442CF60E04',N'Frontend Development',N'https://images.unsplash.com/photo-1517694712202-14dd9538aa97?auto=format&fit=crop&w=800&q=80');
    INSERT INTO [Categories] ([Id],[Name],[ImagePath]) VALUES ('F15FC01C-0376-5B32-9E3A-936A40C173DF',N'Backend Development',N'https://images.unsplash.com/photo-1555066931-4365d14bab8c?auto=format&fit=crop&w=800&q=80');
    INSERT INTO [Categories] ([Id],[Name],[ImagePath]) VALUES ('D9E6187F-9095-5DB4-82BE-7AFE3F59AE05',N'Mobile Development',N'https://images.unsplash.com/photo-1512941937669-90a1b58e7e9c?auto=format&fit=crop&w=800&q=80');
    INSERT INTO [Categories] ([Id],[Name],[ImagePath]) VALUES ('7E40F49C-F418-5628-89D3-31EDC64DBB3F',N'UI/UX Design',N'https://images.unsplash.com/photo-1561070791-2526d30994b5?auto=format&fit=crop&w=800&q=80');
    INSERT INTO [Categories] ([Id],[Name],[ImagePath]) VALUES ('02C4F855-8A00-545E-BDE2-6EB54A507039',N'Data Science & AI',N'https://images.unsplash.com/photo-1551288049-bebda4e38f71?auto=format&fit=crop&w=800&q=80');
    INSERT INTO [Categories] ([Id],[Name],[ImagePath]) VALUES ('BBFC98C1-825E-55B9-9562-E05B2E093D8A',N'DevOps & Cloud',N'https://images.unsplash.com/photo-1518770660439-4636190af475?auto=format&fit=crop&w=800&q=80');
    INSERT INTO [Instructors] ([Id],[Name],[Bio],[JobTitle],[ImagePath]) VALUES ('C698305E-0830-5E22-8EAA-E1D2D08058D6',N'Sara Mansour',N'Senior frontend engineer with 10 years of experience building design systems and high-traffic React apps. Previously led the web platform team at a regional fintech.',3,N'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?auto=format&fit=crop&w=400&q=80');
    INSERT INTO [Instructors] ([Id],[Name],[Bio],[JobTitle],[ImagePath]) VALUES ('12F67F22-6FB1-548A-9A95-87448EB33B33',N'Omar Khaled',N'Backend architect specialising in .NET, distributed systems and API design. Has shipped payment and logistics platforms serving millions of requests a day.',2,N'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=400&q=80');
    INSERT INTO [Instructors] ([Id],[Name],[Bio],[JobTitle],[ImagePath]) VALUES ('DCDD1E10-A712-5665-A4BE-E7522666C688',N'Laila Hassan',N'Product designer focused on research-driven UX. Has run design for e-commerce and health products and mentors junior designers.',4,N'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&w=400&q=80');
    INSERT INTO [Instructors] ([Id],[Name],[Bio],[JobTitle],[ImagePath]) VALUES ('3CC448FF-ED2D-583B-868E-4589CB74C1A1',N'Youssef Adel',N'Full-stack developer and technical lead. Builds products end to end with TypeScript, Node.js and PostgreSQL, from first commit to production.',1,N'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=400&q=80');
    INSERT INTO [Instructors] ([Id],[Name],[Bio],[JobTitle],[ImagePath]) VALUES ('93213B6C-2F79-54F7-BF63-263D18DEC510',N'Nour El-Din Fathy',N'Data engineer and machine learning practitioner. Designs data pipelines and production ML systems in Python.',2,N'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?auto=format&fit=crop&w=400&q=80');
    INSERT INTO [Instructors] ([Id],[Name],[Bio],[JobTitle],[ImagePath]) VALUES ('C4B640A6-E90D-5FAE-B947-8E7D2F4938A9',N'Mariam Saleh',N'Mobile and web engineer working with React Native and Flutter. Has published apps with over a million downloads.',3,N'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?auto=format&fit=crop&w=400&q=80');
    INSERT INTO [Instructors] ([Id],[Name],[Bio],[JobTitle],[ImagePath]) VALUES ('DAF76995-D3DF-566E-BB01-A1B2C0092D9E',N'Karim Mostafa',N'DevOps engineer and cloud architect. Certified on Azure and AWS, focused on CI/CD, containers and infrastructure as code.',1,N'https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?auto=format&fit=crop&w=400&q=80');
    INSERT INTO [Instructors] ([Id],[Name],[Bio],[JobTitle],[ImagePath]) VALUES ('B297CFAD-1E59-5BB8-A005-CD70CCAFBB49',N'Hana Ibrahim',N'UI designer and Figma educator. Specialises in visual design, typography and accessible interfaces.',4,N'https://images.unsplash.com/photo-1580489944761-15a19d654956?auto=format&fit=crop&w=400&q=80');
    INSERT INTO [Courses] ([Id],[Name],[Description],[Price],[Rating],[ImagePath],[CreatedAt],[Level],[CategoryId],[InstructorId]) VALUES ('F99C57A5-3894-5B38-B225-D54A26AE2060',N'React 19: The Complete Guide',N'Learn modern React from the ground up: components, hooks, server components, forms, data fetching and performance. You will build three production-ready projects and deploy them.',59.99,4.8,N'https://images.unsplash.com/photo-1633356122544-f134324a6cee?auto=format&fit=crop&w=1200&q=80','2026-01-05T09:00:00',3,'CA734EFE-72AA-5D4A-92A4-E5442CF60E04','C698305E-0830-5E22-8EAA-E1D2D08058D6');
    INSERT INTO [Courses] ([Id],[Name],[Description],[Price],[Rating],[ImagePath],[CreatedAt],[Level],[CategoryId],[InstructorId]) VALUES ('F166BF91-8300-5C81-854B-ADEEC5A42448',N'TypeScript for JavaScript Developers',N'Add static types to real JavaScript projects with confidence. Covers generics, narrowing, utility types and typing React components and APIs.',44.99,4.7,N'https://images.unsplash.com/photo-1516116216624-53e697fedbea?auto=format&fit=crop&w=1200&q=80','2026-01-18T09:00:00',2,'CA734EFE-72AA-5D4A-92A4-E5442CF60E04','C698305E-0830-5E22-8EAA-E1D2D08058D6');
    INSERT INTO [Courses] ([Id],[Name],[Description],[Price],[Rating],[ImagePath],[CreatedAt],[Level],[CategoryId],[InstructorId]) VALUES ('45A7C721-324B-5166-8A50-25D4D87043E5',N'Modern CSS and Tailwind Layouts',N'Master Flexbox, Grid, container queries and Tailwind CSS to build responsive, accessible layouts that look right on every screen.',34.99,4.6,N'https://images.unsplash.com/photo-1507721999472-8ed4421c4af2?auto=format&fit=crop&w=1200&q=80','2026-01-31T09:00:00',2,'CA734EFE-72AA-5D4A-92A4-E5442CF60E04','C4B640A6-E90D-5FAE-B947-8E7D2F4938A9');
    INSERT INTO [Courses] ([Id],[Name],[Description],[Price],[Rating],[ImagePath],[CreatedAt],[Level],[CategoryId],[InstructorId]) VALUES ('B018A636-5389-515B-B1CE-81CBF1F55481',N'Next.js App Router in Practice',N'Build full-stack React applications with the Next.js App Router: routing, server actions, caching, authentication and deployment.',64.99,4.7,N'https://images.unsplash.com/photo-1587620962725-abab7fe55159?auto=format&fit=crop&w=1200&q=80','2026-02-13T09:00:00',3,'CA734EFE-72AA-5D4A-92A4-E5442CF60E04','3CC448FF-ED2D-583B-868E-4589CB74C1A1');
    INSERT INTO [Courses] ([Id],[Name],[Description],[Price],[Rating],[ImagePath],[CreatedAt],[Level],[CategoryId],[InstructorId]) VALUES ('6F588D9B-BDB7-556F-B017-177476FC7AF9',N'ASP.NET Core Web API with Clean Architecture',N'Design and build a maintainable REST API in .NET 8 using Clean Architecture, CQRS with MediatR, EF Core, validation and JWT authentication.',79.99,4.9,N'https://images.unsplash.com/photo-1542831371-29b0f74f9713?auto=format&fit=crop&w=1200&q=80','2026-02-26T09:00:00',3,'F15FC01C-0376-5B32-9E3A-936A40C173DF','12F67F22-6FB1-548A-9A95-87448EB33B33');
    INSERT INTO [Courses] ([Id],[Name],[Description],[Price],[Rating],[ImagePath],[CreatedAt],[Level],[CategoryId],[InstructorId]) VALUES ('F1EC61AB-6ADB-5CAD-B840-4359A6D2FC46',N'Entity Framework Core Deep Dive',N'Go beyond the basics of EF Core: relationships, migrations, query performance, concurrency control and testing your data layer.',54.99,4.6,N'https://images.unsplash.com/photo-1544383835-bda2bc66a55d?auto=format&fit=crop&w=1200&q=80','2026-03-11T09:00:00',4,'F15FC01C-0376-5B32-9E3A-936A40C173DF','12F67F22-6FB1-548A-9A95-87448EB33B33');
    INSERT INTO [Courses] ([Id],[Name],[Description],[Price],[Rating],[ImagePath],[CreatedAt],[Level],[CategoryId],[InstructorId]) VALUES ('B73461D7-C0F6-559C-8F76-6078275A4242',N'Node.js and Express: Build REST APIs',N'Create secure, well-structured REST APIs with Node.js, Express and PostgreSQL, including authentication, validation and automated tests.',49.99,4.5,N'https://images.unsplash.com/photo-1627398242454-45a1465c2479?auto=format&fit=crop&w=1200&q=80','2026-03-24T09:00:00',2,'F15FC01C-0376-5B32-9E3A-936A40C173DF','3CC448FF-ED2D-583B-868E-4589CB74C1A1');
    INSERT INTO [Courses] ([Id],[Name],[Description],[Price],[Rating],[ImagePath],[CreatedAt],[Level],[CategoryId],[InstructorId]) VALUES ('5CA55C0D-7926-571B-BF02-9321896DAB36',N'SQL Fundamentals for Developers',N'Write confident SQL: joins, aggregation, window functions, indexes and transactions, with hands-on exercises on a real dataset.',29.99,4.7,N'https://images.unsplash.com/photo-1558494949-ef010cbdcc31?auto=format&fit=crop&w=1200&q=80','2026-04-06T09:00:00',2,'F15FC01C-0376-5B32-9E3A-936A40C173DF','93213B6C-2F79-54F7-BF63-263D18DEC510');
    INSERT INTO [Courses] ([Id],[Name],[Description],[Price],[Rating],[ImagePath],[CreatedAt],[Level],[CategoryId],[InstructorId]) VALUES ('D222AB64-25DD-56A9-9542-14D3D5EADD01',N'Flutter and Dart: Build iOS and Android Apps',N'Build beautiful cross-platform mobile apps with Flutter. Covers widgets, state management, navigation, REST APIs and publishing to the stores.',69.99,4.8,N'https://images.unsplash.com/photo-1512941937669-90a1b58e7e9c?auto=format&fit=crop&w=1200&q=80','2026-04-19T09:00:00',1,'D9E6187F-9095-5DB4-82BE-7AFE3F59AE05','C4B640A6-E90D-5FAE-B947-8E7D2F4938A9');
    INSERT INTO [Courses] ([Id],[Name],[Description],[Price],[Rating],[ImagePath],[CreatedAt],[Level],[CategoryId],[InstructorId]) VALUES ('70DF80B2-C3B9-5651-9AED-8353E514895D',N'React Native from Scratch',N'Use your React skills to ship native mobile apps. Learn Expo, navigation, device APIs, offline storage and push notifications.',59.99,4.5,N'https://images.unsplash.com/photo-1551650975-87deedd944c3?auto=format&fit=crop&w=1200&q=80','2026-05-02T09:00:00',2,'D9E6187F-9095-5DB4-82BE-7AFE3F59AE05','C4B640A6-E90D-5FAE-B947-8E7D2F4938A9');
    INSERT INTO [Courses] ([Id],[Name],[Description],[Price],[Rating],[ImagePath],[CreatedAt],[Level],[CategoryId],[InstructorId]) VALUES ('20302D1A-D309-5F28-B9CC-87A612145EDE',N'Mobile App Architecture Patterns',N'Structure large mobile codebases with clean architecture, dependency injection, testing and modular features.',74.99,4.4,N'https://images.unsplash.com/photo-1526498460520-4c246339dccb?auto=format&fit=crop&w=1200&q=80','2026-05-15T09:00:00',4,'D9E6187F-9095-5DB4-82BE-7AFE3F59AE05','3CC448FF-ED2D-583B-868E-4589CB74C1A1');
    INSERT INTO [Courses] ([Id],[Name],[Description],[Price],[Rating],[ImagePath],[CreatedAt],[Level],[CategoryId],[InstructorId]) VALUES ('923A305E-868C-522D-99B3-EB7E0A208056',N'UX Research Fundamentals',N'Plan and run user interviews, usability tests and surveys, then turn findings into clear product decisions.',39.99,4.7,N'https://images.unsplash.com/photo-1559028012-481c04fa702d?auto=format&fit=crop&w=1200&q=80','2026-05-28T09:00:00',2,'7E40F49C-F418-5628-89D3-31EDC64DBB3F','DCDD1E10-A712-5665-A4BE-E7522666C688');
    INSERT INTO [Courses] ([Id],[Name],[Description],[Price],[Rating],[ImagePath],[CreatedAt],[Level],[CategoryId],[InstructorId]) VALUES ('57E85ED7-7DEB-5C45-99C2-0887D3F605FF',N'Figma for UI Design: Zero to Pro',N'Design polished interfaces in Figma using auto layout, components, variants and variables, and hand off clean files to developers.',44.99,4.9,N'https://images.unsplash.com/photo-1561070791-2526d30994b5?auto=format&fit=crop&w=1200&q=80','2026-06-10T09:00:00',1,'7E40F49C-F418-5628-89D3-31EDC64DBB3F','B297CFAD-1E59-5BB8-A005-CD70CCAFBB49');
    INSERT INTO [Courses] ([Id],[Name],[Description],[Price],[Rating],[ImagePath],[CreatedAt],[Level],[CategoryId],[InstructorId]) VALUES ('03744889-B6F3-5B14-8D73-FD73D2645EAE',N'Design Systems that Scale',N'Create and maintain a design system: tokens, component libraries, documentation and collaboration between design and engineering.',64.99,4.6,N'https://images.unsplash.com/photo-1586717791821-3f44a563fa4c?auto=format&fit=crop&w=1200&q=80','2026-06-23T09:00:00',4,'7E40F49C-F418-5628-89D3-31EDC64DBB3F','B297CFAD-1E59-5BB8-A005-CD70CCAFBB49');
    INSERT INTO [Courses] ([Id],[Name],[Description],[Price],[Rating],[ImagePath],[CreatedAt],[Level],[CategoryId],[InstructorId]) VALUES ('02CA234C-39E1-5D92-A927-A23DB7E45977',N'Accessible Web Design',N'Design interfaces everyone can use. Learn WCAG, colour contrast, keyboard and screen reader support, and inclusive patterns.',34.99,4.8,N'https://images.unsplash.com/photo-1558655146-9f40138edfeb?auto=format&fit=crop&w=1200&q=80','2026-07-06T09:00:00',3,'7E40F49C-F418-5628-89D3-31EDC64DBB3F','DCDD1E10-A712-5665-A4BE-E7522666C688');
    INSERT INTO [Courses] ([Id],[Name],[Description],[Price],[Rating],[ImagePath],[CreatedAt],[Level],[CategoryId],[InstructorId]) VALUES ('DEDBDAC4-A63F-5BAE-A23E-1C06C5AD9922',N'Python for Data Analysis',N'Analyse real datasets with Python, pandas and Matplotlib. Clean, transform and visualise data to answer business questions.',49.99,4.8,N'https://images.unsplash.com/photo-1526379095098-d400fd0bf935?auto=format&fit=crop&w=1200&q=80','2026-07-19T09:00:00',2,'02C4F855-8A00-545E-BDE2-6EB54A507039','93213B6C-2F79-54F7-BF63-263D18DEC510');
    INSERT INTO [Courses] ([Id],[Name],[Description],[Price],[Rating],[ImagePath],[CreatedAt],[Level],[CategoryId],[InstructorId]) VALUES ('B0E4BAEF-EABD-561E-869C-A8824051D183',N'Machine Learning with scikit-learn',N'Build, evaluate and tune machine learning models for classification and regression, and learn how to avoid common pitfalls.',69.99,4.6,N'https://images.unsplash.com/photo-1555949963-aa79dcee981c?auto=format&fit=crop&w=1200&q=80','2026-08-01T09:00:00',3,'02C4F855-8A00-545E-BDE2-6EB54A507039','93213B6C-2F79-54F7-BF63-263D18DEC510');
    INSERT INTO [Courses] ([Id],[Name],[Description],[Price],[Rating],[ImagePath],[CreatedAt],[Level],[CategoryId],[InstructorId]) VALUES ('EB23D19B-21E8-5FE7-9D4C-1D8415A61EAE',N'Building Apps with Large Language Models',N'Integrate LLMs into real products: prompting, retrieval-augmented generation, tool use, evaluation and cost control.',79.99,4.7,N'https://images.unsplash.com/photo-1677442136019-21780ecad995?auto=format&fit=crop&w=1200&q=80','2026-08-14T09:00:00',3,'02C4F855-8A00-545E-BDE2-6EB54A507039','3CC448FF-ED2D-583B-868E-4589CB74C1A1');
    INSERT INTO [Courses] ([Id],[Name],[Description],[Price],[Rating],[ImagePath],[CreatedAt],[Level],[CategoryId],[InstructorId]) VALUES ('47E80225-32B9-592B-84D9-18F0D5F3462A',N'Data Visualization Essentials',N'Choose the right chart, design clear dashboards and tell convincing stories with data.',29.99,4.5,N'https://images.unsplash.com/photo-1460925895917-afdab827c52f?auto=format&fit=crop&w=1200&q=80','2026-08-27T09:00:00',1,'02C4F855-8A00-545E-BDE2-6EB54A507039','93213B6C-2F79-54F7-BF63-263D18DEC510');
    INSERT INTO [Courses] ([Id],[Name],[Description],[Price],[Rating],[ImagePath],[CreatedAt],[Level],[CategoryId],[InstructorId]) VALUES ('262655D6-8DA1-54C8-8B4D-6C7691AD832D',N'Docker and Kubernetes for Developers',N'Containerise applications with Docker and run them on Kubernetes: deployments, services, config, scaling and troubleshooting.',64.99,4.8,N'https://images.unsplash.com/photo-1605745341112-85968b19335b?auto=format&fit=crop&w=1200&q=80','2026-09-09T09:00:00',3,'BBFC98C1-825E-55B9-9562-E05B2E093D8A','DAF76995-D3DF-566E-BB01-A1B2C0092D9E');
    INSERT INTO [Courses] ([Id],[Name],[Description],[Price],[Rating],[ImagePath],[CreatedAt],[Level],[CategoryId],[InstructorId]) VALUES ('87158AAA-18E6-52B2-AB56-AD0A9A7A5811',N'CI/CD with GitHub Actions',N'Automate builds, tests and deployments with GitHub Actions, from your first workflow to multi-environment release pipelines.',39.99,4.7,N'https://images.unsplash.com/photo-1618401471353-b98afee0b2eb?auto=format&fit=crop&w=1200&q=80','2026-09-22T09:00:00',2,'BBFC98C1-825E-55B9-9562-E05B2E093D8A','DAF76995-D3DF-566E-BB01-A1B2C0092D9E');
    INSERT INTO [Courses] ([Id],[Name],[Description],[Price],[Rating],[ImagePath],[CreatedAt],[Level],[CategoryId],[InstructorId]) VALUES ('3855DF9B-BD35-52A1-9430-A436B7EEED64',N'Microsoft Azure Fundamentals',N'Understand core Azure services for compute, storage, networking and identity, and deploy a web app to the cloud.',54.99,4.5,N'https://images.unsplash.com/photo-1451187580459-43490279c0fa?auto=format&fit=crop&w=1200&q=80','2026-10-05T09:00:00',1,'BBFC98C1-825E-55B9-9562-E05B2E093D8A','DAF76995-D3DF-566E-BB01-A1B2C0092D9E');
    INSERT INTO [Courses] ([Id],[Name],[Description],[Price],[Rating],[ImagePath],[CreatedAt],[Level],[CategoryId],[InstructorId]) VALUES ('02E87491-5A90-58B6-A922-10703110A22E',N'Linux Command Line for Developers',N'Get productive in the terminal: files, processes, permissions, shell scripting and the tools developers use every day.',24.99,4.6,N'https://images.unsplash.com/photo-1629654297299-c8506221ca97?auto=format&fit=crop&w=1200&q=80','2026-10-18T09:00:00',2,'BBFC98C1-825E-55B9-9562-E05B2E093D8A','12F67F22-6FB1-548A-9A95-87448EB33B33');
    INSERT INTO [Courses] ([Id],[Name],[Description],[Price],[Rating],[ImagePath],[CreatedAt],[Level],[CategoryId],[InstructorId]) VALUES ('AFEE8014-88D4-50E4-85CB-178CA1879D7D',N'Web Animation with CSS and JavaScript',N'Add purposeful motion to interfaces: transitions, keyframes, easing, performance and respecting reduced-motion preferences.',39.99,4.4,N'https://images.unsplash.com/photo-1550439062-609e1531270e?auto=format&fit=crop&w=1200&q=80','2026-10-31T09:00:00',3,'CA734EFE-72AA-5D4A-92A4-E5442CF60E04','B297CFAD-1E59-5BB8-A005-CD70CCAFBB49');
END;
GO

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261211235609_ResetDemoCatalog'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261211235609_ResetDemoCatalog', N'8.0.0');
END;
GO

COMMIT;
GO

