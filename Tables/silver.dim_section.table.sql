USE [Market]
GO

/****** Object:  Table [silver].[dim_section]    Script Date: 15/12/2026 02:04:24 م ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [silver].[dim_section](
	[classes] [smallint] NOT NULL,
	[section] [smallint] NOT NULL,
	[arabic_name] [varchar](50) NOT NULL,
	[english_name] [varchar](50) NOT NULL
) ON [PRIMARY]
GO


