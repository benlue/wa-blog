# wa-blog

A simple blog website built with wnode framework. The blog owner can create and update blog posts using markdown files, providing a straightforward content management approach without requiring a database.

## What is wnode?

wnode is a web application framework that uses a component-based architecture with server-side HTML generation and client-side interaction control. It emphasizes code reusability through "palets" (reusable HTML fragments) and provides a clean separation between view logic and control logic.

## Project Structure

```
wa-blog/
├── themes/default/
│   ├── layout/
│   │   └── default.xs          # Default layout template
│   ├── pages/
│   │   └── index.xs            # Home page with two-panel layout
│   └── palets/
│       ├── list.xs             # Article list component (left panel)
│       └── articles/           # Blog article markdown files
│           ├── article1.md
│           ├── article2.md
│           └── article3.md
├── assets/                     # Static files (CSS, JS, images)
├── doc/references/             # wnode coding patterns and documentation
├── CLAUDE.md                   # AI coding assistant configuration
└── package.json
```

## Architecture Overview

### Layout
This app uses a single default layout located at [themes/default/layout/default.xs](themes/default/layout/default.xs). The layout provides the overall page structure with Bootstrap 5 styling and common assets.

### Pages
The main page is [themes/default/pages/index.xs](themes/default/pages/index.xs), which implements a two-panel blog interface:
- **Left panel**: Fixed position article list (300px wide)
- **Right panel**: Content display area with independent scrolling

### Palets
Palets are reusable HTML fragments that can be embedded within pages:

- **[list.xs](themes/default/palets/list.xs)**: Article list component that displays all available blog posts in the left panel. It scans the articles directory and renders clickable article items.

- **Articles** ([themes/default/palets/articles/](themes/default/palets/articles/)): Each `.md` file represents a blog post:
  - [article1.md](themes/default/palets/articles/article1.md)
  - [article2.md](themes/default/palets/articles/article2.md)
  - [article3.md](themes/default/palets/articles/article3.md)

### How It Works
1. The page loads with the article list on the left and a welcome message on the right
2. When a user clicks an article in the list, the `selectArticle` event is triggered
3. The selected article markdown is dynamically embedded in the content panel
4. Users can scroll through articles independently while the list remains fixed

## Adding New Blog Posts

To add a new blog article:

1. Create a new `.md` file in [themes/default/palets/articles/](themes/default/palets/articles/)
2. Write your content using standard Markdown syntax
3. Update the `exports.model()` function in [themes/default/palets/list.xs](themes/default/palets/list.xs) to add your article to the articles array. For example:
   
   ```javascript
   {
       id: 'article4',           // Must match the .md filename
       number: '4',              // Display number
       title: 'Your Article Title',
       preview: 'Brief preview text that appears in the list...'
   }
   ```
4. The article will now appear in the left panel list

No database required - just markdown files and a simple configuration array!

## Development

### Available Scripts
- `npm run lint` - Check code quality with ESLint
- `npm run lint:fix` - Automatically fix linting issues

### Project Configuration
- **Name**: barebone (minimal wnode blog template)
- **License**: MIT
- **Framework**: wnode with Bootstrap 5 integration

## Vibe Coding (AI-Assisted Development)

This project is optimized for AI-assisted development (sometimes called "Vibe Coding"). It includes comprehensive documentation to help AI coding tools understand wnode's patterns:

- **[CLAUDE.md](CLAUDE.md)** - AI coding assistant configuration
- **[doc/references/](doc/references/)** - Complete wnode coding patterns and WBS5 (Bootstrap 5) integration guides

If you use AI coding tools other than Claude Code, you can adapt the configuration:
- **Cursor**: Rename to `.cursorrules`
- **GitHub Copilot**: Move to `.github/copilot-instructions.md`
- **Other tools**: Check your tool's documentation for the appropriate filename

## Key Features

- **Markdown-based content**: No database required, just edit `.md` files
- **Two-panel interface**: Fixed article list with scrollable content area
- **Dynamic loading**: Articles are embedded on-demand using wnode's `embed()` function
- **Bootstrap 5 styling**: Modern, responsive UI out of the box
- **Component architecture**: Modular palets for maintainability
- **Event-driven**: Clean parent-child communication using wnode's `notify()` pattern

## License

MIT
