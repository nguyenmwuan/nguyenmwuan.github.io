$ErrorActionPreference = 'Stop'
$booksDir = Join-Path $PSScriptRoot 'books'
$libPath = Join-Path $booksDir 'library.json'

$existingColors = @{}
if (Test-Path $libPath) {
    try {
        $oldList = Get-Content $libPath -Raw -Encoding UTF8 | ConvertFrom-Json
        foreach ($item in $oldList) {
            if ($item.slug -and $item.color) {
                $existingColors[$item.slug] = $item.color
            }
        }
    } catch {}
}

$entries = @()
Get-ChildItem -Path $booksDir -Directory | ForEach-Object {
    $slug = $_.Name
    $bookJsonPath = Join-Path $_.FullName 'book.json'
    if (Test-Path $bookJsonPath) {
        try {
            $book = Get-Content $bookJsonPath -Raw -Encoding UTF8 | ConvertFrom-Json
            $chapterCount = if ($book.chapters) { @($book.chapters).Count } else { 1 }
            $entry = [ordered]@{
                slug      = $slug
                title     = if ($book.title) { $book.title } else { $slug }
                author    = if ($book.author) { $book.author } else { '' }
                updatedAt = if ($book.updatedAt) { $book.updatedAt } else { (Get-Date).ToString('o') }
                chapters  = $chapterCount
            }
            if ($existingColors.ContainsKey($slug)) {
                $entry['color'] = $existingColors[$slug]
            }
            $entries += [PSCustomObject]$entry
        } catch {
            Write-Warning "Bo qua $slug (loi doc book.json): $_"
        }
    }
}

$entries = @($entries | Sort-Object -Property updatedAt -Descending)
$json = ConvertTo-Json -InputObject $entries -Depth 5
[System.IO.File]::WriteAllText($libPath, $json + "`n", [System.Text.UTF8Encoding]::new($false))
Write-Host "[OK] Da dong bo $($entries.Count) cuon sach vao books/library.json"
