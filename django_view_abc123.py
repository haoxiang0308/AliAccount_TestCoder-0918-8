from django.shortcuts import render
from django.http import HttpResponse

def sample_view(request):
    """
    A sample Django view that renders a template
    """
    context = {
        'title': 'Sample Page',
        'content': 'This is a sample page rendered by a Django view.',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    
    # Render the template with context
    return render(request, 'sample_template.html', context)

# Alternative view example with more complexity
def detailed_view(request, item_id=None):
    """
    A more detailed Django view with parameters
    """
    context = {
        'title': f'Detailed View - Item {item_id}' if item_id else 'Detailed View',
        'item_id': item_id,
        'data': {
            'name': 'Sample Item',
            'description': 'This is a detailed view for an item',
            'status': 'active'
        }
    }
    
    return render(request, 'detailed_template.html', context)