# How to Use Large Language Model to Convert Natural Language Question to SPARQL Query?
## Prompt Engineering(PE)
### In order to better make use of PE, we can get the chatGPT API
from [https://platform.openai.com/docs/api-reference/chat](https://platform.openai.com/docs/api-reference/chat). <br>
* Chat<br>
Go to "Chat"(one will mostly use this API) tab on the left; See "Create chat completion".<br>
> Here list a lot of parameters you can adjust to refine the response of GPT, the most frequently param are:
>> max_tokens
>> temperature: A higher tempe will yield a higher randomness--a trade-off between creativity and accuracy.
>> top_p: similar to temperature.

See the Default Example request codes at the right section:

`from openai import OpenAI`<br>
`client = OpenAI()`<br>

`completion = client.chat.completions.create(`<br>
  `model="gpt-3.5-turbo-16k",`<br>
  `messages=[`<br>
    `{"role": "system", "content": "You are a helpful assistant."},# Set a role for the GPT system.`<br>
    `{"role": "user", "content": "Hello!"}#The value for content is your prompt talking with GPT.`<br>
  `]`<br>
`)`<br>

`print(completion.choices[0].message)`<br>

* API Keys<br>
Go to ""Authentication" tab on the left -> click on API Keys...To apply for your own API key.<br>
Then one can fill in the class OpenAI() as below:<br>
`client = OpenAI(# "OpenAI()" is a class.`<br>
  `api_key="Fill in your personal API key.",`<br>
  `base_url="https:..."# Need this parameter if it is a proxy API.`<br>
`)`<br>

--Now you can execute above Default Example request to see its response.<br>

* Response<br>
See the json codes underneath those Example request codes.<br>
`print(completion.choices[0].message)` is according to path in Response as a json file.

### Let's come back: What does a Prompt Comprise?
1. Instructions
2. Question
3. Input Data
4. Examples<br>
--either the first or second one must be present.

### What is a prompt engineering?
Many believe it will replace other aspects of machine learning, such as feature engineering or architecture engineering for large neural networks.<br>
Please **directly** refer to [What is prompt engineering?](https://www.linkedin.com/learning/prompt-engineering-how-to-talk-to-the-ais/what-is-prompt-engineering?autoSkip=true&resume=false).<br>
In above screen cast, there is an instance about(I adjust it a bit.): <br>

`for user, blurb in students.items():`<br>
  `prompt = "Given the following information about {}, write a 4 paragraph college essay: {}".format(user, blurb)`<br>
  `a = callGPT(prompt)`<br>
  `print(a)`<br>

How to make that work? 
> 0. Let's trace back to installing the package of "openai", just by executing `pip install openai`<br>
> 1. Hence we can make a function.<br>
> 2. Then if we have a student list in format of json, we combine all of the above codes together:<br>

`from openai import OpenAI`<br>
`client = OpenAI(`<br>
        `api_key="Fill in your personal API key.",`<br>
        `base_url="https:..."`<br>
    `)`<br>
`# **Part1**_Hence we can make a fucntion:`<br>
`def callGPT(prompt):`<br>
    `completion = client.chat.completions.create(`<br>
        `model="gpt-3.5-turbo-16k",`<br>
        `max_tokens=50,`<br>
        `temperature=0.9,`<br>
        `messages=[`<br>
            `{"role": "system", "content": "You are a helpful assistant."},`<br>
            `{"role": "user", "content": prompt}`<br>
        `]`<br>
    `)`<br>
    `return completion.choices[0].message.content`<br>

`# **Part2**_Then if we have a student list in format of json...`<br>
`students = {`<br>
    `"Tom":"ethnomusicology","Jack":"compositon","Kate":"music technology"`<br>
`}`<br>

`# **Part3**_Use a "for" loop to prompt against the data list input:`<br>
`for user, blurb in students.items():`<br>
    `print("\n")`<br>
    `print(user, blurb)`<br>
    `prompt = "Given the following information about {}, write a general introduction of one's research area of {}".format(user, blurb)`<br>
    `answer = callGPT(prompt)`<br>
    `print(answer)`<br>

To execute above, you will do it!

<img width="556" alt="image" src="https://github.com/DDMAL/linkedmusic-datalake/assets/63447377/60a87890-e607-4b2e-a1df-972f1a8e5935">
