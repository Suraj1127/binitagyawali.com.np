// Source for files/cv.pdf. After editing, rebuild from the repo root with:
//   quarto typst compile cv/cv.typ files/cv.pdf

#set document(title: "Binita Gyawali - CV", author: "Binita Gyawali")
#set page(
  paper: "us-letter",
  margin: (x: 0.75in, y: 0.55in),
  footer: context align(center, text(8.5pt, fill: luma(100))[
    Binita Gyawali · #counter(page).display("1 / 1", both: true)
  ]),
)
#set text(font: "New Computer Modern", size: 10.5pt, lang: "en")
#set par(leading: 0.53em, spacing: 0.65em)
#set list(indent: 0.6em, body-indent: 0.5em, spacing: 0.56em)
#show link: set text(fill: rgb("#1f4e79"))
#show heading.where(level: 1): it => block(above: 1em, below: 0.65em, sticky: true)[
  #text(11.5pt, weight: "bold", smallcaps(it.body))
  #v(-0.75em)
  #line(length: 100%, stroke: 0.6pt)
]

// One role or degree: title and dates on the first line, place below.
#let entry(title, dates, org, place: none) = block(above: 0.95em, below: 0.6em, sticky: true)[
  #grid(
    columns: (1fr, auto),
    align: (left, right),
    row-gutter: 0.5em,
    strong(title), dates,
    emph(org), if place != none { emph(place) },
  )
]
#let award(what, year) = block(above: 0.56em, below: 0.56em, grid(columns: (1fr, auto), column-gutter: 1em, what, year))

#align(center)[
  #text(21pt, weight: "bold")[Binita Gyawali]
  #v(-0.7em)
  Chicago, IL · #link("mailto:binitagyawali000@gmail.com")[binitagyawali000\@gmail.com] ·
  #link("https://binitagyawali.com.np")[binitagyawali.com.np] ·
  #link("https://www.linkedin.com/in/binita-gyawali-1171ba163/")[LinkedIn] ·
  #link("https://github.com/binni979")[GitHub] ·
  #link("https://binitaregmi.medium.com/")[Medium]
]

= Experience

#entry("Data Scientist", "Feb 2025 – Jan 2026", "Code for Nepal", place: "Remote")
- Analyzed decades of enrollment data for 100,000+ engineering students in Nepal using Python (pandas, seaborn), uncovering trends in discipline choices, gender representation, and provincial distribution.
- Built a Tableau dashboard on quota shifts, student preferences, and demographic patterns that can be used by tens of thousands of students and educators for career and policy planning.
- Developed an LLM-powered news assistant with an agentic workflow that retrieves articles from the News API and answers users' questions.
- Co-authoring a paper on women's admission to engineering at Pulchowk Campus, Nepal, using 13 years of admission records to study how gender representation varies by program; planned for submission to the Women in Higher Education (WIHE) Conference 2027.

#entry("Graduate Research Assistant", "Aug 2022 – Dec 2024", "NASA IMPACT, University of Alabama in Huntsville", place: "Huntsville, AL")
- Analyzed spatial relationships between heatwave occurrences and land cover transformations using SQL and geospatial tools, showing how urban growth intensified regional heat exposure.
- Improved an existing predictive model for PM2.5 pollution levels by 20% using historical air quality and weather data.
- Built a Tableau dashboard of temperature, humidity, and air pollution trends, used over 10,000 times per month.
- Cut time spent on data cleaning and preparation by more than 50% by integrating Python, pandas, and the Asana API.
- Worked with a team of 10+ scientists and engineers to turn complex environmental datasets into interactive maps using Mapbox GL JS.
- Designed parts of the STAC-Admin tool in React and fixed bugs in pyQuARC, a library that evaluates Earth observation metadata.

