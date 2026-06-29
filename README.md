# 📊 Customer Sentiment Analysis for Smartphones

> A comprehensive data analytics project comparing Amazon customer reviews for Apple's iPhone, Samsung's Galaxy, and Google's Pixel.

---

## 🎯 Business Context & Objective
The primary goal of this study is to uncover actionable insights into the language used in reviews, the sentiment expressed, and the underlying themes driving customer perceptions[cite: 3]. By leveraging advanced analytics techniques, these insights can inform strategic decision-making and marketing initiatives, enabling brands to better understand and cater to customer preferences in a highly competitive market landscape.

---

## 🗄️ Data Strategy & Sourcing
*   **Data Sources:** A substantial dataset of customer reviews was aggregated from Kaggle for Samsung and Google products, while Apple iPhone data was gathered via web scraping from Amazon using Python's Beautiful Soup library.
*   **Key Features Extracted:** Product Title, Total Reviews, Review Author, Review Ratings (1-5 scale), Review Text, Polarity, and Subjectivity.
*   **Data Preprocessing:** Blank review texts were removed to ensure dataset homogeneity.

---

## 🛠️ Technical Methodology (NLP & Statistical Modelling)

The text analytics and modelling were executed primarily using R software across four key phases[cite: 3]:

### 1. Language Comparison (Term Frequencies)
*   Conducted a comparative analysis of the language used in reviews by identifying distinctive words and phrases associated with each brand.
*   Analyzed word frequencies using Term Frequency (tf) and Inverse Document Frequency (tf-idf) to separate functional aspects (e.g., battery, screen) from emotional aspects.
  <img width="460" height="400" alt="image" src="https://github.com/user-attachments/assets/8e59d60a-f1c6-4097-b8ce-d29a84d41233" />

### 2. Sentiment Analysis
*   Leveraged the 'bing' lexicon database to categorize words into Negative and Positive sentiments.
*   Quantified overall customer satisfaction levels by calculating the aggregate sentiment score for each review.
  <img width="675" height="400" alt="image" src="https://github.com/user-attachments/assets/f15c5c90-461d-4ac5-9152-7166208c6dbe" />
  <img width="650" height="400" alt="image" src="https://github.com/user-attachments/assets/8145f19f-871c-4a3a-a895-17d405c7776c" />
  <img width="742" height="400" alt="image" src="https://github.com/user-attachments/assets/fa4e09ce-e543-4ab8-b47d-bfb9a03f4a49" />

### 3. Topic Modelling (CTM)
*   Applied Correlated Topic Modelling (CTM) techniques over standard LDA to account for the correlation between topics.
*   Identified dominant topics and recurring themes to facilitate a deeper understanding of factors influencing customer opinions.
  <img width="372" height="400" alt="image" src="https://github.com/user-attachments/assets/4eea205d-5c62-4c2f-bfb0-fb8abde9ea66" />
  <img width="354" height="400" alt="image" src="https://github.com/user-attachments/assets/68ff4fd9-0d11-4ae4-8660-c21c26ae3a22" />
  

### 4. Predictive Linear Regression Modelling
*   Fitted a linear regression model with sentiment polarity as the dependent variable.
*   Utilized the word count of the review, subjectivity score, and user review ratings as independent variables to quantify the factors driving customer sentiment.
  <img width="544" height="400" alt="image" src="https://github.com/user-attachments/assets/1b4dd95c-6198-4580-aa92-5d8e285b9e5b" />
  <img width="556" height="400" alt="image" src="https://github.com/user-attachments/assets/19ba4e66-64f0-42f2-acea-5595f847cd4b" />
  <img width="499" height="400" alt="image" src="https://github.com/user-attachments/assets/5b08746b-4a17-4194-81c2-ca353113ff7b" />
---

## 💡 Key Findings & Product Insights

*   **Review Length vs. Sentiment:** The regression model revealed that as word count increases, sentiment scores decrease; this implies consumers tend to write much longer reviews to express dissatisfaction compared to when they are contended.
*   **Subjectivity vs. Satisfaction:** Happy or satisfied customers tend to write significantly more subjective reviews, whereas dissatisfied customers tend to include more factual information in their reviews.
*   **Brand Sentiment Nuances:** Google reviews up to a user rating of 4 still exhibited negative intercept sentiments, whereas Apple sentiment scores continuously increased alongside user ratings. 
*   **Brand-Specific Language:** While functional aspects were common across all smartphones, Apple reviews uniquely featured words like "refurbished," "renewed," and "seller," indicating specific quality or supply chain concerns[cite: 3]. Google reviews showed a higher prevalence of superlative adjectives as standalone words.
