# Laravel View Case Fixer
This script automatically detects and replaces incorrect view reference casing (specifically .home. → .Home.) across a Laravel project — useful when deploying to case-sensitive file systems (e.g., Linux) where incorrect casing breaks Blade includes or view() calls.
🔧 Problem

Laravel allows view references like:

` view('front.home.section.card'); `

But if the actual folder is resources/views/front/Home/section/card.blade.php, this will:

    ✅ Work on Windows/macOS (case-insensitive)
    ❌ Fail on Linux (case-sensitive), with:
    View [front.home.section.card] not found.

✅ What This Script Does
This script:

    Recursively scans all .php and .blade.php files
    Finds .home. used in view references (view(), @include, @component, View::make, etc.)
    Replaces .home. with .Home. across the project
    Skips system directories like vendor/, storage/, and node_modules
    Logs all replacements for audit and manual review

🚀 Usage
1. Clone the repository or copy the script
```
git clone https://github.com/your-username/laravel-view-case-fixer.git
cd laravel-view-case-fixer
``` 
2. Make the script executable
```
chmod +x fix-home-case.sh
```
3. Run the script
```
./fix-case.sh
```
🧾 Output

The script creates a log file:
fix-home-replacements.log

Each replacement includes:

    The file path
    The line number and original line (before replacement)
    Confirmation of the replacement

Example:
```
📄 File: resources/views/front/layout.blade.php  
12:        @include('front.home.nav')  
✅ Replaced .home. with .Home. in resources/views/front/layout.blade.php  
📂 Directory Structure Example  

resources/
└── views/
    └── front/
        └── Home/
            └── section/
                └── card.blade.php
```
Your Blade file should be referenced as:
`@include('front.Home.section.card')`

Not:
`@include('front.home.section.card') // ❌ breaks on Linux`

📌 Notes

    This script is focused only on correcting .home. → .Home.
    You can adapt it for other case corrections (e.g., .user. → .User.) by modifying the script.
    Laravel developers working cross-platform should always match folder casing with view references to avoid Linux issues.

🤝 Contributions

PRs welcome! If you'd like to generalize this tool (e.g., fix any folder casing mismatch), feel free to fork and extend it.
