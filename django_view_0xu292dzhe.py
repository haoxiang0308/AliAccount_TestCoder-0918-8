from django.shortcuts import render
from django.http import HttpResponse

def my_template_view(request):
    # Example view that renders a template
    context = {
        'title': 'My Django Page',
        'content': 'Welcome to my Django application!',
    }
    return render(request, 'my_template.html', context)

# Alternative example with a more complex view

def another_view(request):
    # This view might handle different template rendering logic
    context = {
        'items': ['Item 1', 'Item 2', 'Item 3'],
        'user_authenticated': request.user.is_authenticated if hasattr(request, 'user') else False
    }
    return render(request, 'another_template.html', context)