#entry("Data Analyst", "Sep 2019 – Dec 2020", "Genese Cloud Academy", place: "Butwal, Nepal")
- Drove a 22% increase in course completion rates by analyzing engagement data from 7,500+ students across 25 partner institutions.
- Built Power BI and Tableau dashboards viewed 500K+ times per month and used by 25+ academic and operational teams.
- Boosted job placement efficiency by 30% with a logistic regression model identifying high-potential students with 87% accuracy.
- Saved 40+ hours per month of manual reporting by automating performance analytics with Python and SQL.

= Projects

#entry("Coordination of Benefits Rules Engine", link("https://github.com/binni979/coordination-of-benefits")[GitHub], "Databricks, Spark SQL, Python")
- Built a pipeline that checks synthetic health insurance claims against six coordination of benefits rules, including the birthday rule and COBRA, and flags those paid in the wrong order.
- Automated it as a job that runs the rules in parallel and combines flagged claims in one Delta table.

= Education

#entry("M.S. in Analytics", "Jan 2026 – Present", "Georgia Institute of Technology")
- Courses: Introduction to Analytics Modeling, Computing for Data Analysis, Business Fundamentals for Analytics, Data Mining and Statistical Learning

#entry("M.S. in Computer Science, Data Science concentration", "Aug 2022 – Dec 2024", "University of Alabama in Huntsville", place: "Huntsville, AL")
- GPA: 3.6
- Thesis: #link("https://louis.uah.edu/uah-theses/724")[_A Comparative Study of Methods for Modeling Python Source Code Semantic Similarity_], advised by Dr. Tathagata Mukherjee
- Relevant courses: Data Mining, Machine Learning, Deep Learning, Algorithms, Software Engineering, Programming Languages

#entry("B.Sc. in Computer Science and Information Technology", "Dec 2015 – Dec 2019", "Tribhuvan University", place: "Nepal")

= Skills

*Programming and Data Analysis:* Python (pandas, NumPy, SciPy), SQL, R, statistical modeling, data cleaning, reporting automation

*Machine Learning:* Predictive modeling, regression, classification, deep learning, NLP, scikit-learn, XGBoost, PyTorch, Keras, spaCy, NLTK

*Generative AI:* LLM applications, agentic workflows, embeddings, semantic similarity

*Visualization and BI:* Tableau, Power BI, Looker, dashboard design, Matplotlib, seaborn, Plotly, ggplot2, Mapbox GL JS

*Data Engineering and Cloud:* Spark, Databricks, Kafka, NoSQL, AWS, Azure, Docker, Kubernetes, Jenkins, Git, Flask, GraphQL

*Healthcare:* US health insurance, medical billing and coding, risk adjustment, payment integrity (prepay and postpay)

= Certifications

#award([Certified Health Data Analyst (CHDA), AHIMA], "")
#award([Certified Professional Coder (CPC), AAPC], "")
#award([Certified Risk Adjustment Coder (CRC), AAPC], "")
#award([Academy for Healthcare Management (AHM), AHIP], "")
#award([#link("https://credentials.edx.org/credentials/7657eab3619a4af09b9030e1d89ee670/")[MicroMasters in Analytics: Essential Tools and Methods], Georgia Tech (edX)], "Oct 2026")
#award([#link("https://www.credly.com/badges/feea4706-72b1-4556-b9e0-d507d58925c1")[SAS Certified Specialist: Base Programming Using SAS 9.4], SAS], "Oct 2025")

= Honors and Awards

#award([Data Fellowship, Code for Nepal and Open Knowledge Nepal (top 10% of learners on DataCamp)], "2021")

= Volunteering

#entry("Regional Lead, Province 5", "Jul 2020 – Jan 2021", "Girls in Tech Nepal")
- Responsible for the growth and retention of the chapter's community in Province 5.

#entry("Vice President", "Nov 2018 – Sep 2019", "CSIT Association of Nepal, Rupandehi")
- Connected Province 5 CSIT students with academia and industry, and ran events including a Girls in ICT hackathon.

#entry("Co-founder", "2016", "Butwal Coder Girls", place: "Butwal, Nepal")
- Co-founded a non-profit that encourages girls to learn to code.
