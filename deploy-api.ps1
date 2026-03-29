dotnet publish ApplicationsApi -c Release -o ./publish
Compress-Archive -Path ./publish/* -DestinationPath ./publish.zip -Force
az webapp deploy --resource-group RG-CE-TEST --name applications-api-Christoffer --src-path ./publish.zip --type zip