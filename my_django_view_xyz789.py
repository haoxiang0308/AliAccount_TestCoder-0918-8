from django.shortcuts import render
from django.http import HttpResponse
import datetime

def index_view(request):
    """
    A Django view that renders a template with dynamic content
    """
    # Create context data to pass to the template
    context = {
        'title': 'Home Page',
        'welcome_message': 'Welcome to our Django Website!',
        'current_year': datetime.datetime.now().year,
        'features': [
            'User Authentication',
            'Data Management',
            'Responsive Design'
        ]
    }
    
    # Render the template with the context data
    return render(request, 'index.html', context)

def about_view(request):
    """
    About page view
    """
    context = {
        'title': 'About Us',
        'about_content': 'This is the about page for our Django application.'
    }
    
    return render(request, 'about.html', context)