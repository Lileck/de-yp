from django.shortcuts import render
from .models import Products


def home_view(request):
    products = Products.objects.all()
    return render(request, "home.html", {"products": products})