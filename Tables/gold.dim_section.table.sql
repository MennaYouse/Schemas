USE [Market]
GO

/****** Object:  Table [gold].[dim_section]    Script Date: 15/12/2026 02:05:13 م ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [gold].[dim_section](
	[classes] [smallint] NOT NULL,
	[section] [smallint] NOT NULL,
	[arabic_name] [varchar](50) NOT NULL,
	[english_name] [varchar](50) NOT NULL,
	[last_update] [datetime] NOT NULL,
 CONSTRAINT [PK_dim_section] PRIMARY KEY CLUSTERED 
(
	[classes] ASC,
	[section] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO


