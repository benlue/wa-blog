// Parameter validation
exports.checkIn = {
    activeArticle: {
        '@type': 'string',
        '@required': false,
        '@default': '',
        '@explain': 'Currently active article ID'
    }
}

// Model - hardcoded article data
exports.model = function(inData, ctx, cb) {
    const articles = [
        {
            id: 'article1',
            number: '1',
            title: 'The Article #1',
            preview: 'Web development has evolved dramatically over the past decade, transforming from simple static pages to complex...'
        },
        {
            id: 'article2',
            number: '2',
            title: 'The Article #2',
            preview: 'The landscape of software development methodologies has undergone significant transformation as teams adapt to...'
        },
        {
            id: 'article3',
            number: '3',
            title: 'The Article #3',
            preview: 'Database technologies have evolved to meet the diverse needs of modern applications, from traditional relational...'
        }
    ]

    cb({
        code: 0,
        value: {
            articles: articles,
            activeArticle: inData.activeArticle
        }
    })
}

// View - generate HTML
exports.view = function(model) {
    const root = xs.root(css())

    // Container - using Bootstrap bg-light, border-end, position-fixed, start-0, top-0
    const container = xs.div({class: 'article-list-container bg-light border-end position-fixed start-0 top-0 ms-2'})

    // Header - using Bootstrap p-3, bg-white, border-bottom, border-primary, border-2, sticky-top
    container.add(
        xs.div({class: 'p-3 mb-3 bg-white border-bottom border-secondary border-2 sticky-top'})
            .add(xs.e('h1', {class: 'm-0 fs-4 fw-bold text-dark'}, 'Blog Articles'))
            .add(xs.e('p', {class: 'mt-1 mb-0 small text-muted'},
                model.articles.length + ' article' + (model.articles.length !== 1 ? 's' : '')))
    )

    // Articles list
    if (model.articles.length === 0) {
        container.add(
            xs.div({class: 'p-5 text-center text-muted small'})
                .addText('No articles available yet.')
        )
    }
    else {
        model.articles.forEach(article => {
            const  isActive = article.id === model.activeArticle,
                   itemClass = 'article-item p-3 text-decoration-none d-block' + (isActive ? ' active' : ''),
                   item = xs.e('a', {class: itemClass, href: '#' + article.id, 'data-article-id': article.id}, [
                                    xs.div({class: 'mb-1'})
                                        .add(xs.e('span', {class: 'article-number d-inline-block bg-primary text-white rounded-circle text-center small fw-bold me-2 align-middle'}, article.number))
                                        .add(xs.e('span', {class: 'fs-6 fw-semibold text-dark'}, article.title)),
                                    xs.div({class: 'article-preview small text-muted mt-2 lh-sm'})
                                        .addText(article.preview)
                              ])
                            .on('click', 'this.onArticleClick')
            console.log(`article ${article.id} is ${isActive ? 'active' : 'not active'}`)

            container.add( item )
        })
    }

    return root.add(container)
}


// Control - client-side interaction
exports.control = function(p) {
    p.startup = function() {
        // Initialize - scroll to active item if present
        const activeItem = p.find('.article-item.active')
        if (activeItem.length > 0) {
            activeItem[0].scrollIntoView({block: 'nearest'})
        }
    }

    p.onArticleClick = function(event) {
        event.preventDefault()
        const articleId = event.currentTarget.getAttribute('data-article-id')

        // Update active state
        p.find('.article-item').removeClass('active')
        p.find(event.currentTarget).addClass('active')

        // Notify parent about article selection
        p.notify('articleSelected', articleId)
    }
}


// CSS styling function - only custom styles not available in Bootstrap
function css() {
    return {
        '.article-list-container': {
            width: '300px',
            height: '100vh',
            'overflow-y': 'auto'
        },
        'a.article-item': {
            'background-color': '#fff',
            'border-bottom': '1px solid #e9ecef',
            'border-left': '3px solid transparent',
            transition: 'all 0.15s ease',
            color: 'inherit'
        },
        'a.article-item:hover': {
            'background-color': '#f8f9fa',
            'border-left-color': '#6c757d'
        },
        'a.article-item.active': {
            'background-color': '#e7f3ff',
            'border-left-color': '#0d6efd'
        },
        '.article-number': {
            width: '28px',
            height: '28px',
            'line-height': '28px'
        },
        '.article-preview': {
            overflow: 'hidden',
            'text-overflow': 'ellipsis',
            display: '-webkit-box',
            '-webkit-line-clamp': '2',
            '-webkit-box-orient': 'vertical'
        }
    }
}