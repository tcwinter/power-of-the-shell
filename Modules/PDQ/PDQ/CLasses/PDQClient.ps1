
class PDQClient {

    [string]   $ComputerName = ''
    [string]   $Source
    [string]   $LocalPath
    [datetime] $SnapshotTime
    [timespan] $MaxAge = [timespan]::FromHours(4)

    hidden [object] $Connection

    PDQClient() {
        $this.Source    = '' -f $this.ComputerName
        $this.LocalPath = "$env:USERPROFILE\.pdq\$($this.ComputerName).db"
    }


    [void] Snapshot() {
        $this.Close()

        $root = Split-Path $this.LocalPath -Parent
        if (-not (Test-Path $root)) {
            [void](New-Item -Path $root -ItemType Directory -Force)
        }

        foreach ($suffix in '', '-wal', '-shm') {
            $stale = $this.LocalPath + $suffix
            if (Test-Path $stale) { Remove-Item -Path $stale -Force }
        }

        Copy-Item -Path $this.Source -Destination $this.LocalPath -Force
        if (Test-Path ($this.Source + '-wal')) {
            Copy-Item -Path ($this.Source + '-wal') -Destination ($this.LocalPath + '-wal') -Force
        }

        $this.SnapshotTime = Get-Date
        $this.Open()
    }

    hidden [void] EnsureFresh() {
        if ((-not $this.Connection) -or (((Get-Date) - $this.SnapshotTime) -gt $this.MaxAge)) {
            $this.Snapshot()
        }
    }


    hidden [void] Open() {
        $this.Connection = [Microsoft.Data.Sqlite.SqliteConnection]::new("Data Source=$($this.LocalPath)")
        $this.Connection.Open()

        [void]$this.Pragma('PRAGMA wal_checkpoint(TRUNCATE);')

        $integrity = $this.Pragma('PRAGMA quick_check;')
        if ($integrity -ne 'ok') {
            $this.Close()
            throw "Snapshot of $($this.ComputerName) failed integrity check: $integrity"
        }

        [void]$this.Pragma('PRAGMA query_only = 1;')
    }

    hidden [object] Pragma([string]$sql) {
        $cmd = $this.Connection.CreateCommand()
        $cmd.CommandText = $sql
        $result = $cmd.ExecuteScalar()
        $cmd.Dispose()
        return $result
    }

    [void] Close() {
        if ($this.Connection) {
            $this.Connection.Close()
            $this.Connection.Dispose()
            $this.Connection = $null
        }
    }


    [object[]] Query([string]$sql) {
        return $this.Query($sql, @{})
    }

    [object[]] Query([string]$sql, [hashtable]$parameters) {
        $this.EnsureFresh()

        $cmd = $this.Connection.CreateCommand()
        $cmd.CommandText = $sql
        foreach ($key in $parameters.Keys) {
            [void]$cmd.Parameters.AddWithValue("@$key", $parameters[$key])
        }

        $rows = [System.Collections.Generic.List[object]]::new()
        $reader = $cmd.ExecuteReader()
        try {
            while ($reader.Read()) {
                $row = [ordered]@{}
                for ($i = 0; $i -lt $reader.FieldCount; $i++) {
                    $value = $reader.GetValue($i)
                    if ($value -is [System.DBNull]) { $value = $null }
                    $row[$reader.GetName($i)] = $value
                }
                $rows.Add([pscustomobject]$row)
            }
        }
        finally {
            $reader.Dispose()
            $cmd.Dispose()
        }

        return $rows.ToArray()
    }
}
