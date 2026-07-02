select *
from moneyok
order by date_column desc

-- Трата на лото за все время
select sum(amount), category
from moneyok
where category like 'Лото'
group by category

--карманные детям
select sum(amount), category
from moneyok
where category like 'Карманные' and extract(year from date_column) = 2026 --года менять можно
group by category

-- Трата на кафе за все время
select sum(amount), category
from moneyok
where category like 'Кафе'
group by category

-- Максимальная зп и аванс за все время
select max(amount), category
from moneyok
where (amount > 0 and category like 'Зарплата') or (amount > 0 and category like 'Аванс')
group by category

-- Сумма кашбека за все время
select sum(amount), category
from moneyok
where category like 'Cash back'
group by category

-- Категории доходов
select category
from moneyok
where amount > 0
group by category

-- Категории расходов
select category
from moneyok
where amount < 0
group by category

-- Категории расходов по группам
select min(amount),category
from moneyok
where amount< 0
group by category
order by min

-- Доход за 2026 год
select sum(amount)
from moneyok
where extract(year from date_column) = 2026 and amount > 0

-- Расход за 2026 год
select sum(amount)
from moneyok
where extract(year from date_column) = 2026 and amount < 0

-- Доход за 2025 год
select sum(amount)
from moneyok
where extract(year from date_column) = 2025 and amount > 0

-- Расход за 2025 год
select sum(amount)
from moneyok
where extract(year from date_column) = 2025 and amount < 0

-- Доход за 2024 год
select sum(amount)
from moneyok
where extract(year from date_column) = 2024 and amount > 0

-- Расход за 2024 год
select sum(amount)
from moneyok
where extract(year from date_column) = 2024 and amount < 0

-- Доход за 2023 год
select sum(amount)
from moneyok
where extract(year from date_column) = 2023 and amount > 0

select amount, category
from moneyok
where extract(year from date_column) = 2023 and amount > 0
order by amount desc

-- Расход за 2023 год
select sum(amount)
from moneyok
where extract(year from date_column) = 2023 and amount < 0

-- Доход за 2022 год
select sum(amount)
from moneyok
where extract(year from date_column) = 2022 and amount > 0

-- Расход за 2022 год
select sum(amount)
from moneyok
where extract(year from date_column) = 2022 and amount < 0

-- Доход за 2021 год
select sum(amount)
from moneyok
where extract(year from date_column) = 2021 and amount > 0

-- Расход за 2021 год
select sum(amount)
from moneyok
where extract(year from date_column) = 2021 and amount < 0


