-- Grade 4/5 primary and grade 1 preparatory are free.
-- Remaining grades increase in price; languages have a small premium.
-- Foundation courses are free for grades 4/5 primary and grade 1 prep; otherwise half the main-course price.
update public.courses
set price = case
  when (stage='primary' and grade in (4,5)) or (stage='prep' and grade=1) then 0
  when stage='primary' and grade=6 and track='general' then 110
  when stage='primary' and grade=6 and track='languages' then 125
  when stage='prep' and grade=2 and track='general' then 140
  when stage='prep' and grade=2 and track='languages' then 160
  when stage='prep' and grade=3 and track='general' then 170
  when stage='prep' and grade=3 and track='languages' then 195
  else price
end
where not (
  title like 'أساسيات الكيمياء - الصف %'
  or title like 'أساسيات الفيزياء - الصف %'
);


-- Foundation course pricing: free for grade 4/5 primary and grade 1 prep; half-price elsewhere.
update public.courses
set price = case
  when stage='primary' and grade in (4,5) then 0
  when stage='prep' and grade=1 then 0
  when stage='primary' and grade=6 and track='general' then 55
  when stage='primary' and grade=6 and track='languages' then 62.5
  when stage='prep' and grade=2 and track='general' then 70
  when stage='prep' and grade=2 and track='languages' then 80
  when stage='prep' and grade=3 and track='general' then 85
  when stage='prep' and grade=3 and track='languages' then 97.5
  else price
end
where is_demo=true
  and (title like 'أساسيات الكيمياء - الصف %' or title like 'أساسيات الفيزياء - الصف %');
