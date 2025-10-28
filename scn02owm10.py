from django.shortcuts import render
from django.http import HttpResponse

def sample_view(request):
    """
    A Django view that renders a template.
    """
    context = {
        'title': 'Sample Page',
        'message': 'Welcome to the sample page!',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    
    # Render the template with context
    return render(request, 'sample_template.html', context)

# Alternative view example with additional functionality
def another_view(request):
    """
    Another example of a Django view that renders a template with dynamic data.
    """
    import datetime
    
    context = {
        'current_time': datetime.datetime.now(),
        'page_title': 'Dynamic Page',
        'user_authenticated': request.user.is_authenticated if hasattr(request, 'user') else False
    }
    
    return render(request, 'dynamic_template.html', context)