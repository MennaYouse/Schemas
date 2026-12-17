USE [Market]
GO

/****** Object:  Table [gold].[dim_doctype]    Script Date: 17/12/2026 12:44:14 م ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [gold].[dim_doctype](
	[systemcode] [smallint] NOT NULL,
	[doctype] [smallint] NOT NULL,
	[arabic_name] [varchar](50) NOT NULL,
	[english_name] [varchar](50) NOT NULL,
	[last_update] [datetime] NOT NULL,
 CONSTRAINT [PK_dim_doctype] PRIMARY KEY CLUSTERED 
(
	[systemcode] ASC,
	[doctype] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO


