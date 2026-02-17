Rename-Item -Path "dist" -NewName "omnisearch"
Compress-Archive -Path "omnisearch" -DestinationPath "omnisearch.zip" -Force
Rename-Item -Path "omnisearch" -NewName "dist"
Move-Item -Path "omnisearch.zip" -Destination "\\tsclient\c\Users\david" -Force
