# How to Use Large Language Model to Convert Natural Language Question to SPARQL Query?
## Prompt Engineering
### What does a Prompt Comprise?
1. Instructions
2. Question
3. Input Data
4. Examples<br>
--either the first or second one must be present.
### What is a prompt engineering?
Many believe it will replace other aspects of machine learning, such as feature engineering or architecture engineering for large neural networks.<br>
Please refer to [What is prompt engineering?](https://www.linkedin.com/learning/prompt-engineering-how-to-talk-to-the-ais/what-is-prompt-engineering?autoSkip=true&resume=false).
In above there is an instance about: 
`for user, blurb in students.items():`
  `prompt = "Given the following information about {}, write a 4 paragraph college essay: {}".format(user, blurb)`
  `a = callGPT(prompt)`
  `print(a)`
How to make that work? Let's trace back to installing the package of "openai", just by execute `pip install openai`
Hence we can a function