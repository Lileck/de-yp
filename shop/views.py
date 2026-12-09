from django.shortcuts import render,redirect
from django.contrib import messages
from .models import Products, Users, Categorys, Stockitems, Products, Orders, Orderdetails


def home_view(request):
    products = Products.objects.all()
    search_query = request.GET.get("search", "")
    if search_query:
        products = (products.filter(productnameid__productname__icontains=search_query)
                    | products.filter(description__icontains=search_query))

    category_id = request.GET.get("category", "")
    if category_id:
        # Фильтр по категории: оставляем только товары выбранной категории
        products = products.filter(categoryid_id=category_id)

    ordering = request.GET.get("ordering", "")
    if ordering:
        # Сортировка: 'asc' — по возрастанию, 'desc' — по убыванию
        if ordering == "asc":
            products = products.order_by("price")
        else:
            products = products.order_by("-price")

    products = products.distinct()

    context = {
        "products": products,
        "categories": Categorys.objects.all()
    }
    template_name = "_catalog.html" if request.headers.get("HX-request") else "home.html"

    return render(request, template_name, context)



def login_view(request):
    context = {}
    if request.method == "POST":
        login_input = request.POST.get('username')
        user = Users.objects.filter(login=login_input).first()

        if user:
            request.session['user_id'] = user.userid
            request.session['user_login'] = user.login
            request.session['user_role'] = user.roleid.role
            request.session['user_fio'] = f" {user.firstname} {user.name} {user.lastname}"
            return redirect("home")

        context["errors"] = "Пользователя с таким логином не существует. Проверьте правильность ввода."

    return render(request, "login.html", context)


def logout_view(request):
    request.session.flush()
    return redirect("login")


def product_detail(request, pk):
    product = Products.objects.filter(productid=pk).first()
    if product:
        # Получаем доступные исполнения для этого товара
        stock_items = Stockitems.objects.filter(
            productname=product.productnameid_id,
            productionid=product.productionid_id
        )
        if not stock_items:
            stock_items = Stockitems.objects.filter(productname=product.productnameid_id)
        return render(request, "product_detail.html", {"product": product, "stock_items": stock_items})
    return redirect("home")



def add_to_cart(request):
    if request.method == "POST":
        si_id = request.POST.get("si_id")
        if not si_id:
            messages.error(request, "Ошибка: Вы не выбрали размер товара.")
            return redirect("cart")
        si = Stockitems.objects.filter(stockitemsid=si_id).first()
        if si:
            cart = request.session.get("cart", {})
            si_in_cart = cart.get(si_id, 0)
            if si.countorders > si_in_cart:
                cart[si_id] = si_in_cart + 1
                request.session["cart"] = cart
                messages.success(request, "Товар добавлен в корзину.")
            else:
                messages.error(request, f"Ошибка: На складе больше нет этого товара. В наличии: {si.countorders} шт.")
    return redirect("cart")


def cart_view(request):
    cart = request.session.get('cart', {})
    items = []
    total = 0

    for si_id, cart_count in cart.items():
        si = Stockitems.objects.filter(stockitemsid=si_id).first()
        if si:
            product = Products.objects.filter(productnameid=si.productname, productionid=si.productionid).first()
            if product:
                price = float(product.discounted_price)
                items.append({"si": si, "count": cart_count, "sum": price * cart_count, "product": product})
                total += price * cart_count

    return render(request, 'cart.html', {'items': items, 'total': total})


