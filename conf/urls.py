"""
URL configuration for conf project.

The `urlpatterns` list routes URLs to views. For more information please see:
    https://docs.djangoproject.com/en/6.1/topics/http/urls/
Examples:
Function views
    1. Add an import:  from my_app import views
    2. Add a URL to urlpatterns:  path('', views.home, name='home')
Class-based views
    1. Add an import:  from other_app.views import Home
    2. Add a URL to urlpatterns:  path('', Home.as_view(), name='home')
Including another URLconf
    1. Import the include() function: from django.urls import include, path
    2. Add a URL to urlpatterns:  path('blog/', include('blog.urls'))
"""
from django.contrib import admin
from django.urls import path
from shop.views import home_view, login_view, logout_view, product_detail, cancel_order, cart_view, add_to_cart, confirm_order

urlpatterns = [
    path('admin/', admin.site.urls),
    path('', home_view, name='home'),
    path('login/', login_view, name='login'),
    path('logout/', logout_view, name='logout'),
    path("product/<int:pk>/", product_detail, name='product_detail'),
    path("cart/", cart_view, name="cart"),
    path('cart/cancel/', cancel_order, name="cancel"),
    path('cart/add/', add_to_cart, name="add"),
    path('cart/confirm/', confirm_order, name="confirm")
]
