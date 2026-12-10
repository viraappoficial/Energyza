-- Trabalhos realizados: letreiro luminoso em LED (fachada de escritório). Edite ou apague em Painel > Trabalhos.
insert into public.works (title, description, static_src, sort_order)
select v.title, v.description, v.src, (select coalesce(max(sort_order), 0) from public.works) + v.n
from (values
  (1, 'Letreiro luminoso em LED', 'Fachada de escritório · Maringá/PR', '/obras/letreiro-led-advocacia-1.jpg'),
  (2, 'Letreiro em LED aceso à noite', 'Fachada de escritório · Maringá/PR', '/obras/letreiro-led-advocacia-2.jpg'),
  (3, 'Letras iluminadas em LED', 'Fachada de escritório · Maringá/PR', '/obras/letreiro-led-advocacia-3.jpg'),
  (4, 'Fachada com letreiro iluminado', 'Fachada de escritório · Maringá/PR', '/obras/letreiro-led-advocacia-4.jpg'),
  (5, 'Letreiro e logotipo em relevo com LED', 'Fachada de escritório · Maringá/PR', '/obras/letreiro-led-advocacia-5.jpg')
) as v(n, title, description, src)
where not exists (select 1 from public.works w where w.static_src = v.src);
