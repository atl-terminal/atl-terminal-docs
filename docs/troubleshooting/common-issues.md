# Common Issues

## Missing Runtime DLL

Use the latest official installer or portable ZIP. The required runtime files
must stay with the application.

## App Does Not Start From Portable ZIP

Extract the ZIP before running the app. Do not run directly from the compressed
folder view.

## LLM Endpoint Fails

Check:

- endpoint URL
- model name
- API key if using hosted models
- local server is running if using LM Studio or Ollama

## Plugin Logo Does Not Render

Use a local text badge or a documented local image file. The app should fall
back to a text badge if an image cannot be loaded.
