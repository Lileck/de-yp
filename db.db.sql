BEGIN TRANSACTION;
CREATE TABLE IF NOT EXISTS "categorys" (
	"CategoryID"	INTEGER NOT NULL UNIQUE,
	"Category"	TEXT,
	PRIMARY KEY("CategoryID" AUTOINCREMENT)
);
CREATE TABLE IF NOT EXISTS "ispolnenies" (
	"IspolnenieID"	INTEGER NOT NULL UNIQUE,
	"Ispolnenie"	TEXT,
	PRIMARY KEY("IspolnenieID" AUTOINCREMENT)
);
CREATE TABLE IF NOT EXISTS "materials" (
	"MaterialID"	INTEGER NOT NULL UNIQUE,
	"Material"	TEXT,
	"MaterialDetails"	TEXT,
	PRIMARY KEY("MaterialID" AUTOINCREMENT)
);
CREATE TABLE IF NOT EXISTS "orderdetails" (
	"OrderDetailsID"	INTEGER NOT NULL UNIQUE,
	"Number"	INTEGER,
	"Data"	TEXT,
	"UserID"	INTEGER,
	PRIMARY KEY("OrderDetailsID" AUTOINCREMENT),
	FOREIGN KEY("UserID") REFERENCES "users"("UserID")
);
CREATE TABLE IF NOT EXISTS "orders" (
	"OrderID"	INTEGER NOT NULL UNIQUE,
	"OrderDetailsID"	INTEGER,
	"CategoryID"	INTEGER,
	"ProductNameID"	INTEGER,
	"ProductionID"	INTEGER,
	"IspolnenieID"	INTEGER,
	"Quantity"	INTEGER,
	"OnePrice"	REAL,
	PRIMARY KEY("OrderID" AUTOINCREMENT),
	FOREIGN KEY("CategoryID") REFERENCES "categorys"("CategoryID"),
	FOREIGN KEY("IspolnenieID") REFERENCES "ispolnenies"("IspolnenieID"),
	FOREIGN KEY("OrderDetailsID") REFERENCES "orderdetails"("OrderDetailsID"),
	FOREIGN KEY("ProductNameID") REFERENCES "productnames"("ProductNameID"),
	FOREIGN KEY("ProductionID") REFERENCES "productions"("ProductionID")
);
CREATE TABLE IF NOT EXISTS "productions" (
	"ProductionID"	INTEGER NOT NULL UNIQUE,
	"Production"	TEXT,
	PRIMARY KEY("ProductionID" AUTOINCREMENT)
);
CREATE TABLE IF NOT EXISTS "productnames" (
	"ProductNameID"	INTEGER NOT NULL UNIQUE,
	"ProductName"	TEXT,
	PRIMARY KEY("ProductNameID" AUTOINCREMENT)
);
CREATE TABLE IF NOT EXISTS "products" (
	"ProductID"	INTEGER NOT NULL UNIQUE,
	"Article"	TEXT,
	"CategoryID"	INTEGER,
	"SubCategoryID"	INTEGER,
	"Img"	TEXT,
	"ProductNameID"	INTEGER,
	"ProductionID"	INTEGER,
	"Description"	TEXT,
	"MaterialID"	INTEGER,
	"Price"	INTEGER,
	PRIMARY KEY("ProductID" AUTOINCREMENT),
	FOREIGN KEY("CategoryID") REFERENCES "categorys"("CategoryID"),
	FOREIGN KEY("MaterialID") REFERENCES "materials"("MaterialID"),
	FOREIGN KEY("ProductNameID") REFERENCES "productnames"("ProductNameID"),
	FOREIGN KEY("ProductionID") REFERENCES "productions"("ProductionID"),
	FOREIGN KEY("SubCategoryID") REFERENCES "subcategory"("SubCategoryID")
);
CREATE TABLE IF NOT EXISTS "roles" (
	"RoleID"	INTEGER NOT NULL UNIQUE,
	"Role"	TEXT,
	PRIMARY KEY("RoleID" AUTOINCREMENT)
);
CREATE TABLE IF NOT EXISTS "stockItems" (
	"StockItemsID"	INTEGER NOT NULL UNIQUE,
	"ProductName"	INTEGER,
	"ProductionID"	INTEGER,
	"IspolnenieID"	INTEGER,
	"CountOrders"	INTEGER,
	PRIMARY KEY("StockItemsID" AUTOINCREMENT),
	FOREIGN KEY("IspolnenieID") REFERENCES "ispolnenies"("IspolnenieID"),
	FOREIGN KEY("ProductionID") REFERENCES "productions"("ProductionID")
);
CREATE TABLE IF NOT EXISTS "subcategory" (
	"SubCategoryID"	INTEGER NOT NULL UNIQUE,
	"SubCategory"	TEXT,
	PRIMARY KEY("SubCategoryID" AUTOINCREMENT)
);
CREATE TABLE IF NOT EXISTS "users" (
	"UserID"	INTEGER NOT NULL UNIQUE,
	"FirstName"	TEXT,
	"Name"	TEXT,
	"LastName"	TEXT,
	"Login"	TEXT,
	"RoleID"	INTEGER,
	PRIMARY KEY("UserID" AUTOINCREMENT),
	FOREIGN KEY("RoleID") REFERENCES "roles"("RoleID")
);
INSERT INTO "categorys" VALUES (1,'Рюкзаки');
INSERT INTO "categorys" VALUES (2,'Укрытия');
INSERT INTO "categorys" VALUES (3,'Спальное снаряжение');
INSERT INTO "ispolnenies" VALUES (1,'12 л');
INSERT INTO "ispolnenies" VALUES (2,'15 л');
INSERT INTO "ispolnenies" VALUES (3,'20 л');
INSERT INTO "ispolnenies" VALUES (4,'25 л');
INSERT INTO "ispolnenies" VALUES (5,'18 л');
INSERT INTO "ispolnenies" VALUES (6,'22 л');
INSERT INTO "ispolnenies" VALUES (7,'28 л');
INSERT INTO "ispolnenies" VALUES (8,'30 л');
INSERT INTO "ispolnenies" VALUES (9,'35 л');
INSERT INTO "ispolnenies" VALUES (10,'40 л');
INSERT INTO "ispolnenies" VALUES (11,'45 л');
INSERT INTO "ispolnenies" VALUES (12,'50 л');
INSERT INTO "ispolnenies" VALUES (13,'60 л');
INSERT INTO "ispolnenies" VALUES (14,'70 л');
INSERT INTO "ispolnenies" VALUES (15,'80 л');
INSERT INTO "ispolnenies" VALUES (16,'95 л');
INSERT INTO "ispolnenies" VALUES (17,'1 место');
INSERT INTO "ispolnenies" VALUES (18,'2 места');
INSERT INTO "ispolnenies" VALUES (19,'3 места');
INSERT INTO "ispolnenies" VALUES (20,'4 места');
INSERT INTO "ispolnenies" VALUES (21,'5 мест');
INSERT INTO "ispolnenies" VALUES (22,'6 мест');
INSERT INTO "ispolnenies" VALUES (23,'8 мест');
INSERT INTO "ispolnenies" VALUES (24,'10 мест');
INSERT INTO "ispolnenies" VALUES (25,'160 см');
INSERT INTO "ispolnenies" VALUES (26,'175 см');
INSERT INTO "ispolnenies" VALUES (27,'190 см');
INSERT INTO "ispolnenies" VALUES (28,'170 см');
INSERT INTO "ispolnenies" VALUES (29,'185 см');
INSERT INTO "ispolnenies" VALUES (30,'200 см');
INSERT INTO "ispolnenies" VALUES (31,'150 см');
INSERT INTO "ispolnenies" VALUES (32,'165 см');
INSERT INTO "ispolnenies" VALUES (33,'180 см');
INSERT INTO "ispolnenies" VALUES (34,'195 см');
INSERT INTO "ispolnenies" VALUES (35,'210 см');
INSERT INTO "materials" VALUES (1,'Полиэстер 420D','сетчатая подкладка');
INSERT INTO "materials" VALUES (2,'Нейлон 210D рипстоп','эластичный шнур');
INSERT INTO "materials" VALUES (3,'Полиэстер 450D','сетка');
INSERT INTO "materials" VALUES (4,'Полиэстер с полиуретановой пропиткой','не указан');
INSERT INTO "materials" VALUES (5,'Нейлон 330D','полиэстер');
INSERT INTO "materials" VALUES (6,'Нейлон 420D','сетка');
INSERT INTO "materials" VALUES (7,'Полиэстер 600D','алюминиевые латы');
INSERT INTO "materials" VALUES (8,'Нейлон рипстоп 420D','не указан');
INSERT INTO "materials" VALUES (9,'Нейлон 500D','вспененный полиэтилен');
INSERT INTO "materials" VALUES (10,'Полиэстер 600D','алюминиевые латы');
INSERT INTO "materials" VALUES (11,'Полиэстер 68D','дуги из алюминия');
INSERT INTO "materials" VALUES (12,'Полиэстер 75D','дуги из дюралюминия');
INSERT INTO "materials" VALUES (13,'Силиконизированный нейлон','алюминий');
INSERT INTO "materials" VALUES (14,'Полиэстер 75D','алюминий');
INSERT INTO "materials" VALUES (15,'Полиэстер 190T','стальной каркас');
INSERT INTO "materials" VALUES (16,'Нейлон 70D с пропиткой','алюминий');
INSERT INTO "materials" VALUES (17,'Полиэстер рипстоп','полиуретановое покрытие');
INSERT INTO "materials" VALUES (18,'Нейлон 70D','стропа');
INSERT INTO "materials" VALUES (19,'Полиэстер 210T с пропиткой','не указан');
INSERT INTO "materials" VALUES (20,'Силиконизированный нейлон 40D','не указан');
INSERT INTO "materials" VALUES (21,'Полиэстер 300D','стальные стойки');
INSERT INTO "materials" VALUES (22,'Нейлон 40D','полиэфирное волокно');
INSERT INTO "materials" VALUES (23,'Полиэстер рипстоп','синтетический пух');
INSERT INTO "materials" VALUES (24,'Полиэстер 190T','полая синтетическая нить');
INSERT INTO "materials" VALUES (25,'Нейлон 30D','микроволокно');
INSERT INTO "materials" VALUES (26,'Полиэстер 210T','холлофайбер');
INSERT INTO "materials" VALUES (27,'Вспененный полиэтилен','не указан');
INSERT INTO "materials" VALUES (28,'Нейлон 40D','термополиуретан');
INSERT INTO "materials" VALUES (29,'Полиэстер 75D','открытоячеистая пена');
INSERT INTO "materials" VALUES (30,'Двухслойный вспененный полиэтилен','не указан');
INSERT INTO "materials" VALUES (31,'Нейлон 30D','термополиуретан');
INSERT INTO "orderdetails" VALUES (1,7001,'2027-04-12',12);
INSERT INTO "orderdetails" VALUES (2,7002,'2027-04-30',13);
INSERT INTO "orderdetails" VALUES (3,7003,'2027-05-01',14);
INSERT INTO "orderdetails" VALUES (4,7004,'2027-05-04',15);
INSERT INTO "orderdetails" VALUES (5,7005,'2027-05-10',16);
INSERT INTO "orderdetails" VALUES (6,7006,'2027-05-16',17);
INSERT INTO "orderdetails" VALUES (7,7007,'2027-05-24',18);
INSERT INTO "orderdetails" VALUES (8,7008,'2027-05-31',19);
INSERT INTO "orderdetails" VALUES (9,7009,'2027-06-01',20);
INSERT INTO "orderdetails" VALUES (10,7010,'2027-06-01',12);
INSERT INTO "orders" VALUES (1,1,1,1,1,1,1,3490.0);
INSERT INTO "orders" VALUES (2,1,2,11,5,18,2,11200.0);
INSERT INTO "orders" VALUES (3,1,3,27,1,30,1,1890.0);
INSERT INTO "orders" VALUES (4,2,1,3,3,6,2,3860.0);
INSERT INTO "orders" VALUES (5,2,2,18,8,23,1,5680.0);
INSERT INTO "orders" VALUES (6,2,3,24,1,31,1,5930.0);
INSERT INTO "orders" VALUES (7,3,1,2,2,4,1,4280.0);
INSERT INTO "orders" VALUES (8,3,1,6,4,9,1,8880.0);
INSERT INTO "orders" VALUES (9,3,2,13,4,18,2,22490.0);
INSERT INTO "orders" VALUES (10,4,1,4,1,3,1,5120.0);
INSERT INTO "orders" VALUES (11,4,1,10,4,15,2,14850.0);
INSERT INTO "orders" VALUES (12,4,3,23,5,30,1,8950.0);
INSERT INTO "orders" VALUES (13,5,2,11,5,18,2,11200.0);
INSERT INTO "orders" VALUES (14,5,2,14,7,20,1,13560.0);
INSERT INTO "orders" VALUES (15,5,2,17,6,18,1,4200.0);
INSERT INTO "orders" VALUES (16,6,1,7,5,14,1,12490.0);
INSERT INTO "orders" VALUES (17,6,2,15,8,20,1,26900.0);
INSERT INTO "orders" VALUES (18,6,3,22,7,26,2,7680.0);
INSERT INTO "orders" VALUES (19,7,1,9,3,13,1,13760.0);
INSERT INTO "orders" VALUES (20,7,2,19,3,22,2,6480.0);
INSERT INTO "orders" VALUES (21,7,3,28,2,30,1,4970.0);
INSERT INTO "orders" VALUES (22,8,1,6,4,10,2,8880.0);
INSERT INTO "orders" VALUES (23,8,2,21,8,24,1,9820.0);
INSERT INTO "orders" VALUES (24,8,3,25,7,26,1,9280.0);
INSERT INTO "orders" VALUES (25,9,1,5,2,8,1,3562.5);
INSERT INTO "orders" VALUES (26,9,2,12,6,18,1,11880.0);
INSERT INTO "orders" VALUES (27,9,3,30,6,26,2,990.0);
INSERT INTO "orders" VALUES (28,10,1,8,1,10,1,8235.0);
INSERT INTO "orders" VALUES (29,10,2,20,2,18,2,3877.5);
INSERT INTO "orders" VALUES (30,10,3,26,3,35,1,4680.0);
INSERT INTO "productions" VALUES (1,'Лесная артель');
INSERT INTO "productions" VALUES (2,'Речной берег');
INSERT INTO "productions" VALUES (3,'Земляника');
INSERT INTO "productions" VALUES (4,'Скальный двор');
INSERT INTO "productions" VALUES (5,'Белый склон');
INSERT INTO "productions" VALUES (6,'Вольный ветер');
INSERT INTO "productions" VALUES (7,'Северная нить');
INSERT INTO "productions" VALUES (8,'Тихий лагерь');
INSERT INTO "productnames" VALUES (1,'Рюкзак «Мох»');
INSERT INTO "productnames" VALUES (2,'Рюкзак «Быстрина»');
INSERT INTO "productnames" VALUES (3,'Рюкзак «Листопад»');
INSERT INTO "productnames" VALUES (4,'Рюкзак «Черника»');
INSERT INTO "productnames" VALUES (5,'Рюкзак «Зарница»');
INSERT INTO "productnames" VALUES (6,'Рюкзак «Перевал»');
INSERT INTO "productnames" VALUES (7,'Рюкзак «Горизонт»');
INSERT INTO "productnames" VALUES (8,'Рюкзак «Лесник»');
INSERT INTO "productnames" VALUES (9,'Рюкзак «Рассвет»');
INSERT INTO "productnames" VALUES (10,'Рюкзак «Камень»');
INSERT INTO "productnames" VALUES (11,'Палатка «Роща»');
INSERT INTO "productnames" VALUES (12,'Палатка «Песчаник»');
INSERT INTO "productnames" VALUES (13,'Палатка «Седловина»');
INSERT INTO "productnames" VALUES (14,'Палатка «Уголёк»');
INSERT INTO "productnames" VALUES (15,'Палатка «Слобода»');
INSERT INTO "productnames" VALUES (16,'Палатка «Ельник»');
INSERT INTO "productnames" VALUES (17,'Тент «Жнивьё»');
INSERT INTO "productnames" VALUES (18,'Тент «Поляна»');
INSERT INTO "productnames" VALUES (19,'Тент «Терракота»');
INSERT INTO "productnames" VALUES (20,'Тент «Стриж»');
INSERT INTO "productnames" VALUES (21,'Тент «Дюна»');
INSERT INTO "productnames" VALUES (22,'Спальник «Озеро»');
INSERT INTO "productnames" VALUES (23,'Спальник «Костёр»');
INSERT INTO "productnames" VALUES (24,'Спальник «Опушка»');
INSERT INTO "productnames" VALUES (25,'Спальник «Сумерки»');
INSERT INTO "productnames" VALUES (26,'Спальник «Морошка»');
INSERT INTO "productnames" VALUES (27,'Коврик «Лишайник»');
INSERT INTO "productnames" VALUES (28,'Коврик «Волна»');
INSERT INTO "productnames" VALUES (29,'Коврик «Глина»');
INSERT INTO "productnames" VALUES (30,'Коврик «Олива»');
INSERT INTO "productnames" VALUES (31,'Коврик «Слива»');
INSERT INTO "products" VALUES (1,'TR-001',1,1,'TR-001.png',1,1,'Компактный рюкзак с округлой молнией и мягкими лямками для коротких выходов.',1,3490);
INSERT INTO "products" VALUES (2,'TR-002',1,1,'TR-002.png',2,2,'Передняя эластичная шнуровка удерживает ветровку на переходе.',2,4280);
INSERT INTO "products" VALUES (3,'TR-003',1,1,'TR-003.png',3,3,'Боковые карманы для фляг и передний карман с изогнутой молнией.',3,3860);
INSERT INTO "products" VALUES (4,'TR-004',1,1,'TR-004.png',4,1,'Вход в основное отделение сворачивается и фиксируется ремнём.',4,5120);
INSERT INTO "products" VALUES (5,'TR-005',1,1,'TR-005.png',5,2,'Основное отделение открывается по периметру для удобной укладки вещей.',5,4750);
INSERT INTO "products" VALUES (6,'TR-006',1,2,'TR-006.png',6,4,'Верхний клапан и фронтальный сетчатый карман для вещей в дороге.',6,8880);
INSERT INTO "products" VALUES (7,'TR-007',1,2,'TR-007.png',7,5,'Два объёмных боковых кармана и регулируемая спинка.',7,12490);
INSERT INTO "products" VALUES (8,'TR-008',1,2,'TR-008.png',8,1,'Сворачиваемая горловина защищает содержимое от брызг.',8,10980);
INSERT INTO "products" VALUES (9,'TR-009',1,2,'TR-009.png',9,3,'Клапан регулируется по высоте, на поясном ремне предусмотрены карманы.',9,13760);
INSERT INTO "products" VALUES (10,'TR-010',1,2,'TR-010.png',10,4,'Боковые стяжки фиксируют груз, широкий пояс распределяет нагрузку.',7,14850);
INSERT INTO "products" VALUES (11,'TR-011',2,3,'TR-011.png',11,5,'Самонесущая полусфера с перекрёстными дугами и тамбуром.',11,11200);
INSERT INTO "products" VALUES (12,'TR-012',2,3,'TR-012.png',12,6,'Туннельная конструкция на трёх дугах с торцевым входом.',12,15840);
INSERT INTO "products" VALUES (13,'TR-013',2,3,'TR-013.png',13,4,'Низкий купол с перекрёстными дугами и тамбуром для снаряжения.',13,22490);
INSERT INTO "products" VALUES (14,'TR-014',2,3,'TR-014.png',14,7,'Двухслойная полусфера с боковым тамбуром.',12,13560);
INSERT INTO "products" VALUES (15,'TR-015',2,3,'TR-015.png',15,8,'Высокая кемпинговая палатка с почти вертикальными стенками.',15,26900);
INSERT INTO "products" VALUES (16,'TR-016',2,3,'TR-016.png',16,5,'Туннельная палатка с удлинённым передним тамбуром для рюкзаков.',16,18700);
INSERT INTO "products" VALUES (17,'TR-017',2,4,'TR-017.png',17,6,'Прямоугольное полотнище для двускатной установки между опорами.',17,4200);
INSERT INTO "products" VALUES (18,'TR-018',2,4,'TR-018.png',18,8,'Шестиугольный тент с усиленными точками крепления растяжек.',18,5680);
INSERT INTO "products" VALUES (19,'TR-019',2,4,'TR-019.png',19,3,'Квадратный тент с центральной петлёй можно установить домиком.',19,6480);
INSERT INTO "products" VALUES (20,'TR-020',2,4,'TR-020.png',20,2,'Ромбовидное укрытие с двумя основными точками подвеса.',20,5170);
INSERT INTO "products" VALUES (21,'TR-021',2,4,'TR-021.png',21,8,'Широкий групповой навес на четырёх опорах.',21,9820);
INSERT INTO "products" VALUES (22,'TR-022',3,5,'TR-022.png',22,7,'Кокон с капюшоном и поперечными секциями утеплителя.',22,7680);
INSERT INTO "products" VALUES (23,'TR-023',3,5,'TR-023.png',23,5,'Тёплый кокон с диагональной стёжкой и планкой вдоль молнии.',17,8950);
INSERT INTO "products" VALUES (24,'TR-024',3,5,'TR-024.png',24,1,'Прямоугольный мешок расстёгивается в одеяло.',15,5930);
INSERT INTO "products" VALUES (25,'TR-025',3,5,'TR-025.png',25,7,'Зауженный кокон с регулируемым капюшоном и мягкой подкладкой.',25,9280);
INSERT INTO "products" VALUES (26,'TR-026',3,5,'TR-026.png',26,3,'Мешок-одеяло с боковой молнией и карманом для мелочей.',26,6240);
INSERT INTO "products" VALUES (27,'TR-027',3,6,'TR-027.png',27,1,'Ячеистый складной коврик собирается гармошкой.',27,1890);
INSERT INTO "products" VALUES (28,'TR-028',3,6,'TR-028.png',28,2,'Надувной прямоугольный коврик с поперечными камерами и клапаном.',22,4970);
INSERT INTO "products" VALUES (29,'TR-029',3,6,'TR-029.png',29,8,'Самонадувающийся коврик с округлыми углами и поворотным клапаном.',12,5460);
INSERT INTO "products" VALUES (30,'TR-030',3,6,'TR-030.png',30,6,'Гладкий пенополиэтиленовый коврик сворачивается в рулон.',30,1320);
INSERT INTO "products" VALUES (31,'TR-031',3,6,NULL,31,7,'Зауженный надувной коврик с продольными камерами.',25,6480);
INSERT INTO "roles" VALUES (1,'Администратор');
INSERT INTO "roles" VALUES (2,'Менеджер');
INSERT INTO "roles" VALUES (3,'Авторизованный пользователь');
INSERT INTO "stockItems" VALUES (1,1,1,1,0);
INSERT INTO "stockItems" VALUES (2,1,1,2,0);
INSERT INTO "stockItems" VALUES (3,1,1,3,0);
INSERT INTO "stockItems" VALUES (4,2,2,2,0);
INSERT INTO "stockItems" VALUES (5,2,2,3,1);
INSERT INTO "stockItems" VALUES (6,2,2,4,2);
INSERT INTO "stockItems" VALUES (7,3,3,5,0);
INSERT INTO "stockItems" VALUES (8,3,3,6,2);
INSERT INTO "stockItems" VALUES (9,3,3,7,1);
INSERT INTO "stockItems" VALUES (10,4,1,3,1);
INSERT INTO "stockItems" VALUES (11,4,1,4,1);
INSERT INTO "stockItems" VALUES (12,4,1,8,2);
INSERT INTO "stockItems" VALUES (13,5,2,6,1);
INSERT INTO "stockItems" VALUES (14,5,2,7,2);
INSERT INTO "stockItems" VALUES (15,5,2,8,2);
INSERT INTO "stockItems" VALUES (16,6,4,9,1);
INSERT INTO "stockItems" VALUES (17,6,4,10,2);
INSERT INTO "stockItems" VALUES (18,6,4,11,3);
INSERT INTO "stockItems" VALUES (19,7,5,12,5);
INSERT INTO "stockItems" VALUES (20,7,5,13,4);
INSERT INTO "stockItems" VALUES (21,7,5,14,2);
INSERT INTO "stockItems" VALUES (22,8,1,10,2);
INSERT INTO "stockItems" VALUES (23,8,1,12,1);
INSERT INTO "stockItems" VALUES (24,8,1,13,8);
INSERT INTO "stockItems" VALUES (25,9,3,13,3);
INSERT INTO "stockItems" VALUES (26,9,3,14,9);
INSERT INTO "stockItems" VALUES (27,9,3,15,5);
INSERT INTO "stockItems" VALUES (28,10,4,14,4);
INSERT INTO "stockItems" VALUES (29,10,4,15,7);
INSERT INTO "stockItems" VALUES (30,10,4,16,8);
INSERT INTO "stockItems" VALUES (31,11,5,17,2);
INSERT INTO "stockItems" VALUES (32,11,5,18,4);
INSERT INTO "stockItems" VALUES (33,11,5,19,6);
INSERT INTO "stockItems" VALUES (34,12,6,18,0);
INSERT INTO "stockItems" VALUES (35,12,6,19,1);
INSERT INTO "stockItems" VALUES (36,12,6,20,0);
INSERT INTO "stockItems" VALUES (37,13,4,17,8);
INSERT INTO "stockItems" VALUES (38,13,4,18,6);
INSERT INTO "stockItems" VALUES (39,13,4,19,5);
INSERT INTO "stockItems" VALUES (40,14,7,18,3);
INSERT INTO "stockItems" VALUES (41,14,7,19,1);
INSERT INTO "stockItems" VALUES (42,14,7,20,2);
INSERT INTO "stockItems" VALUES (43,15,8,20,1);
INSERT INTO "stockItems" VALUES (44,15,8,21,3);
INSERT INTO "stockItems" VALUES (45,15,8,22,2);
INSERT INTO "stockItems" VALUES (46,16,5,18,12);
INSERT INTO "stockItems" VALUES (47,16,5,19,2);
INSERT INTO "stockItems" VALUES (48,16,5,20,1);
INSERT INTO "stockItems" VALUES (49,17,6,18,4);
INSERT INTO "stockItems" VALUES (50,17,6,20,2);
INSERT INTO "stockItems" VALUES (51,17,6,22,7);
INSERT INTO "stockItems" VALUES (52,18,8,20,0);
INSERT INTO "stockItems" VALUES (53,18,8,22,2);
INSERT INTO "stockItems" VALUES (54,18,8,23,0);
INSERT INTO "stockItems" VALUES (55,19,3,20,4);
INSERT INTO "stockItems" VALUES (56,19,3,22,1);
INSERT INTO "stockItems" VALUES (57,19,3,23,7);
INSERT INTO "stockItems" VALUES (58,20,2,17,2);
INSERT INTO "stockItems" VALUES (59,20,2,18,0);
INSERT INTO "stockItems" VALUES (60,20,2,19,4);
INSERT INTO "stockItems" VALUES (61,21,8,22,1);
INSERT INTO "stockItems" VALUES (62,21,8,23,4);
INSERT INTO "stockItems" VALUES (63,21,8,24,3);
INSERT INTO "stockItems" VALUES (64,22,7,25,4);
INSERT INTO "stockItems" VALUES (65,22,7,26,5);
INSERT INTO "stockItems" VALUES (66,22,7,27,3);
INSERT INTO "stockItems" VALUES (67,23,5,28,0);
INSERT INTO "stockItems" VALUES (68,23,5,29,1);
INSERT INTO "stockItems" VALUES (69,23,5,30,3);
INSERT INTO "stockItems" VALUES (70,24,1,31,10);
INSERT INTO "stockItems" VALUES (71,24,1,32,6);
INSERT INTO "stockItems" VALUES (72,24,1,33,2);
INSERT INTO "stockItems" VALUES (73,25,7,26,1);
INSERT INTO "stockItems" VALUES (74,25,7,34,7);
INSERT INTO "stockItems" VALUES (75,25,7,35,5);
INSERT INTO "stockItems" VALUES (76,26,3,33,2);
INSERT INTO "stockItems" VALUES (77,26,3,30,1);
INSERT INTO "stockItems" VALUES (78,26,3,35,0);
INSERT INTO "stockItems" VALUES (79,27,1,25,4);
INSERT INTO "stockItems" VALUES (80,27,1,33,6);
INSERT INTO "stockItems" VALUES (81,27,1,30,2);
INSERT INTO "stockItems" VALUES (82,28,2,32,3);
INSERT INTO "stockItems" VALUES (83,28,2,29,6);
INSERT INTO "stockItems" VALUES (84,28,2,30,2);
INSERT INTO "stockItems" VALUES (85,29,8,28,2);
INSERT INTO "stockItems" VALUES (86,29,8,27,8);
INSERT INTO "stockItems" VALUES (87,29,8,35,7);
INSERT INTO "stockItems" VALUES (88,30,6,31,2);
INSERT INTO "stockItems" VALUES (89,30,6,26,9);
INSERT INTO "stockItems" VALUES (90,30,6,34,5);
INSERT INTO "stockItems" VALUES (91,31,7,33,3);
INSERT INTO "stockItems" VALUES (92,31,7,30,7);
INSERT INTO "subcategory" VALUES (1,'Однодневные рюкзаки');
INSERT INTO "subcategory" VALUES (2,'Треккинговые рюкзаки');
INSERT INTO "subcategory" VALUES (3,'Палатки');
INSERT INTO "subcategory" VALUES (4,'Тенты');
INSERT INTO "subcategory" VALUES (5,'Спальные мешки');
INSERT INTO "subcategory" VALUES (6,'Коврики');
INSERT INTO "users" VALUES (1,'Белов','Максим','Андреевич','m.belov',1);
INSERT INTO "users" VALUES (2,'Смирнова','Алёна','Игоревна','a.smirnova',1);
INSERT INTO "users" VALUES (3,'Ушаков','Роман','Олегович','r.ushakov',1);
INSERT INTO "users" VALUES (4,'Громова','Тамара','Ильинична','t.gromova',1);
INSERT INTO "users" VALUES (5,'Носова','Ольга','Павловна','o.nosova',2);
INSERT INTO "users" VALUES (6,'Ефимов','Глеб','Петрович','g.efimov',2);
INSERT INTO "users" VALUES (7,'Кирсанов','Вадим','Ильич','v.kirsanov',2);
INSERT INTO "users" VALUES (8,'Миронова','Вера','Юрьевна','v.mironova',2);
INSERT INTO "users" VALUES (9,'Мазур','Лев','Антонович','l.mazur',2);
INSERT INTO "users" VALUES (10,'Синицына','Марина','Даниловна','m.sinitsyna',2);
INSERT INTO "users" VALUES (11,'Чернов','Андрей','Борисович','a.chernov',2);
INSERT INTO "users" VALUES (12,'Дроздова','Лидия','Викторовна','l.drozdova',3);
INSERT INTO "users" VALUES (13,'Сафонов','Павел','Григорьевич','p.safonov',3);
INSERT INTO "users" VALUES (14,'Тихонова','Анна','Дмитриевна','a.tikhonova',3);
INSERT INTO "users" VALUES (15,'Зимин','Олег','Романович','o.zimin',3);
INSERT INTO "users" VALUES (16,'Корнева','Инга','Олеговна','i.korneva',3);
INSERT INTO "users" VALUES (17,'Власов','Иван','Денисович','i.vlasov',3);
INSERT INTO "users" VALUES (18,'Горина','Ирина','Владимировна','i.gorina',3);
INSERT INTO "users" VALUES (19,'Давыдов','Артур','Витальевич','a.davydov',3);
INSERT INTO "users" VALUES (20,'Борисова','Нина','Сергеевна','n.borisova',3);
COMMIT;
