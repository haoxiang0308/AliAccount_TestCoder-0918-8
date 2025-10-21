from django.shortcuts import render
from django.http import HttpResponse


def my_template_view(request):
    """
    A Django view that renders a template with context data
    """
    # Prepare context data to pass to the template
    context = {
        'title': 'My Django Page',
        'welcome_message': 'Welcome to my Django application!',
        'features': [
            'Template rendering',
            'Context processing',
            'Dynamic content'
        ],
        'is_authenticated': False,  # This would typically come from request.user.is_authenticated
    }
    
    # Render the template with context
    return render(request, 'my_template.html', context)


def simple_view(request):
    """
    A simple view that returns an HTTP response
    """
    return HttpResponse("This is a simple Django view response!")