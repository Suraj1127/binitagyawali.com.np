// Source for files/cv.pdf. After editing, rebuild from the repo root with:
//   quarto typst compile cv/cv.typ files/cv.pdf

#set document(title: "Binita Gyawali - CV", author: "Binita Gyawali")
#set page(
  paper: "us-letter",
  margin: (x: 0.75in, y: 0.65in),
  footer: context align(center, text(8.5pt, fill: luma(100))[
    Binita Gyawali · #counter(page).display("1 / 1", both: true)
  ]),
)
#set text(font: "New Computer Modern", size: 10.5pt, lang: "en")
#set par(leading: 0.56em, spacing: 0.7em)
#set list(indent: 0.6em, body-indent: 0.5em, spacing: 0.56em)
#show link: set text(fill: rgb("#1f4e79"))
#show heading.where(level: 1): it => block(above: 1.15em, below: 0.7em, sticky: true)[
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
  #link("https://binitaregmi.medium.com/")[Medium]
]

= Experience

#entry("Data Scientist", "Feb 2025 – Jan 2026", "Code for Nepal", place: "Remote")
- Analyzed decades of enrollment data for 100,000+ engineering students in Nepal to uncover trends in discipline choices, gender representation, and provincial distribution.
- Built a Tableau dashboard on quota shifts, student preferences, and demographic patterns, used by 30,000+ students and educators for career and policy planning.
- Visualized key patterns using Python (pandas, seaborn), enabling data-driven recommendations for academic institutions and government policymakers.
- Developed an LLM-powered news bot that extracts news from the News API and answers users' queries.

#entry("Graduate Research Assistant", "Aug 2022 – Dec 2024", "NASA IMPACT, University of Alabama in Huntsville", place: "Huntsville, AL")
- Analyzed spatial relationships between heatwave occurrences and land cover transformations using SQL and geospatial tools, showing how urban growth intensified regional heat exposure.
- Improved an existing predictive model for PM2.5 pollution levels by 20% using historical air quality and weather data.
- Built a Tableau dashboard of temperature, humidity, and air pollution trends, used over 10,000 times per month.
- Cut time spent on data cleaning and preparation by more than 50% by integrating Python, pandas, and the Asana API.
- Worked with a team of 10+ scientists and engineers to turn complex environmental datasets into interactive maps using Mapbox GL JS.
- Designed parts of the STAC-Admin tool in React and fixed bugs in pyQuARC, a library that evaluates Earth observation metadata.

#entry("Data Science Intern", "Apr 2021 – Jul 2021", "Open Knowledge Nepal", place: "Kathmandu, Nepal")
- Published a COVID-19 data blog using WHO reports, viewed 100K+ times and cited by government bodies, think tanks, and research institutions.
- Scraped and visualized COVID data with Python (pandas, plotly), highlighting trends in cases, testing, and vaccination.

#entry("Data Engineer (Intern)", "May 2021 – Aug 2021", "Fusemachines", place: "Kathmandu, Nepal")
- Designed and developed a MongoDB database schema for an e-commerce system.
- Built an API for a library management system using Flask.

#entry("Data Analyst", "Sep 2019 – Dec 2020", "Genese Cloud Academy", place: "Butwal, Nepal")
- Drove a 22% increase in course completion rates by analyzing engagement data from 7,500+ students across 25 partner institutions.
- Built Power BI and Tableau dashboards viewed 500K+ times per month and used by 25+ academic and operational teams.
- Boosted job placement efficiency by 30% with a logistic regression model identifying high-potential students with 87% accuracy.
- Saved 40+ hours per month of manual reporting by automating performance analytics with Python and SQL.

= Education

#entry("M.S. in Analytics", "Jan 2026 – Present", "Georgia Institute of Technology")

#entry("M.S. in Computer Science, Data Science concentration", "Aug 2022 – Dec 2024", "University of Alabama in Huntsville", place: "Huntsville, AL")
- GPA: 3.6
- Thesis: #link("https://louis.uah.edu/uah-theses/724")[_A Comparative Study of Methods for Modeling Python Source Code Semantic Similarity_], advised by Dr. Tathagata Mukherjee
- Relevant courses: Data Mining, Machine Learning, Deep Learning, Algorithms, Software Engineering, Programming Languages

#entry("B.Sc. in Computer Science and Information Technology", "Dec 2015 – Dec 2019", "Tribhuvan University", place: "Nepal")

= Skills

*Data Science:* Python, SQL, R, Spark, pandas, NumPy, SciPy, scikit-learn, XGBoost, PyTorch, Keras, spaCy, NLTK

*Visualization:* Tableau, Power BI, Looker, Matplotlib, seaborn, Plotly, ggplot2, Bokeh, Altair, Mapbox GL JS

*Other:* Git, Databricks, AWS, Azure, Docker, Kubernetes, Kafka, Jenkins, Flask, GraphQL, NoSQL, LaTeX

= Certifications

#award([#link("https://courses.edx.org/certificates/7a87a317611f450190c8bf3f0fd7f0a7")[ISYE6501x: Introduction to Analytics Modeling], edX], "Aug 2026")
#award([#link("https://courses.edx.org/certificates/8c84130bc3f24fec90a36cb9e12a98b9")[CSE6040x: Computing for Data Analysis], edX], "Apr 2026")

= Honors and Awards

#award([Data Fellowship, Code for Nepal and Open Knowledge Nepal (top 10% of learners on DataCamp)], "2021")

= Volunteering

#entry("Regional Lead, Province 5", "Jul 2020 – Jan 2021", "Girls in Tech Nepal")
- Responsible for the growth and retention of the chapter's community in Province 5.

#entry("Vice President", "Nov 2018 – Sep 2019", "CSIT Association of Nepal, Rupandehi")
- Connected Province 5 CSIT students with academia and industry, and ran events including a Girls in ICT hackathon.
