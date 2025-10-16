const  listXS = require('../palets/list.xs')


// Parameter validation
exports.checkIn = {
}

// View - generate HTML
exports.view = function(model, ctx) {
    const root = xs.root(css())

    // Left panel - Article list (fixed position, handled by list.xs)
    root.add(listXS.create('articleList', {})
                   .on('articleSelected', 'this.selectArticle')
            )

    // Right panel - Content area with independent scrolling
    root.add(
        xs.div({class: 'content-panel p-4'})
            .add(
                xs.div({class: 'container-fluid'})
                    .add(xs.e('h1', {class: 'display-4 fw-bold text-primary mb-4'}, 'Welcome To My Blog'))
                    .add(xs.e('p', {class: 'lead text-muted'}, 'Select an article from the left panel to read.'))
            )
    )

    return root
}

// Control - client-side interaction
exports.control = function(p) {

    // Handle article selection from left panel
    p.selectArticle = function(articleId) {
        console.log('selected article: ' + articleId)
        p.embed(p.find('.content-panel'), 'mdArticleCssID', '/articles/' + articleId, {})
    }
}


// CSS styling function - only custom styles not available in Bootstrap
function css() {
    return {
        '.content-panel': {
            'margin-left': '300px',
            height: '100vh',
            'overflow-y': 'auto'
        }
    }
}