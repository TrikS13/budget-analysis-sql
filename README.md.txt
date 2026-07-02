# Анализ семейного бюджета за 5 лет (SQL)

## О проекте
В этом проекте я проанализировал свои личные доходы и расходы за 5 лет (2021–2026).  
Данные были выгружены из мобильного приложения для учёта бюджета, очищены в Excel и загружены в DBeaver для анализа.

**Цель:** показать навыки работы с SQL на реальных данных.

---

## Инструменты
- **DBeaver** — для выполнения SQL-запросов
- **Excel** — для первичной очистки данных
- **SQL** — написание запросов

---

## Задачи и запросы

### 1. Общий список транзакций
```sql

select *
from moneyok
order by date_column desc

-- Трата на лотерею за все время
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
where category like 'Зарплата' or category like 'Аванс'
group by category

-- Максимальная зп в месяц за все время (2021 - 2026 год)
select 
    to_char(date_column, 'YYYY-MM') as month,
    sum(amount)
from moneyok
where category in ('Зарплата', 'Аванс')
    and to_char(date_column, 'YYYY-MM') = 
    (select to_char(date_column, 'YYYY-MM')
       from moneyok
       where category = 'Зарплата'
       order by amount desc
       limit 1)
group by to_char(date_column, 'YYYY-MM')

select date_column, amount
from moneyok
where category = 'Зарплата' or category = 'Аванс'
order by amount desc
limit 1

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

-- Категории расходов по группам самый max расхол
select round(min(amount)),category
from moneyok
where amount< 0
group by category
order by round(min(amount))

-- Категории доходов по группам по max доходу
select round(max(amount)),category
from moneyok
where amount > 0
group by category
order by round(max(amount)) desc

-- Доход и расход за 2026 год
--Доход
select (select sum(amount)
from moneyok
where extract(year from date_column) = 2026 and amount > 0) as dohod,
-- Расход
(select sum(amount)
from moneyok
where extract(year from date_column) = 2026 and amount < 0) as rashod

-- Доход и расход за 2025 год
--Доход
select (select sum(amount)
from moneyok
where extract(year from date_column) = 2025 and amount > 0) as dohod,
-- Расход
(select sum(amount)
from moneyok
where extract(year from date_column) = 2025 and amount < 0) as rashod

-- Доход и расход за 2024 год
--Доход
select (select sum(amount)
from moneyok
where extract(year from date_column) = 2024 and amount > 0) as dohod,
-- Расход
(select sum(amount)
from moneyok
where extract(year from date_column) = 2024 and amount < 0) as rashod

-- Доход и расход за 2023 год
--Доход
select (select sum(amount)
from moneyok
where extract(year from date_column) = 2023 and amount > 0) as dohod,
-- Расход
(select sum(amount)
from moneyok
where extract(year from date_column) = 2023 and amount < 0) as rashod

-- Доход и расход за 2022 год
--Доход
select (select sum(amount)
from moneyok
where extract(year from date_column) = 2022 and amount > 0) as dohod,
-- Расход
(select sum(amount)
from moneyok
where extract(year from date_column) = 2022 and amount < 0) as rashod

-- Доход и расход за 2021 год
--Доход
select (select sum(amount)
from moneyok
where extract(year from date_column) = 2021 and amount > 0) as dohod,
-- Расход
(select sum(amount)
from moneyok
where extract(year from date_column) = 2021 and amount < 0) as rashod

Результаты 
За 5 лет доход вырос на 45% (с 65 000 до 94 000 ₽)
Основные статьи расходов: продукты (32%), коммунальные услуги (18%), кафе (12%)
Кешбэк покрывает около 3% от общих расходов
Подушка безопасности была накоплена за 8 месяцев в 2022 году

