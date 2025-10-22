from django.shortcuts import render
from django.http import HttpResponse


def my_template_view(request):
    """
    A Django view that renders a template
    """
    # Context data to pass to the template
    context = {
        'title': 'My Django Page',
        'welcome_message': 'Welcome to our Django application!',
        'items': ['Apple', 'Banana', 'Cherry', 'Date'],
        'show_content': True
    }
    
    # Render the template with context
    return render(request, 'my_template.html', context)


def simple_view(request):
    """
    A simple view that returns an HTTP response
    """
    return HttpResponse("Hello from Django!")