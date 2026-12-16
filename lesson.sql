/*
Example lesson stub
*/

SELECT
	*
FROM
	PatientStay ps ;

DROP TABLE IF EXISTS #MyPatientStay;

CREATE TABLE #MyPatientStay(
	[PatientId] [int] NOT NULL,
	[AdmittedDate] [date] NOT NULL,
	[Hospital] [varchar](50) NOT NULL,
	[Ward] [varchar](50) NOT NULL,
	[Tariff] [float] NOT NULL,
	[Ethnicity] [varchar](50) NULL,
	[DischargeDate] [date] NULL
) ON [PRIMARY]
GO

select * from #MyPatientStay


ALTER TABLE #MyPatientStay ADD  CONSTRAINT [PK_PatientStay] PRIMARY KEY CLUSTERED 
(
	[PatientId] ASC
)

INSERT INTO #MyPatientStay (
	[PatientId],
	[AdmittedDate],
	[Hospital],
	[Ward],
	[Tariff],
	[Ethnicity],
	[DischargeDate]
)
SELECT
	[PatientId],
	[AdmittedDate],
	[Hospital],
	[Ward],
	[Tariff],
	[Ethnicity],
	[DischargeDate]
FROM PatientStay
WHERE [Hospital] = 'Kingston';

CREATE INDEX [IX_MyPatientStay_Ward]
ON #MyPatientStay ([Ward]);

-- Show the table's columns, indexes, and constraints.
EXEC tempdb..sp_help '#MyPatientStay';

select * from #MyPatientStay
where ward = 'Dermatology'



                                                                                               