def confirm_order(request):
    cart = request.session.get('cart', {})
    user_id = request.session.get('user_id')
    draft_order_id = request.session.get('draft_order_id')
    if not user_id:
        messages.error(request, "Для оформления заказа необходимо войти в систему.")
        return redirect("login")
    if request.method == 'POST' and cart:
        if draft_order_id:
            order = Orderdetails.objects.filter(orderdetailsid=draft_order_id).first()
            del request.session['draft_order_id']
        else:
            order = Orderdetails.objects.create(
                data="2027-06-01 00:00:00",
                userid_id=user_id,
                number=Orderdetails.objects.last().orderdetailsid + 1
            )

        for si_id, cart_count in cart.items():
            si = Stockitems.objects.filter(stockitemsid=si_id).first()
            if si:
                product = Products.objects.filter(productnameid=si.productname, productionid=si.productionid).first()
                if product:
                    Orders.objects.create(
                        orderdetailsid=order,
                        categoryid=product.categoryid,
                        productnameid=product.productnameid,
                        productionid=product.productionid,
                        ispolnenieid=si.ispolnenieid,
                        quantity=cart_count,
                        oneprice=product.discounted_price
                    )
                    si.countorders -= cart_count
                    si.save()

        request.session['cart'] = {}
        messages.success(request, "Заказ успешно оформлен! Спасибо за покупку.")
    return redirect("home")

def cancel_order(request):
    request.session["cart"] = {}
    return redirect("home")


def orders_list(request):
    user_role = request.session.get('user_role')
    if user_role not in ['Администратор', 'Менеджер']:
        messages.error(request, "Доступ запрещен. Только для Менеджера и Администратора.")
        return redirect("home")

    orders = Orderdetails.objects.all().order_by('-orderdetailsid')
    orders_data = []
    for order in orders:
        items = Orders.objects.filter(orderdetailsid=order)
        total_sum = sum(
            float(item.quantity) * float(item.oneprice) for item in items if item.quantity and item.oneprice)
        orders_data.append({
            'id': order.orderdetailsid,
            'number': order.number,
            'date': order.data,
            'user': order.userid,
            'total': total_sum,
            'items_count': items.count()
        })

    return render(request, 'orders_list.html', {'orders': orders_data})
def order_detail(request, order_id):
    order = Orderdetails.objects.filter(orderdetailsid=order_id).first()
    items = Orders.objects.filter(orderdetailsid=order)
    total = sum(float(i.quantity) * float(i.oneprice) for i in items)
    return render(request, 'order_detail.html', {'order': order, 'items': items, 'total': total})


def order_delete(request, order_id):
    order = Orderdetails.objects.filter(orderdetailsid=order_id).first()
    if order:
        items = Orders.objects.filter(orderdetailsid=order)
        for item in items:
            si = Stockitems.objects.filter(
                productname=item.productnameid.productnameid,
                ispolnenieid=item.ispolnenieid
            ).first()
            if si:
                si.countorders += item.quantity
                si.save()

        Orders.objects.filter(orderdetailsid=order).delete()
        order.delete()

    return redirect("orders_list")


def order_update_date(request, order_id):
    if request.session.get('user_role') != 'Администратор':
        return redirect("orders_list")

    order = Orderdetails.objects.filter(orderdetailsid=order_id).first()
    if request.method == "POST":
        new_date = request.POST.get("date")
        if new_date:
            order.data = new_date + " 00:00:00"
            order.save()
            messages.success(request, "Дата заказа успешно изменена!")
            return redirect("order_detail", order_id=order_id)

    return redirect("order_detail", order_id=order_id)


def order_add(request):
    if request.session.get('user_role') not in ['Администратор', 'Менеджер']:
        return redirect("home")

    if request.method == "POST":
        user_id = request.POST.get("user_id")
        order = Orderdetails.objects.create(
            data="2027-06-01 00:00:00",
            userid_id=user_id,
            number=Orderdetails.objects.last().orderdetailsid + 1
        )
        request.session['draft_order_id'] = order.orderdetailsid
        return redirect("home")
    users = Users.objects.all()
    return render(request, "order_add.html", {"users": users})
def order_item_delete(request, item_id):
    if request.session.get('user_role') != 'Администратор':
        return redirect("orders_list")

    item = Orders.objects.filter(orderid=item_id).first()
    if item:
        order_id = item.orderdetailsid.orderdetailsid
        si = Stockitems.objects.filter(productname=item.productnameid.productnameid, ispolnenieid=item.ispolnenieid).first()
        if si:
            si.countorders += item.quantity
            si.save()
        item.delete()
    return redirect("order_detail", order_id=order_id)