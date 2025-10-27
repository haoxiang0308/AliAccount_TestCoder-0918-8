from django.shortcuts import render
from django.http import HttpResponse

def sample_view(request):
    """
    A Django view that renders a template
    """
    context = {
        'title': 'Sample Page',
        'content': 'This is a sample page rendered by a Django view.',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    
    return render(request, 'sample_template.html', context)

# Alternative view example with additional functionality
def another_view(request):
    """
    Another example of a Django view with more complex logic
    """
    import datetime
    
    context = {
        'current_time': datetime.datetime.now(),
        'page_title': 'Current Time Page',
        'description': 'This page shows the current server time.'
    }
    
    return render(request, 'time_template.html', context)