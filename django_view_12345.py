from django.shortcuts import render
from django.http import HttpResponse

def sample_view(request):
    """
    A sample Django view that renders a template.
    """
    context = {
        'title': 'Sample Page',
        'message': 'Hello from the Django view!',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    
    # Render the template with context
    return render(request, 'sample_template.html', context)

# Alternative view example
def another_view(request):
    """
    Another example view that demonstrates different rendering options.
    """
    # You can also pass dynamic data based on request
    user_data = {
        'user_agent': request.META.get('HTTP_USER_AGENT', 'Unknown'),
        'path': request.path
    }
    
    return render(request, 'another_template.html', {'user_data': user_data})