from django.shortcuts import render
from django.http import HttpResponse


def my_template_view(request):
    """
    A Django view that renders a template.
    """
    context = {
        'title': 'My Page',
        'message': 'Welcome to my Django application!'
    }
    return render(request, 'my_template.html', context)


def simple_view(request):
    """
    A simple Django view that returns an HTTP response.
    """
    return HttpResponse("Hello, Django!")