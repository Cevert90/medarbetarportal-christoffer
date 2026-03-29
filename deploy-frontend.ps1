dotnet publish FrontendApp -c Release -o ./publishfrontend
Compress-Archive -Path ./publishfrontend/* -DestinationPath ./publishfrontend.zip -Force
az webapp deploy --resource-group RG-CE-TEST --name frontend-Christoffer --src-path ./publishfrontend.zip --type zip