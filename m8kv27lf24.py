from django.shortcuts import render
from django.http import HttpResponse

def my_template_view(request):
    """
    A Django view that renders a template with dynamic context
    """
    context = {
        'title': 'Dynamically Generated Page',
        'description': 'This page is rendered by a Django view with dynamic content.',
        'features': [
            'Template rendering',
            'Dynamic context',
            'Django framework'
        ],
        'user_count': 1250
    }
    return render(request, 'my_template.html', context)

def product_list_view(request):
    """
    A Django view that renders a product list template
    """
    products = [
        {'name': 'Laptop', 'price': 999.99},
        {'name': 'Phone', 'price': 599.99},
        {'name': 'Tablet', 'price': 399.99}
    ]
    
    context = {
        'products': products,
        'title': 'Our Products'
    }
    return render(request, 'product_list.html', context)