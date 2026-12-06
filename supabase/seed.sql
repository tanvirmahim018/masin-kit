-- Run after schema.sql. Prices/stock/delivery fees are PLACEHOLDERS: edit them in the admin panel.
insert into admins(email) values('tanvirhasan11223344@gmail.com') on conflict do nothing;
insert into settings(id,name,tag,note,wa,email,loc,bkash,dhaka,outside,logo,banner,qr) values(1,'MASIN KIT','Beyond the customize clothing lineup','Custom orders welcome – message us on WhatsApp','01328225615','tanvirhasan11223344@gmail.com','Shubornolota, Mirpur-1, Dhaka-1216','01328225615',80,130,'/img/logo.jpg','/img/banner.jpg','/img/qr.jpg') on conflict(id) do nothing;
insert into categories(id,name,sort) values('hoodie','Oversized Hoodies',0),('acid','Acid Wash Tees',1),('graphic','Graphic Tees',2) on conflict do nothing;
insert into products(name,cat,price,stock,sizes,descr,imgs) values
('Oversized Hoodie – Bottle Green','hoodie',1200,50,'{M,L,XL,2XL}','Oversized fit hoodie with kangaroo pocket and ribbed cuffs.','{/img/p1.jpg}'),
('Oversized Hoodie – Black','hoodie',1200,50,'{M,L,XL,2XL}','Oversized fit hoodie with kangaroo pocket and ribbed cuffs.','{/img/p2.jpg}'),
('Oversized Hoodie – Lavender','hoodie',1200,50,'{M,L,XL,2XL}','Oversized fit hoodie with kangaroo pocket and ribbed cuffs.','{/img/p3.jpg}'),
('Oversized Hoodie – Maroon','hoodie',1200,50,'{M,L,XL,2XL}','Oversized fit hoodie with kangaroo pocket and ribbed cuffs.','{/img/p4.jpg}'),
('Acid Wash Tee – Black','acid',650,50,'{M,L,XL}','Oversized drop-shoulder acid wash tee with a washed, one-of-a-kind finish.','{/img/p5.jpg}'),
('Acid Wash Tee – Brown','acid',650,50,'{M,L,XL}','Oversized drop-shoulder acid wash tee with a washed, one-of-a-kind finish.','{/img/p6.jpg}'),
('Jimny JB74 Graphic Tee','graphic',550,50,'{M,L,XL}','Premium print on a black regular-fit tee. Custom designs available on request.','{/img/p7.jpg}'),
('Evolution V Retro Tee','graphic',550,50,'{M,L,XL}','Premium print on a black regular-fit tee. Custom designs available on request.','{/img/p8.jpg}'),
('MX-5 Miata Tee','graphic',550,50,'{M,L,XL}','Premium print on a black regular-fit tee. Custom designs available on request.','{/img/p9.jpg}'),
('R/T Muscle Car Comic Tee','graphic',550,50,'{M,L,XL}','Premium print on a black regular-fit tee. Custom designs available on request.','{/img/p10.jpg}');
