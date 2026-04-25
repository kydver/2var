USE [master]
GO
/****** Object:  Database [user01]    Script Date: 25.04.2026 9:21:01 ******/
CREATE DATABASE [user01]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'user01', FILENAME = N'/var/opt/mssql/data/user01.mdf' , SIZE = 8192KB , MAXSIZE = UNLIMITED, FILEGROWTH = 65536KB )
 LOG ON 
( NAME = N'user01_log', FILENAME = N'/var/opt/mssql/data/user01_log.ldf' , SIZE = 8192KB , MAXSIZE = 2048GB , FILEGROWTH = 65536KB )
 WITH CATALOG_COLLATION = DATABASE_DEFAULT
GO
ALTER DATABASE [user01] SET COMPATIBILITY_LEVEL = 150
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [user01].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [user01] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [user01] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [user01] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [user01] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [user01] SET ARITHABORT OFF 
GO
ALTER DATABASE [user01] SET AUTO_CLOSE ON 
GO
ALTER DATABASE [user01] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [user01] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [user01] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [user01] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [user01] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [user01] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [user01] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [user01] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [user01] SET  ENABLE_BROKER 
GO
ALTER DATABASE [user01] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [user01] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [user01] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [user01] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [user01] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [user01] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [user01] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [user01] SET RECOVERY FULL 
GO
ALTER DATABASE [user01] SET  MULTI_USER 
GO
ALTER DATABASE [user01] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [user01] SET DB_CHAINING OFF 
GO
ALTER DATABASE [user01] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [user01] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [user01] SET DELAYED_DURABILITY = DISABLED 
GO
ALTER DATABASE [user01] SET ACCELERATED_DATABASE_RECOVERY = OFF  
GO
ALTER DATABASE [user01] SET QUERY_STORE = OFF
GO
USE [user01]
GO
/****** Object:  User [user01]    Script Date: 25.04.2026 9:21:01 ******/
CREATE USER [user01] FOR LOGIN [user01] WITH DEFAULT_SCHEMA=[dbo]
GO
ALTER ROLE [db_owner] ADD MEMBER [user01]
GO
ALTER ROLE [db_backupoperator] ADD MEMBER [user01]
GO
ALTER ROLE [db_datareader] ADD MEMBER [user01]
GO
ALTER ROLE [db_datawriter] ADD MEMBER [user01]
GO
/****** Object:  Table [dbo].[Klientu]    Script Date: 25.04.2026 9:21:01 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Klientu](
	[clientID] [int] NOT NULL,
	[fio] [nvarchar](50) NOT NULL,
	[telefon] [bigint] NOT NULL,
 CONSTRAINT [PK_Klientu] PRIMARY KEY CLUSTERED 
(
	[clientID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Kommentarii]    Script Date: 25.04.2026 9:21:01 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Kommentarii](
	[commentID] [int] NOT NULL,
	[Soobschenie] [nvarchar](150) NOT NULL,
	[IdZaiavki] [int] NOT NULL,
 CONSTRAINT [PK_Kommentarii] PRIMARY KEY CLUSTERED 
(
	[commentID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Polsovatelu]    Script Date: 25.04.2026 9:21:01 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Polsovatelu](
	[IDPolsovatela] [int] NOT NULL,
	[fio] [nvarchar](50) NOT NULL,
	[Telefon] [bigint] NOT NULL,
	[Login] [nvarchar](20) NOT NULL,
	[Parol] [nvarchar](20) NOT NULL,
 CONSTRAINT [PK_Polsovatelu] PRIMARY KEY CLUSTERED 
(
	[IDPolsovatela] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Proizvoditeli]    Script Date: 25.04.2026 9:21:01 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Proizvoditeli](
	[IdProizvoditela] [int] NOT NULL,
	[Nazvanie] [nvarchar](50) NOT NULL,
 CONSTRAINT [PK_Proizvoditeli] PRIMARY KEY CLUSTERED 
(
	[IdProizvoditela] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Roli]    Script Date: 25.04.2026 9:21:01 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Roli](
	[IdRoli] [int] NOT NULL,
	[Nazvanie] [nvarchar](50) NOT NULL,
 CONSTRAINT [PK_Roli] PRIMARY KEY CLUSTERED 
(
	[IdRoli] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[RoliPolsovateli]    Script Date: 25.04.2026 9:21:01 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[RoliPolsovateli](
	[IDPolsovatela] [int] NOT NULL,
	[IdRoli] [int] NOT NULL,
 CONSTRAINT [PK_RoliPolsovateli] PRIMARY KEY CLUSTERED 
(
	[IDPolsovatela] ASC,
	[IdRoli] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Statusu]    Script Date: 25.04.2026 9:21:01 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Statusu](
	[IdStatusa] [int] NOT NULL,
	[Nazvanie] [nvarchar](50) NOT NULL,
 CONSTRAINT [PK_Statusu] PRIMARY KEY CLUSTERED 
(
	[IdStatusa] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Texnika]    Script Date: 25.04.2026 9:21:01 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Texnika](
	[IdTexniki] [int] NOT NULL,
	[IdTipaTexniki] [int] NOT NULL,
	[Nazvanie] [nvarchar](50) NOT NULL,
	[IdProizvoditela] [int] NOT NULL,
	[IdTsveta] [int] NOT NULL,
 CONSTRAINT [PK_Texnika] PRIMARY KEY CLUSTERED 
(
	[IdTexniki] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[TipTexniki]    Script Date: 25.04.2026 9:21:01 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[TipTexniki](
	[IdTipaTexniki] [int] NOT NULL,
	[Nazvanie] [nvarchar](50) NOT NULL,
 CONSTRAINT [PK_TipTexniki] PRIMARY KEY CLUSTERED 
(
	[IdTipaTexniki] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Tsveta]    Script Date: 25.04.2026 9:21:01 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Tsveta](
	[IdTsveta] [int] NOT NULL,
	[Nazvanie] [nvarchar](50) NOT NULL,
 CONSTRAINT [PK_Tsveta] PRIMARY KEY CLUSTERED 
(
	[IdTsveta] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Zayiavki]    Script Date: 25.04.2026 9:21:01 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Zayiavki](
	[IdZaiavki] [int] IDENTITY(1,1) NOT NULL,
	[DataNachala] [date] NOT NULL,
	[IdTexniki] [int] NOT NULL,
	[OpisanieProblemu] [nvarchar](150) NOT NULL,
	[IdStatusa] [int] NOT NULL,
	[DataOkonchania] [date] NULL,
	[Zapchasti] [nvarchar](150) NULL,
	[IdMastera] [int] NULL,
	[clientID] [int] NOT NULL,
 CONSTRAINT [PK_Zayiavki] PRIMARY KEY CLUSTERED 
(
	[IdZaiavki] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
INSERT [dbo].[Klientu] ([clientID], [fio], [telefon]) VALUES (1, N'Борисова Ксения Дмитриевна', 89210563128)
GO
INSERT [dbo].[Klientu] ([clientID], [fio], [telefon]) VALUES (2, N'Хусаенова Есения Данисовна', 89210565477)
GO
INSERT [dbo].[Klientu] ([clientID], [fio], [telefon]) VALUES (3, N'Кузнецова Альбина Игоревна', 89218793124)
GO
INSERT [dbo].[Klientu] ([clientID], [fio], [telefon]) VALUES (4, N'Иванов Иван Иванович', 89210534345)
GO
INSERT [dbo].[Klientu] ([clientID], [fio], [telefon]) VALUES (5, N'Смирнова Василиса Владимировна', 89210356788)
GO
INSERT [dbo].[Klientu] ([clientID], [fio], [telefon]) VALUES (6, N'Петров Дмитрий Михайлович', 89210563128)
GO
INSERT [dbo].[Klientu] ([clientID], [fio], [telefon]) VALUES (7, N'Котова Елена Павловна', 89210565477)
GO
INSERT [dbo].[Klientu] ([clientID], [fio], [telefon]) VALUES (8, N'Миронова Екатерина Денисовна', 89218793124)
GO
INSERT [dbo].[Klientu] ([clientID], [fio], [telefon]) VALUES (9, N'Иванова Ивана Ивановна', 89210534345)
GO
INSERT [dbo].[Klientu] ([clientID], [fio], [telefon]) VALUES (10, N'Владимиров Павел Олегович', 89210356788)
GO
INSERT [dbo].[Kommentarii] ([commentID], [Soobschenie], [IdZaiavki]) VALUES (1, N'Интересная поломка', 1)
GO
INSERT [dbo].[Kommentarii] ([commentID], [Soobschenie], [IdZaiavki]) VALUES (2, N'Очень странно, будем разбираться!', 2)
GO
INSERT [dbo].[Kommentarii] ([commentID], [Soobschenie], [IdZaiavki]) VALUES (3, N'Скорее всего потребуется мотор обдува!', 7)
GO
INSERT [dbo].[Kommentarii] ([commentID], [Soobschenie], [IdZaiavki]) VALUES (4, N'Интересная поломка', 1)
GO
INSERT [dbo].[Kommentarii] ([commentID], [Soobschenie], [IdZaiavki]) VALUES (5, N'Очень странно, будем разбираться!', 6)
GO
INSERT [dbo].[Polsovatelu] ([IDPolsovatela], [fio], [Telefon], [Login], [Parol]) VALUES (1, N'Трубин Никита Юрьевич', 89210563128, N'kasoo', N'root')
GO
INSERT [dbo].[Polsovatelu] ([IDPolsovatela], [fio], [Telefon], [Login], [Parol]) VALUES (2, N'Мурашов Андрей Юрьевич', 89535078985, N'murashov123', N'qwerty')
GO
INSERT [dbo].[Polsovatelu] ([IDPolsovatela], [fio], [Telefon], [Login], [Parol]) VALUES (3, N'Степанов Андрей Викторович', 89210673849, N'test1', N'test1')
GO
INSERT [dbo].[Polsovatelu] ([IDPolsovatela], [fio], [Telefon], [Login], [Parol]) VALUES (4, N'Перина Анастасия Денисовна', 89990563748, N'perinaAD', N'250519')
GO
INSERT [dbo].[Polsovatelu] ([IDPolsovatela], [fio], [Telefon], [Login], [Parol]) VALUES (5, N'Мажитова Ксения Сергеевна', 89994563847, N'krutiha1234567', N'1234567890')
GO
INSERT [dbo].[Polsovatelu] ([IDPolsovatela], [fio], [Telefon], [Login], [Parol]) VALUES (6, N'Семенова Ясмина Марковна', 89994563847, N'login1', N'pass1')
GO
INSERT [dbo].[Polsovatelu] ([IDPolsovatela], [fio], [Telefon], [Login], [Parol]) VALUES (7, N'Баранова Эмилия Марковна', 89994563841, N'login2', N'pass2')
GO
INSERT [dbo].[Polsovatelu] ([IDPolsovatela], [fio], [Telefon], [Login], [Parol]) VALUES (8, N'Егорова Алиса Платоновна', 89994563842, N'login3', N'pass3')
GO
INSERT [dbo].[Polsovatelu] ([IDPolsovatela], [fio], [Telefon], [Login], [Parol]) VALUES (9, N'Титов Максим Иванович', 89994563843, N'login4', N'pass4')
GO
INSERT [dbo].[Polsovatelu] ([IDPolsovatela], [fio], [Telefon], [Login], [Parol]) VALUES (10, N'Иванов Марк Максимович', 89994563844, N'login5', N'pass5')
GO
INSERT [dbo].[Proizvoditeli] ([IdProizvoditela], [Nazvanie]) VALUES (1, N'Ладомир')
GO
INSERT [dbo].[Proizvoditeli] ([IdProizvoditela], [Nazvanie]) VALUES (2, N'Redmond')
GO
INSERT [dbo].[Proizvoditeli] ([IdProizvoditela], [Nazvanie]) VALUES (3, N'Indesit')
GO
INSERT [dbo].[Proizvoditeli] ([IdProizvoditela], [Nazvanie]) VALUES (4, N'DEXP')
GO
INSERT [dbo].[Roli] ([IdRoli], [Nazvanie]) VALUES (1, N'Менеджер')
GO
INSERT [dbo].[Roli] ([IdRoli], [Nazvanie]) VALUES (2, N'Мастер')
GO
INSERT [dbo].[Roli] ([IdRoli], [Nazvanie]) VALUES (3, N'Оператор')
GO
INSERT [dbo].[Roli] ([IdRoli], [Nazvanie]) VALUES (4, N'Заказчик')
GO
INSERT [dbo].[RoliPolsovateli] ([IDPolsovatela], [IdRoli]) VALUES (1, 1)
GO
INSERT [dbo].[RoliPolsovateli] ([IDPolsovatela], [IdRoli]) VALUES (2, 2)
GO
INSERT [dbo].[RoliPolsovateli] ([IDPolsovatela], [IdRoli]) VALUES (3, 2)
GO
INSERT [dbo].[RoliPolsovateli] ([IDPolsovatela], [IdRoli]) VALUES (4, 3)
GO
INSERT [dbo].[RoliPolsovateli] ([IDPolsovatela], [IdRoli]) VALUES (5, 3)
GO
INSERT [dbo].[RoliPolsovateli] ([IDPolsovatela], [IdRoli]) VALUES (6, 2)
GO
INSERT [dbo].[RoliPolsovateli] ([IDPolsovatela], [IdRoli]) VALUES (7, 4)
GO
INSERT [dbo].[RoliPolsovateli] ([IDPolsovatela], [IdRoli]) VALUES (8, 4)
GO
INSERT [dbo].[RoliPolsovateli] ([IDPolsovatela], [IdRoli]) VALUES (9, 4)
GO
INSERT [dbo].[RoliPolsovateli] ([IDPolsovatela], [IdRoli]) VALUES (10, 2)
GO
INSERT [dbo].[Statusu] ([IdStatusa], [Nazvanie]) VALUES (1, N'Новая заявка')
GO
INSERT [dbo].[Statusu] ([IdStatusa], [Nazvanie]) VALUES (2, N'В процессе ремонта')
GO
INSERT [dbo].[Statusu] ([IdStatusa], [Nazvanie]) VALUES (3, N'Готова к выдаче')
GO
INSERT [dbo].[Texnika] ([IdTexniki], [IdTipaTexniki], [Nazvanie], [IdProizvoditela], [IdTsveta]) VALUES (1, 1, N'ТА112', 1, 1)
GO
INSERT [dbo].[Texnika] ([IdTexniki], [IdTipaTexniki], [Nazvanie], [IdProizvoditela], [IdTsveta]) VALUES (2, 2, N'RT-437', 2, 2)
GO
INSERT [dbo].[Texnika] ([IdTexniki], [IdTipaTexniki], [Nazvanie], [IdProizvoditela], [IdTsveta]) VALUES (3, 3, N'DS 316 W', 3, 1)
GO
INSERT [dbo].[Texnika] ([IdTexniki], [IdTipaTexniki], [Nazvanie], [IdProizvoditela], [IdTsveta]) VALUES (4, 4, N'WM-F610NTMA/WW', 4, 1)
GO
INSERT [dbo].[Texnika] ([IdTexniki], [IdTipaTexniki], [Nazvanie], [IdProizvoditela], [IdTsveta]) VALUES (5, 5, N'RMC-M95', 2, 2)
GO
INSERT [dbo].[Texnika] ([IdTexniki], [IdTipaTexniki], [Nazvanie], [IdProizvoditela], [IdTsveta]) VALUES (6, 1, N'ТА113', 1, 2)
GO
INSERT [dbo].[Texnika] ([IdTexniki], [IdTipaTexniki], [Nazvanie], [IdProizvoditela], [IdTsveta]) VALUES (7, 3, N'DS 314 W', 3, 3)
GO
INSERT [dbo].[TipTexniki] ([IdTipaTexniki], [Nazvanie]) VALUES (1, N'Фен')
GO
INSERT [dbo].[TipTexniki] ([IdTipaTexniki], [Nazvanie]) VALUES (2, N'Тостер')
GO
INSERT [dbo].[TipTexniki] ([IdTipaTexniki], [Nazvanie]) VALUES (3, N'Холодильник')
GO
INSERT [dbo].[TipTexniki] ([IdTipaTexniki], [Nazvanie]) VALUES (4, N'Стиральная машина')
GO
INSERT [dbo].[TipTexniki] ([IdTipaTexniki], [Nazvanie]) VALUES (5, N'Мультиварка')
GO
INSERT [dbo].[Tsveta] ([IdTsveta], [Nazvanie]) VALUES (1, N'белый')
GO
INSERT [dbo].[Tsveta] ([IdTsveta], [Nazvanie]) VALUES (2, N'черный')
GO
INSERT [dbo].[Tsveta] ([IdTsveta], [Nazvanie]) VALUES (3, N'серый')
GO
SET IDENTITY_INSERT [dbo].[Zayiavki] ON 
GO
INSERT [dbo].[Zayiavki] ([IdZaiavki], [DataNachala], [IdTexniki], [OpisanieProblemu], [IdStatusa], [DataOkonchania], [Zapchasti], [IdMastera], [clientID]) VALUES (1, CAST(N'2023-06-06' AS Date), 1, N'Перестал работать', 2, NULL, N'', 2, 7)
GO
INSERT [dbo].[Zayiavki] ([IdZaiavki], [DataNachala], [IdTexniki], [OpisanieProblemu], [IdStatusa], [DataOkonchania], [Zapchasti], [IdMastera], [clientID]) VALUES (2, CAST(N'2023-05-05' AS Date), 2, N'Перестал работать', 2, NULL, N'', 3, 7)
GO
INSERT [dbo].[Zayiavki] ([IdZaiavki], [DataNachala], [IdTexniki], [OpisanieProblemu], [IdStatusa], [DataOkonchania], [Zapchasti], [IdMastera], [clientID]) VALUES (3, CAST(N'2022-07-07' AS Date), 3, N'Не морозит одна из камер холодильника', 3, CAST(N'2023-01-01' AS Date), N'', 2, 8)
GO
INSERT [dbo].[Zayiavki] ([IdZaiavki], [DataNachala], [IdTexniki], [OpisanieProblemu], [IdStatusa], [DataOkonchania], [Zapchasti], [IdMastera], [clientID]) VALUES (4, CAST(N'2023-08-02' AS Date), 4, N'Перестали работать многие режимы стирки', 1, NULL, N'', NULL, 8)
GO
INSERT [dbo].[Zayiavki] ([IdZaiavki], [DataNachala], [IdTexniki], [OpisanieProblemu], [IdStatusa], [DataOkonchania], [Zapchasti], [IdMastera], [clientID]) VALUES (5, CAST(N'2023-08-02' AS Date), 5, N'Перестала включаться', 1, NULL, N'', NULL, 9)
GO
INSERT [dbo].[Zayiavki] ([IdZaiavki], [DataNachala], [IdTexniki], [OpisanieProblemu], [IdStatusa], [DataOkonchania], [Zapchasti], [IdMastera], [clientID]) VALUES (6, CAST(N'2023-08-02' AS Date), 6, N'Перестал работать', 3, CAST(N'2023-08-03' AS Date), N'', 2, 7)
GO
INSERT [dbo].[Zayiavki] ([IdZaiavki], [DataNachala], [IdTexniki], [OpisanieProblemu], [IdStatusa], [DataOkonchania], [Zapchasti], [IdMastera], [clientID]) VALUES (7, CAST(N'2023-07-09' AS Date), 7, N'Гудит, но не замораживает', 3, CAST(N'2023-08-03' AS Date), N'Мотор обдува морозильной камеры холодильника', 2, 8)
GO
SET IDENTITY_INSERT [dbo].[Zayiavki] OFF
GO
ALTER TABLE [dbo].[Kommentarii]  WITH CHECK ADD  CONSTRAINT [FK_Kommentarii_Zayiavki] FOREIGN KEY([IdZaiavki])
REFERENCES [dbo].[Zayiavki] ([IdZaiavki])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[Kommentarii] CHECK CONSTRAINT [FK_Kommentarii_Zayiavki]
GO
ALTER TABLE [dbo].[RoliPolsovateli]  WITH CHECK ADD  CONSTRAINT [FK_RoliPolsovateli_Polsovatelu] FOREIGN KEY([IDPolsovatela])
REFERENCES [dbo].[Polsovatelu] ([IDPolsovatela])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[RoliPolsovateli] CHECK CONSTRAINT [FK_RoliPolsovateli_Polsovatelu]
GO
ALTER TABLE [dbo].[RoliPolsovateli]  WITH CHECK ADD  CONSTRAINT [FK_RoliPolsovateli_Roli] FOREIGN KEY([IdRoli])
REFERENCES [dbo].[Roli] ([IdRoli])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[RoliPolsovateli] CHECK CONSTRAINT [FK_RoliPolsovateli_Roli]
GO
ALTER TABLE [dbo].[Texnika]  WITH CHECK ADD  CONSTRAINT [FK_Texnika_Proizvoditeli] FOREIGN KEY([IdProizvoditela])
REFERENCES [dbo].[Proizvoditeli] ([IdProizvoditela])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[Texnika] CHECK CONSTRAINT [FK_Texnika_Proizvoditeli]
GO
ALTER TABLE [dbo].[Texnika]  WITH CHECK ADD  CONSTRAINT [FK_Texnika_TipTexniki] FOREIGN KEY([IdTipaTexniki])
REFERENCES [dbo].[TipTexniki] ([IdTipaTexniki])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[Texnika] CHECK CONSTRAINT [FK_Texnika_TipTexniki]
GO
ALTER TABLE [dbo].[Texnika]  WITH CHECK ADD  CONSTRAINT [FK_Texnika_Tsveta] FOREIGN KEY([IdTsveta])
REFERENCES [dbo].[Tsveta] ([IdTsveta])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[Texnika] CHECK CONSTRAINT [FK_Texnika_Tsveta]
GO
ALTER TABLE [dbo].[Zayiavki]  WITH CHECK ADD  CONSTRAINT [FK_Zayiavki_Klientu] FOREIGN KEY([clientID])
REFERENCES [dbo].[Klientu] ([clientID])
ON UPDATE CASCADE
GO
ALTER TABLE [dbo].[Zayiavki] CHECK CONSTRAINT [FK_Zayiavki_Klientu]
GO
ALTER TABLE [dbo].[Zayiavki]  WITH CHECK ADD  CONSTRAINT [FK_Zayiavki_Polsovatelu] FOREIGN KEY([IdMastera])
REFERENCES [dbo].[Polsovatelu] ([IDPolsovatela])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[Zayiavki] CHECK CONSTRAINT [FK_Zayiavki_Polsovatelu]
GO
ALTER TABLE [dbo].[Zayiavki]  WITH CHECK ADD  CONSTRAINT [FK_Zayiavki_Statusu] FOREIGN KEY([IdStatusa])
REFERENCES [dbo].[Statusu] ([IdStatusa])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[Zayiavki] CHECK CONSTRAINT [FK_Zayiavki_Statusu]
GO
ALTER TABLE [dbo].[Zayiavki]  WITH CHECK ADD  CONSTRAINT [FK_Zayiavki_Texnika] FOREIGN KEY([IdTexniki])
REFERENCES [dbo].[Texnika] ([IdTexniki])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[Zayiavki] CHECK CONSTRAINT [FK_Zayiavki_Texnika]
GO
USE [master]
GO
ALTER DATABASE [user01] SET  READ_WRITE 
GO
