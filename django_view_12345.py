from django.shortcuts import render
from django.http import HttpResponse

def sample_template_view(request):
    """
    A Django view that renders a template.
    """
    context = {
        'title': 'Sample Page',
        'message': 'Welcome to our Django application!',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    return render(request, 'sample_template.html', context)

# Alternative view with a different template
def another_view(request):
    """
    Another Django view example that renders a different template.
    """
    context = {
        'page_title': 'Another Page',
        'content': 'This is another example page.'
    }
    return render(request, 'another_template.html', context)