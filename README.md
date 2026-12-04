# Personal Website

My personal website built with Hugo, featuring my blog posts and projects.

## Tech Stack

- [Hugo](https://gohugo.io/) (v0.121.0) - Static site generator
- [Hugo Bear Blog](https://github.com/janraasch/hugo-bearblog) - Hugo theme
- [Coolify](https://coolify.io/) - Hosting (Docker image from `Dockerfile`, served by nginx)
- GitHub Pages - Backup copy, built by GitHub Actions

## Local Development

### Prerequisites

- Hugo Extended (v0.121.0 or later)
- Git

### Setup

Clone the repository with submodules:

```bash
git clone --recursive https://github.com/lucasctl/lucasctl.github.io.git
cd lucasctl.github.io
```

If you already cloned without `--recursive`, initialize the theme submodule:

```bash
git submodule update --init --recursive
```

### Running Locally

Start the Hugo development server:

```bash
hugo server -D
```

The site will be available at `http://localhost:1313/`

### Building

Generate the static site:

```bash
hugo --gc --minify
```

The output will be in the `public/` directory.

## Project Structure

```
.
├── content/          # Markdown content files
│   ├── posts/       # Blog posts
│   └── projects/    # Project pages
├── themes/          # Hugo Bear Blog theme (submodule)
├── public/          # Generated static site (not in git)
└── hugo.toml        # Hugo configuration
```

## Deployment

Every push to `main` deploys the site twice:

- **lucasctl.com**: Coolify gets a webhook from GitHub, builds the `Dockerfile` (Hugo, then nginx) and swaps in the new container.
- **lucasctl.github.io**: a backup copy, built by `.github/workflows/hugo.yaml` and published to GitHub Pages.

Keep the Hugo version in the `Dockerfile` and in `HUGO_VERSION` in the workflow the same.

## License

Content is copyrighted. Code is available for reference.
