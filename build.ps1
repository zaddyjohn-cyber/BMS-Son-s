# Assembles inner pages from _partials (header/footer + page bodies).
# Re-run after editing anything in _partials\. index.html is standalone and not touched.
$ErrorActionPreference = "Stop"
$root = $PSScriptRoot

$utf8 = [System.Text.Encoding]::UTF8
$header = [System.IO.File]::ReadAllText("$root\_partials\header.html", $utf8)
$footer = [System.IO.File]::ReadAllText("$root\_partials\footer.html", $utf8)

$pages = @(
  @{ File="heating.html";          Title="Furnace Repair & Heating Installation in Keswick, ON | BMS & Son's";        Desc="Furnace repair, heating installation, radiant floor heating & 24/7 emergency heat in Keswick & Georgina. TSSA certified, family-owned, 25+ years local. Call 905-476-9843." }
  @{ File="air-conditioning.html"; Title="Air Conditioning Repair & Installation in Keswick, ON | BMS & Son's";       Desc="Central AC installation, air conditioning repair & seasonal tune-ups in Keswick, ON. Family-owned HVAC experts with 25+ years of experience. Call 905-476-9843." }
  @{ File="heat-pumps.html";       Title="Heat Pump Installation & Service in Keswick, ON | BMS & Son's";             Desc="Honest heat pump advice, installation & service in Keswick & Georgina. Efficient year-round heating and cooling from a TSSA certified local contractor. Call 905-476-9843." }
  @{ File="water-heaters.html";    Title="Water Heater Installation in Keswick, ON | BMS & Son's";                    Desc="Tankless, power vent, conventional & direct vent water heater installation and service in Keswick, ON. Gas, propane & electric. Call 905-476-9843." }
  @{ File="pool-spa-heaters.html"; Title="Pool & Spa Heater Service in Keswick, ON | BMS & Son's";                    Desc="Pool heater installation, repair & seasonal service in Keswick & Georgina. Keep your pool and spa warm longer. TSSA certified local contractor. Call 905-476-9843." }
  @{ File="gas-fireplaces.html";   Title="Gas Fireplace Installation in Keswick, ON | BMS & Son's";                   Desc="Gas fireplace & fireplace insert sales, installation and service in Keswick, ON. Safe, certified gas work from a family-owned local contractor. Call 905-476-9843." }
  @{ File="maintenance.html";      Title="HVAC Maintenance Plans in Keswick, ON | BMS & Son's";                       Desc="Seasonal furnace and AC tune-ups & preventative HVAC maintenance in Keswick & Georgina. Catch small problems before winter breakdowns. Call 905-476-9843." }
  @{ File="emergency.html";        Title="24/7 Emergency HVAC Repair in Keswick, ON | BMS & Son's";                   Desc="No heat? No AC? 24-hour emergency HVAC repair in Keswick, Georgina & area. Local, TSSA certified, answered around the clock. Call 905-955-2544 now." }
  @{ File="about.html";            Title="About Us - Family-Owned HVAC Company in Keswick, ON | BMS & Son's";         Desc="BMS & Son's is a family-owned, TSSA certified HVAC contractor based in Keswick, ON with over 25 years of local heating and cooling experience." }
  @{ File="contact.html";          Title="Contact BMS & Son's Heating and Air Conditioning | Keswick, ON";            Desc="Contact BMS & Son's - 280 Crestview Boulevard, Keswick, ON L4P 3B9. Phone 905-476-9843, 24/7 emergency 905-955-2544. Request HVAC service online." }
  @{ File="privacy.html";          Title="Privacy Policy | BMS & Son's Heating and Air Conditioning";                 Desc="Privacy policy for BMS & Son's Heating and Air Conditioning, Keswick, ON." }
  @{ File="terms.html";            Title="Terms of Service | BMS & Son's Heating and Air Conditioning";               Desc="Terms of service for the BMS & Son's Heating and Air Conditioning website." }
)

foreach ($p in $pages) {
  $body = [System.IO.File]::ReadAllText("$root\_partials\pages\$($p.File)", $utf8)
  $titleEsc = $p.Title -replace "&(?!amp;)", "&amp;"
  $descEsc  = $p.Desc  -replace "&(?!amp;)", "&amp;"

  $head = @"
<!DOCTYPE html>
<html lang="en-CA">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>$titleEsc</title>
  <meta name="description" content="$descEsc">
  <meta property="og:title" content="$titleEsc">
  <meta property="og:description" content="$descEsc">
  <meta property="og:type" content="website">
  <meta property="og:locale" content="en_CA">
  <meta property="og:site_name" content="BMS &amp; Son's Heating and Air Conditioning">
  <meta property="og:url" content="https://www.bmssons.ca/$($p.File)">
  <meta property="og:image" content="https://www.bmssons.ca/assets/van.jpg">
  <meta name="twitter:card" content="summary_large_image">
  <meta name="twitter:title" content="$titleEsc">
  <meta name="twitter:description" content="$descEsc">
  <meta name="twitter:image" content="https://www.bmssons.ca/assets/van.jpg">
  <link rel="canonical" href="https://www.bmssons.ca/$($p.File)">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Fraunces:ital,wght@0,400;0,500;0,600;1,400;1,500&family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="css/styles.css">
  <link rel="icon" href="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'%3E%3Crect width='100' height='100' rx='24' fill='%2310202f'/%3E%3Cpath d='M50 22 L80 48 L72 48 L72 76 L28 76 L28 48 L20 48 Z' fill='%23ef7235'/%3E%3C/svg%3E">
</head>
<body>
"@

  $out = $head + "`n" + $header + "`n" + $body + "`n" + $footer + "`n</body>`n</html>`n"
  [System.IO.File]::WriteAllText("$root\$($p.File)", $out, (New-Object System.Text.UTF8Encoding $false))
  Write-Host "Built $($p.File)"
}
Write-Host "Done - $($pages.Count) pages built."
