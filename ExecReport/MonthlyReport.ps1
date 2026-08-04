$connString = "Server=ExampleSqlServer;Integrated Security=True;"
$conn = New-Object System.Data.SqlClient.SqlConnection($connString)
$conn.Open()

# Example query. 
$query = @"
WITH RankedSales AS (
    SELECT 
        c.CustomerID,
        c.CustomerName,
        p.ProductName,
        s.SaleDate,
        s.SaleAmount,
        ROW_NUMBER() OVER (
            PARTITION BY c.CustomerID 
            ORDER BY s.SaleDate DESC
        ) AS RowRank
    FROM 
        Customers c
    INNER JOIN 
        Sales s ON c.CustomerID = s.CustomerID
    INNER JOIN 
        Products p ON s.ProductID = p.ProductID
    WHERE 
        s.SaleDate >= DATEADD(year, -1, GETDATE())
        AND s.Status = 'Completed'
),
SummaryMetrics AS (
    SELECT 
        CustomerID,
        CustomerName,
        SUM(SaleAmount) AS TotalRevenue,
        COUNT(SaleAmount) AS TotalTransactions,
        SUM(CASE WHEN SaleAmount > 1000 THEN 1 ELSE 0 END) AS HighValueOrders
    FROM 
        RankedSales
    GROUP BY 
        CustomerID, 
        CustomerName
)
SELECT 
    sm.CustomerID,
    sm.CustomerName,
    sm.TotalRevenue,
    sm.TotalTransactions,
    sm.HighValueOrders,
    rs.ProductName AS MostRecentProduct,
    rs.SaleDate AS MostRecentSaleDate
FROM 
    SummaryMetrics sm
LEFT JOIN 
    RankedSales rs ON sm.CustomerID = rs.CustomerID AND rs.RowRank = 1
WHERE 
    sm.TotalRevenue > 5000
ORDER BY 
    sm.TotalRevenue DESC;

"@

$cmd = New-Object System.Data.SqlClient.SqlCommand($query, $conn)
$reader = $cmd.ExecuteReader()


$results = while ($reader.Read()) {
    [PSCustomObject]@{
        Column1 = $reader["Field1"]
        Column2 = $reader["Field2"]
        Column3 = $reader["Field3"]
        Column4 = $reader["Field4"]
        Column5 = $reader["Field5"]
        Column6 = $reader["Field6"]
        }
}

$conn.Close()
$reader.Close()

#
# Above the columns are redundant and the sql query is just an AI generated example. 
# In production the the fields are based on DB tables and the columns are 'pretty' column headings for executive readablity. 
#

$xlsxPath = "/path/to/generatedExcelFile"

$xlsxObject = $results | Export-Excel -Path $xlsxPath -AutoSize -PassThru
$xlsxObject.Workbook.Worksheets[1].Column(1).Style.Numberformat.Format = "m/d/yyy"
$xlsxObject.Save()
$xlsxObject.Dispose()

# 
# Copy to Exec's folder. 
# This report in particular would usually contain data for a month and the file name reflects that.
#

$date1 = (Get-Date -Day 1 -Hour 0 -Minute 0 -Second 0).AddMonths(-1).ToString("MMddyyyy")
$date2 = (Get-Date -Day 1 -Hour 0 -Minute 0 -Second 0).AddMonths(0).AddDays(-1).ToString("MMddyyyy")
$execPath = "/path/to/execfolder" + $date1 + "-" + $date2 + ".xlsx"
cp $xlsxPath $execPath 

# 
# Debatably there's better ways to store/receive reports, but in my experience, management prefers an attachment in an email.
# So here's an example sending an email using an app registered in Entra.
#

Connect-MgGraph -ClientId <> -TenantId <> -CertificateThumbprint <>
$emailSender = "sender@example.com"
$emailRecipient = $emailSender
$emailSubject = "Monthly Report"
$emailBody = ""
$fileBytes = [System.IO.File]::ReadAllBytes($xlsxPath)
$base64String = [System.Convert]::ToBase64String($fileBytes)
$emailParams = @{
        Message = @{
                Subject = $emailSubject
                Body = @{
                        ContentType = "Text"
                        Content = $body
                }
                ToRecipients = @(
                        @{
                                EmailAddress = @{
                                        Address = $emailRecipient
                                }
                        }
                )
                Attachments = @(
                        @{
                                "@odata.type" = "#microsoft.graph.fileAttachment"
                                Name = "MonthlyReport.xlsx"
                                ContentType = 'application/vnd.openxmlformats-officedocument.spreadsheetm1.sheet'
                                ContentBytes = $base64String
                        }
                )
        }
        SaveToSentItems = $true
}

Send-MgUserMail -UserId $emailSender -BodyParameter $emailParams


sleep 300

rm $xlsxPath
