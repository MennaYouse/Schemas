USE [Market]
GO

/****** Object:  Table [gold].[dim_branch]    Script Date: 15/12/2026 01:24:32 م ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [gold].[dim_branch](
	[branch] [int] NOT NULL,
	[branchtype] [smallint] NOT NULL,
	[arabic_name] [char](50) NOT NULL,
	[english_name] [char](50) NOT NULL,
	[last_update] [datetime] NOT NULL,
 CONSTRAINT [PK_dim_branch_1] PRIMARY KEY CLUSTERED 
(
	[branch] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO


