Create Table [Users]
(
	[UserId] [int] PRIMARY KEY IDENTITY(1,1) NOT NULL,
	[Name] [varchar](50) Null,
	[Username] [varchar](50) null Unique,
	[Mobile] [varchar](50) null,
	[Email] [varchar] (50) null unique,
	[Address] [varchar](max) null,
	[PostCode] [varchar] (50) null,
	[Password] [varchar] (50) null,
	[ImageUrl] [varchar](max) null,
	[CreatedDate] [datetime] null
);

Create Table [Contact]
(
	[ContactId] [int] PRIMARY KEY IDENTITY(1,1) not null,
	[Name] [varchar] (50) null,
	[Email] [varchar] (50) null,
	[Subject] [varchar] (200) null,
	[Message] [varchar] (max) null,
	[CreatedDate] [datetime] null
);

Create Table [Categories]
(
	[CategoryId] [int] PRIMARY KEY IDENTITY (1,1) not null,
	[Name] [varchar] (50) Null,
	[ImageUrl] [varchar] (max) null,
	[isActive] [bit] null,
	[CreatedDate] [datetime] null,
);

Create Table [Products]
(
	[ProductId] [int] Primary Key Identity(1,1) not null,
	[Name] [varchar] (50) null,
	[Description][varchar](max) null,
	[Price] [decimal](18,2) null,
	[Quantity] [int] null,
	[ImageUrl] [varchar] (max) null,
	[CategoryId] [int] null, --FK
	[isActive][bit] null,
	[CreatedDate][datetime] null
);

Create Table [Carts]
(
	[CartId] [int] Primary key identity (1,1) not null,
	[ProductId] [int] null, --FK
	[Quantity] [int] null,
	[UserId] [int] null, --FK
);

Create Table [Orders]
(
	[OrderDetailsId] [int] Primary Key Identity(1,1) not null,
	[OrderNo][varchar](max) null,
	[ProductId] [int] Null, --FK
	[Qunatity] [int] null,
	[UserId] [int] null, --FK
	[Status] [varchar] (50) null,
	[PaymentId] [int] null, --FK
	[OrderDate][datetime] null
);

Create Table [Payment]
(
	[PaymentId] [int] Primary Key Identity(1,1) not null,
	[Name] [varchar] (50) null,
	[CardNo] [varchar] (50) null,
	[ExpiryDate] [varchar] (50) null,
	[CvvNo] [int] null,
	[Address][varchar](max) null,
	[PaymentMode][varchar](50) null
);