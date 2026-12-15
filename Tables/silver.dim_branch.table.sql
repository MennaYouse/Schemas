USE [Market]
GO

/****** Object:  Table [silver].[dim_branch]    Script Date: 15/12/2026 11:14:57 ص ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [silver].[dim_branch](
	[branch] [int] NOT NULL,
	[branchtype] [smallint] NOT NULL,
	[arabic_name] [char](50) NOT NULL,
	[english_name] [char](50) NOT NULL,
 CONSTRAINT [PK_dim_branch] PRIMARY KEY CLUSTERED 
(
	[branch] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO


