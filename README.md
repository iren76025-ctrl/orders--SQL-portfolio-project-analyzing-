Order Status & Lost Revenue Analysis (Python)

An end-to-end order status and lost revenue analysis project built in Google Colab (Python) using pandas, matplotlib, and seaborn. The project explores how orders are distributed across statuses, how that mix changes by month, and how much revenue is lost to cancellations and returns based on an e-commerce dataset (orders.csv, 20,000 order records from January 2024 through November 2025).



📂 Project Structure

python-eda-order-analysis/
├── notebooks/
│   └── Order_Status_&_Lost_Revenue_Analysis.ipynb   # Main Google Colab notebook with code & charts
├── docs/
│   └── index.html                                   # Exported HTML report / dashboard
├── requirements.txt                                 # Python libraries used in the project
└── README.md



🛠️ What Was Done in Google Colab

1. Data Loading & Basic Structure Inspection





Imported core libraries (pandas, matplotlib.pyplot, seaborn) and uploaded the orders dataset via google.colab.files.



Loaded the file into a DataFrame using pd.read_csv().



Performed exploratory structure and data quality checks:





Checked dataset dimensions (.shape: 20,000 rows), column names (.columns: order_id, user_id, order_date, order_status, total_amount), and sample rows (.head()).



Verified data types and memory usage (.info()) and generated descriptive statistics (.describe()).



Checked for missing values (.isna().sum()) and duplicate order records (.duplicated().sum()).



Reviewed the raw status distribution (.value_counts()): completed, cancelled, returned, processing, shipped.

2. Feature Engineering (Dates & Status Groups)





Converted order_date to datetime64[ns] format using pd.to_datetime().



Created the time-period column order_month, formatted as YYYY-MM from the order date.



Mapped raw statuses into four business groups (status_group) with .map():





completed → Successful (Успішні)



cancelled → Cancelled (Скасовані)



returned → Returned (Повернені)



processing and shipped → In progress (В процесі)

3. Order Status Distribution





Counted orders by status_group (.value_counts()) and calculated each group's share of all orders (.div() / normalize).



In progress accounts for about 40% of orders; Successful, Cancelled, and Returned are about 20% each.

4. Monthly Status Mix





Grouped orders by order_month and status_group (.groupby().size()) and converted counts to a within-month percentage.



Reshaped the result with .unstack() so each status group is a separate series over 2024-01–2025-11.

5. Lost Revenue





Treated Cancelled and Returned orders as lost revenue (total_amount that did not stay as a completed sale).



Aggregated monthly lost revenue with .groupby(["order_month", "status_group"])["total_amount"].sum() and kept only the two lost-status groups.

6. Cancel & Return Rate





Calculated the monthly cancel rate and return rate as each group's order count divided by all orders in that month.



Combined the monthly rates with the status shares so volume (bars) and rate (lines) can be read on one chart.

7. Data Visualization & Reporting

Built 4 analytical visualizations using matplotlib and seaborn:





Order Status — donut chart of the four status groups (plt.pie with a white center circle).



Status by Month (%) — multi-line chart (plt.plot) of each status group's monthly share.



Lost Revenue by Month — stacked bar chart (ax.bar, bottom=) of cancelled and returned revenue.



Cancel & Return Rate (%) — combo chart (plt.subplots with stacked bars for shares and a secondary axis, twinx, for the cancel and return rate lines).



🧰 Tools & Libraries Used





Environment: Google Colab (Python 3)



Data Manipulation: pandas (read_csv, info, describe, isna, duplicated, value_counts, to_datetime, map, groupby, size, sum, unstack, div)



Visualization: matplotlib, seaborn


