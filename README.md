AgriFresh - Farm to Retail Supply Chain Analysis

1. Business Problem
AgriFresh buys vegetables from farmers at Mandis and sells them to retail stores in different cities.
Company was facing two big problems:
- High Wastage - Vegetables were getting spoiled before selling
- Unplanned Procurement - Buying more from one Mandi, no backup plan
Management wanted to know - Where is wastage happening, which Mandi is most profitable, and which city gives highest revenue.

2. Dataset
- Time Period: Jan 2024 to Dec 2025, Two Years
- Total Rows: 50,000 plus
- Tables: Three
    - farmers supply - Farmer, Mandi, Crop, Quantity
    - mandi sales - Sales, Price, City, Date
    - wastage log - Wastage, Reason, Date
- Tools: Python, Pandas, Plotly, SQL

3. Data Cleaning Done
- Removed 5,000 plus duplicate rows
- Filled missing farmer name with Unknown Farmer and later excluded it from Top Farmer analysis
- Fixed inconsistent Mandi names - Azadpur, azadpur, AZADPUR to one standardised format
- Removed negative quantity and price outliers
- Standardised date formats

4. Key Findings With Six Dashboards
- Revenue Trend: Revenue is growing, October is peak season. 2025 revenue is higher than 2024 revenue.
- Mandi Dependency: Azadpur Mandi supplies 48 percent of total quantity. This is a very high dependency risk.
- Wastage: Average wastage is 12 percent across all crops. This is a systemic logistics problem, not crop specific.
- Cost Analysis: Cost price is almost same for all crops, Rs 26 to 27. So profit difference comes from selling price and wastage, not buying cost.
- Top Farmer: After excluding missing data, Unknown Farmer, Farmer 273 is the top real supplier with around 85k Kg.
- City Revenue: Delhi is top revenue city, 200M, followed by Jaipur, 132M.

5. Business Recommendations and Improvement Plan

A. Reduce Wastage from 12 percent to 6 percent
Wastage is same for all crops, so problem is in transport and storage, not in crop.
- Use cold storage trucks for long distance Mandi to City transport
- Implement FIFO - First In First Out in warehouse
- Daily stock check for high wastage crops like Tomato and Leafy vegetables

B. Reduce Dependency on Azadpur Mandi from 48 percent to 30 percent
If Azadpur shuts for one day, 48 percent supply will stop.
- Start buying 20 percent more from second and third Mandi
- Make backup supplier list for each crop

C. Focus on High Revenue Cities
Delhi, 200M, and Jaipur, 132M, give highest revenue.
- Give priority supply to Delhi and Jaipur during peak season, October
- Increase marketing and retail partners in these cities

D. Farmer Partnership Programme
Top 10 farmers give stable supply.
- Give advance payment and long term contract to Farmer 273 and other Top 10 farmers
- This will ensure quality and on time supply

6. Future Scope
- Add weather data to predict wastage
- Build live dashboard for daily wastage tracking
- Predict demand for next month using past sales

7. Project Structure
- data - Messy and Clean CSVs
- sql - SQL Queries, CTE, RANK, LAG, CASE WHEN
- notebooks - Python Cleaning plus Six Plotly Dashboards
- dashboards - Screenshots of Six Dashboards, Coming Soon

