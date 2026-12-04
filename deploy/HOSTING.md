# Hosting the web UI on Hugging Face Spaces

The UI runs in a Docker container (KiCad 10, the KiCad MCP server, Python). In the
container it runs in **public mode**: every visitor enters their own OpenAI key, which
stays in their browser and is never stored on the server, and each visitor only sees
their own runs. At most 3 runs at a time (1 per visitor); change it with the
`EDA_MAX_CONCURRENT_RUNS` variable in the Space settings.

## First deploy

1. Create the Space: on huggingface.co choose **New → Space**, pick a name,
   **SDK: Docker**, template **Blank**, hardware **CPU basic (free)**, visibility **Public**.
2. Create an access token with **write** permission: Settings → Access Tokens.
3. Build the Space folder (needs `KiCAD_benchmark` cloned next to this repo):

   ```bash
   deploy/make_space.sh            # writes ../EDA_Agent_space
   ```

4. Push it (replace `USER/SPACE`; when git asks for a password, paste the token):

   ```bash
   cd ../EDA_Agent_space
   git init -b main
   git remote add origin https://huggingface.co/spaces/USER/SPACE
   git add -A && git commit -m "Deploy KiCad agent UI"
   git push --force origin main    # replaces the Space's placeholder README
   ```

Hugging Face then builds the image (about 10–15 minutes the first time) and the app
appears at `https://huggingface.co/spaces/USER/SPACE`.

## Updating

```bash
deploy/make_space.sh
cd ../EDA_Agent_space && git add -A && git commit -m "Update" && git push
```

## Testing locally

```bash
deploy/build.sh eda-agent
podman run --rm -p 8080:8080 eda-agent     # or docker; then open http://localhost:8080
```

## Notes

- Runs are stored inside the container and are lost when the Space restarts or goes
  to sleep. Users should download the files they want to keep.
- Only the project-local libraries the benchmark tasks need (`data/*/OUTPUT`, without
  3D models) go into the image. The reference netlists are not included.
- Run locally without `EDA_PUBLIC=1`, the UI works as before (shared key from the
  environment or system keyring, all runs visible).
