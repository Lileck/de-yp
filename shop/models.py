# This is an auto-generated Django model module.
# You'll have to do the following manually to clean this up:
#   * Rearrange models' order
#   * Make sure each model has one field with primary_key=True
#   * Make sure each ForeignKey and OneToOneField has `on_delete` set to the desired behavior
#   * Remove `managed = False` lines if you wish to allow Django to create, modify, and delete the table
# Feel free to rename the models, but don't rename db_table values or field names.
from django.db import models


class Categorys(models.Model):
    categoryid = models.AutoField(db_column='CategoryID', primary_key=True)  # Field name made lowercase.
    category = models.TextField(db_column='Category', blank=True, null=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'categorys'


class Ispolnenies(models.Model):
    ispolnenieid = models.AutoField(db_column='IspolnenieID', primary_key=True)  # Field name made lowercase.
    ispolnenie = models.TextField(db_column='Ispolnenie', blank=True, null=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'ispolnenies'


class Materials(models.Model):
    materialid = models.AutoField(db_column='MaterialID', primary_key=True)  # Field name made lowercase.
    material = models.TextField(db_column='Material', blank=True, null=True)  # Field name made lowercase.
    materialdetails = models.TextField(db_column='MaterialDetails', blank=True, null=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'materials'


class Orderdetails(models.Model):
    orderdetailsid = models.AutoField(db_column='OrderDetailsID', primary_key=True)  # Field name made lowercase.
    number = models.IntegerField(db_column='Number', blank=True, null=True)  # Field name made lowercase.
    data = models.TextField(db_column='Data', blank=True, null=True)  # Field name made lowercase.
    userid = models.ForeignKey('Users', models.DO_NOTHING, db_column='UserID', blank=True, null=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'orderdetails'


class Orders(models.Model):
    orderid = models.AutoField(db_column='OrderID', primary_key=True)  # Field name made lowercase.
    orderdetailsid = models.ForeignKey(Orderdetails, models.DO_NOTHING, db_column='OrderDetailsID', blank=True, null=True)  # Field name made lowercase.
    categoryid = models.ForeignKey(Categorys, models.DO_NOTHING, db_column='CategoryID', blank=True, null=True)  # Field name made lowercase.
    productnameid = models.ForeignKey('Productnames', models.DO_NOTHING, db_column='ProductNameID', blank=True, null=True)  # Field name made lowercase.
    productionid = models.ForeignKey('Productions', models.DO_NOTHING, db_column='ProductionID', blank=True, null=True)  # Field name made lowercase.
    ispolnenieid = models.ForeignKey(Ispolnenies, models.DO_NOTHING, db_column='IspolnenieID', blank=True, null=True)  # Field name made lowercase.
    quantity = models.IntegerField(db_column='Quantity', blank=True, null=True)  # Field name made lowercase.
    oneprice = models.FloatField(db_column='OnePrice', blank=True, null=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'orders'


class Productions(models.Model):
    productionid = models.AutoField(db_column='ProductionID', primary_key=True)  # Field name made lowercase.
    production = models.TextField(db_column='Production', blank=True, null=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'productions'


class Productnames(models.Model):
    productnameid = models.AutoField(db_column='ProductNameID', primary_key=True)  # Field name made lowercase.
    productname = models.TextField(db_column='ProductName', blank=True, null=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'productnames'


class Products(models.Model):
    productid = models.AutoField(db_column='ProductID', primary_key=True)  # Field name made lowercase.
    article = models.TextField(db_column='Article', blank=True, null=True)  # Field name made lowercase.
    categoryid = models.ForeignKey(Categorys, models.DO_NOTHING, db_column='CategoryID', blank=True, null=True)  # Field name made lowercase.
    subcategoryid = models.ForeignKey('Subcategory', models.DO_NOTHING, db_column='SubCategoryID', blank=True, null=True)  # Field name made lowercase.
    img = models.TextField(db_column='Img', blank=True, null=True)  # Field name made lowercase.
    productnameid = models.ForeignKey(Productnames, models.DO_NOTHING, db_column='ProductNameID', blank=True, null=True)  # Field name made lowercase.
    productionid = models.ForeignKey(Productions, models.DO_NOTHING, db_column='ProductionID', blank=True, null=True)  # Field name made lowercase.
    description = models.TextField(db_column='Description', blank=True, null=True)  # Field name made lowercase.
    materialid = models.ForeignKey(Materials, models.DO_NOTHING, db_column='MaterialID', blank=True, null=True)  # Field name made lowercase.
    price = models.IntegerField(db_column='Price', blank=True, null=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'products'

    @property
    def count(self):
        total = Stockitems.objects.filter(
            productname=self.productnameid_id,
            productionid=self.productionid_id,
        ).aggregate(total=models.Sum('countorders'))['total']
        return total or 0

    @property
    def count_as_word(self):
        if self.count > 5:
            return "Много"
        return "Мало"

    @property
    def bg_color(self):
        if self.count <= 3:
            return "#FFC5AD"
        return ""

    @property
    def discounted_price(self):
        if Orders.objects.filter(
                productnameid=self.productnameid_id,
                orderdetailsid__data__range=("2027-05-01", "2027-05-31"),
        ).exists():
            return self.price or 0
        discounted = (self.price or 0) * 0.75
        return f"{discounted:.2f}"


class Roles(models.Model):
    roleid = models.AutoField(db_column='RoleID', primary_key=True)  # Field name made lowercase.
    role = models.TextField(db_column='Role', blank=True, null=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'roles'


class Stockitems(models.Model):
    stockitemsid = models.AutoField(db_column='StockItemsID', primary_key=True)  # Field name made lowercase.
    productname = models.IntegerField(db_column='ProductName', blank=True, null=True)  # Field name made lowercase.
    productionid = models.ForeignKey(Productions, models.DO_NOTHING, db_column='ProductionID', blank=True, null=True)  # Field name made lowercase.
    ispolnenieid = models.ForeignKey(Ispolnenies, models.DO_NOTHING, db_column='IspolnenieID', blank=True, null=True)  # Field name made lowercase.
    countorders = models.IntegerField(db_column='CountOrders', blank=True, null=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'stockItems'


class Subcategory(models.Model):
    subcategoryid = models.AutoField(db_column='SubCategoryID', primary_key=True)  # Field name made lowercase.
    subcategory = models.TextField(db_column='SubCategory', blank=True, null=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'subcategory'


class Users(models.Model):
    userid = models.AutoField(db_column='UserID', primary_key=True)  # Field name made lowercase.
    firstname = models.TextField(db_column='FirstName', blank=True, null=True)  # Field name made lowercase.
    name = models.TextField(db_column='Name', blank=True, null=True)  # Field name made lowercase.
    lastname = models.TextField(db_column='LastName', blank=True, null=True)  # Field name made lowercase.
    login = models.TextField(db_column='Login', blank=True, null=True)  # Field name made lowercase.
    roleid = models.ForeignKey(Roles, models.DO_NOTHING, db_column='RoleID', blank=True, null=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'users'
