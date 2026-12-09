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
from shop.views import home_view, login_view, logout_view, product_detail, cancel_order, cart_view, add_to_cart, confirm_order, orders_list, order_detail,order_delete, order_update_date, order_add, order_item_delete

urlpatterns = [
    path('admin/', admin.site.urls),
    path('', home_view, name='home'),
    path('login/', login_view, name='login'),
    path('logout/', logout_view, name='logout'),
    path("product/<int:pk>/", product_detail, name='product_detail'),
    path("cart/", cart_view, name="cart"),
    path('cart/cancel/', cancel_order, name="cancel"),
    path('cart/add/', add_to_cart, name="add"),
    path('cart/confirm/', confirm_order, name="confirm"),
    path('orders/', orders_list, name='orders_list'),
    path('orders/<int:order_id>/', order_detail, name='order_detail'),
    path('orders/delete/<int:order_id>/', order_delete, name='order_delete'),
    path('orders/update-date/<int:order_id>/', order_update_date, name='order_update_date'),
    path('orders/add/', order_add, name='order_add'),
    path('orders/item/delete/<int:item_id>/', order_item_delete, name='order_item_delete')
]
