from django.shortcuts import render
from django.http import HttpResponse

def sample_template_view(request):
    """
    A Django view that renders a template with context data.
    """
    context = {
        'title': 'Sample Page',
        'message': 'Hello from Django view!',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    return render(request, 'sample_template.html', context)

# Alternative view example with HttpResponse
def simple_view(request):
    """
    A simple Django view returning an HttpResponse.
    """
    html = """
    <html>
        <head><title>Simple View</title></head>
        <body>
            <h1>This is a simple Django view</h1>
            <p>Content rendered directly in the view.</p>
        </body>
    </html>
    """
    return HttpResponse(html)