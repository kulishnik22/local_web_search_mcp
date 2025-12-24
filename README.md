To compile the MCP run the following command:
```
dart compile exe  -o <output path>/local_web_search_mcp <path to project>/bin/local_web_search_mcp.dart
``` 

When the AI first calls ScrapeClean tool, config.json is generated where you can specify the helper model, LMStudio completions URL and the models temperature.
In order to conserve main models context window, helper model is used for extracting target information from a website.
If you do not wish to use the helper model, simply disable the ScrapeClean tool. 