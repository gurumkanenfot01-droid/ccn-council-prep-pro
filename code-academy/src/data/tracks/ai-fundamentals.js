import { py, p, h, code, tip, warn, list, test, q } from "../helpers.js";

export default {
  id: "ai-fundamentals",
  title: "AI & Machine Learning Fundamentals",
  level: "Intermediate",
  color: "pink",
  icon: "Brain",
  blurb: "See how AI really works by building it yourself: learning from data, classifiers, neurons, LLMs and embeddings.",
  lessons: [
    {
      id: "what-is-ai",
      title: "What is AI, really?",
      minutes: 8,
      blocks: [
        p("**Artificial intelligence** is software that does things we'd normally call *intelligent*: recognising images, understanding language, making predictions."),
        p("**Machine learning (ML)** is the main way modern AI is built. Instead of writing every rule by hand, we show the computer **examples** and it **learns the pattern**."),
        h("Rules vs. learning"),
        code(py`
# Traditional programming: a human writes the rules
def is_spam_rules(email):
    return "free money" in email.lower() or "winner" in email.lower()

print(is_spam_rules("You are a WINNER!"))
print(is_spam_rules("Fr33 m0ney inside"))   # the rule misses this one!

# Machine learning: we give examples + answers, and a model finds the rules.
examples = [("win free money now", 1), ("meeting at 3pm", 0), ("free prize winner", 1), ("lunch tomorrow?", 0)]
print(len(examples), "labelled examples a model could learn from")
`),
        list(
          "**Supervised learning**: learn from labelled examples (email → spam / not spam). Most common.",
          "**Unsupervised learning**: find structure with no labels (group customers by behaviour).",
          "**Reinforcement learning**: learn by trial, error and reward (game-playing AI, and part of how chatbots are tuned).",
          "**Deep learning**: ML with large neural networks. It powers image recognition and large language models (LLMs).",
        ),
        tip("A **model** is the thing that learned. **Training** is the learning. **Inference** is using the trained model on new data."),
      ],
      quiz: [
        q("What is the key difference between machine learning and traditional programming?", ["ML is faster", "ML learns patterns from examples instead of hand-written rules", "ML doesn't need data", "ML only works on images"], 1, "Traditional code: humans write rules. ML: the model infers rules from examples."),
        q("Labelled emails (spam / not spam) are used for…", ["Unsupervised learning", "Supervised learning", "Reinforcement learning", "Compiling"], 1, "Labels = the correct answers, so it is supervised."),
        q("Using a trained model to make a prediction on new data is called…", ["Training", "Inference", "Labelling", "Debugging"], 1, "Training builds the model; inference uses it."),
      ],
    },
    {
      id: "learning",
      title: "How a model learns",
      minutes: 15,
      blocks: [
        p("Let's train a real model from scratch. We want to predict a house price from its size. Our model is a line: `price = w * size + b`. Training means finding good `w` (weight) and `b` (bias)."),
        p("1. Make a guess. 2. Measure how wrong it is (the **loss**). 3. Nudge `w` and `b` to reduce the loss. 4. Repeat. This is **gradient descent**, the engine behind almost all of AI, including ChatGPT and Claude."),
        code(py`
sizes  = [50, 70, 90, 110, 130]     # square metres
prices = [150, 210, 270, 330, 390]  # thousands

w, b = 0.0, 0.0
lr = 0.0001   # learning rate: how big each nudge is

for step in range(2001):
    # gradients: which direction makes the error smaller
    dw = db = 0
    for x, y in zip(sizes, prices):
        error = (w * x + b) - y
        dw += 2 * error * x / len(sizes)
        db += 2 * error / len(sizes)
    w -= lr * dw
    b -= lr * db
    if step % 500 == 0:
        loss = sum(((w*x + b) - y) ** 2 for x, y in zip(sizes, prices)) / len(sizes)
        print(f"step {step:4}: w={w:.3f}  loss={loss:.1f}")

print(f"A 100 m² house: about {w * 100 + b:.0f}k")
`),
        p("Watch the loss drop as the model learns. Try changing `lr` to `0.001` and see what happens. Too big a step and learning blows up!"),
        tip("**Mean squared error (MSE)**: square each error (so negatives don't cancel), then average. Lower is better."),
      ],
      exercise: {
        prompt: "Write `predict(w, b, xs)` that returns a list of predictions `w * x + b`, and `mse(ys, preds)` that returns the mean squared error.",
        starter: py`
def predict(w, b, xs):
    return []

def mse(ys, preds):
    return 0
`,
        hint: "[w * x + b for x in xs] and sum((y - p) ** 2 for y, p in zip(ys, preds)) / len(ys)",
        solution: py`
def predict(w, b, xs):
    return [w * x + b for x in xs]

def mse(ys, preds):
    return sum((y - p) ** 2 for y, p in zip(ys, preds)) / len(ys)
`,
        tests: [
          test("predict", py`assert predict(2, 1, [0, 1, 2]) == [1, 3, 5], f"Got {predict(2, 1, [0, 1, 2])}"`),
          test("Perfect predictions: MSE 0", py`assert mse([1, 2, 3], [1, 2, 3]) == 0`),
          test("MSE value", py`assert mse([1, 2, 3], [2, 2, 5]) == (1 + 0 + 4) / 3, f"Got {mse([1,2,3],[2,2,5])}"`),
        ],
      },
    },
    {
      id: "knn",
      title: "Classification with k-nearest neighbours",
      minutes: 14,
      blocks: [
        p("**Classification** means predicting a category: cat or dog, spam or not, pass or fail. One of the simplest classifiers is **k-nearest neighbours (KNN)**: to label a new point, look at the `k` closest labelled points and take a vote."),
        p("Each example becomes a list of numbers (**features**). Here: hours studied and hours slept → pass or fail."),
        code(py`
import math

data = [([8, 7], "pass"), ([7, 8], "pass"), ([9, 6], "pass"),
        ([2, 4], "fail"), ([1, 6], "fail"), ([3, 3], "fail")]

def distance(a, b):
    return math.sqrt(sum((x - y) ** 2 for x, y in zip(a, b)))

new_student = [6, 7]
nearest = sorted(data, key=lambda d: distance(d[0], new_student))[:3]
print(nearest)
`),
        tip("Features need similar scales. If one feature is in thousands and another in single digits, the big one dominates the distance. That is why ML pipelines **normalise** data."),
      ],
      exercise: {
        prompt: "Write `knn_predict(points, labels, query, k)`: find the `k` points nearest to `query` (Euclidean distance) and return the most common label among them.",
        starter: py`
import math
from collections import Counter

def distance(a, b):
    return math.sqrt(sum((x - y) ** 2 for x, y in zip(a, b)))

def knn_predict(points, labels, query, k=3):
    pass
`,
        hint: "Pair them: pairs = sorted(zip(points, labels), key=lambda pl: distance(pl[0], query)). Take [:k], count the labels with Counter, return most_common(1)[0][0].",
        solution: py`
import math
from collections import Counter

def distance(a, b):
    return math.sqrt(sum((x - y) ** 2 for x, y in zip(a, b)))

def knn_predict(points, labels, query, k=3):
    pairs = sorted(zip(points, labels), key=lambda pl: distance(pl[0], query))
    votes = Counter(label for _, label in pairs[:k])
    return votes.most_common(1)[0][0]
`,
        tests: [
          test("Predicts pass", py`
pts = [[8, 7], [7, 8], [9, 6], [2, 4], [1, 6], [3, 3]]
lab = ["pass", "pass", "pass", "fail", "fail", "fail"]
assert knn_predict(pts, lab, [6, 7], 3) == "pass"
`),
          test("Predicts fail", py`
pts = [[8, 7], [7, 8], [9, 6], [2, 4], [1, 6], [3, 3]]
lab = ["pass", "pass", "pass", "fail", "fail", "fail"]
assert knn_predict(pts, lab, [2, 5], 3) == "fail"
`),
          test("k=1 uses the single nearest", py`assert knn_predict([[0, 0], [10, 10]], ["a", "b"], [9, 9], 1) == "b"`),
        ],
      },
    },
    {
      id: "neurons",
      title: "Neurons and neural networks",
      minutes: 14,
      blocks: [
        p("A neural network is made of tiny units called **neurons**. Each one does something simple:"),
        list("Multiply each input by a **weight** (how important it is)", "Add them up, plus a **bias**", "Pass the total through an **activation function** that decides the output"),
        code(py`
import math

def neuron(inputs, weights, bias):
    total = sum(i * w for i, w in zip(inputs, weights)) + bias
    return 1 / (1 + math.exp(-total))   # sigmoid: squashes to 0..1

# Should I go outside? inputs: [is_sunny, have_free_time, is_raining]
weights = [2.0, 1.5, -3.0]
print(round(neuron([1, 1, 0], weights, -1.0), 3))   # sunny + free: likely yes
print(round(neuron([0, 1, 1], weights, -1.0), 3))   # raining: likely no
`),
        p("Stack thousands of neurons in **layers**, and train all their weights with gradient descent (the last lesson), and you get **deep learning**. A large language model has *billions* of these weights."),
        tip("“Parameters” in AI news (like “a 70-billion-parameter model”) means the number of weights and biases."),
      ],
      exercise: {
        prompt: "Write a `perceptron(inputs, weights, bias)` that returns `1` if the weighted sum plus bias is greater than 0, else `0`. Then set `and_weights` and `and_bias` so it behaves like a logical **AND** (output 1 only when both inputs are 1).",
        starter: py`
def perceptron(inputs, weights, bias):
    pass

and_weights = [0, 0]
and_bias = 0
`,
        hint: "Try weights [1, 1] and bias -1.5. Then 1+1-1.5 > 0, but 1+0-1.5 < 0.",
        solution: py`
def perceptron(inputs, weights, bias):
    total = sum(i * w for i, w in zip(inputs, weights)) + bias
    return 1 if total > 0 else 0

and_weights = [1, 1]
and_bias = -1.5
`,
        tests: [
          test("Weighted sum", py`assert perceptron([1, 0], [5, 5], -1) == 1 and perceptron([1, 0], [5, 5], -6) == 0`),
          test("AND gate: all 4 cases", py`
for a, b, want in [(0, 0, 0), (0, 1, 0), (1, 0, 0), (1, 1, 1)]:
    got = perceptron([a, b], and_weights, and_bias)
    assert got == want, f"AND({a},{b}) gave {got}, expected {want}"
`),
        ],
      },
    },
    {
      id: "evaluation",
      title: "Is the model any good?",
      minutes: 12,
      blocks: [
        p("A model that just memorises its training data looks perfect but fails on new data. That is **overfitting**. So we always keep some data back as a **test set** the model never sees in training."),
        h("Metrics"),
        list(
          "**Accuracy**: share of predictions that are correct",
          "**Precision**: of everything the model flagged as positive, how much really was? (Few false alarms.)",
          "**Recall**: of all the real positives, how many did the model find? (Few misses.)",
        ),
        code(py`
y_true = [1, 0, 1, 1, 0, 0, 1, 0]   # 1 = has the disease
y_pred = [1, 0, 0, 1, 0, 1, 1, 0]

tp = sum(t == 1 and p == 1 for t, p in zip(y_true, y_pred))
fp = sum(t == 0 and p == 1 for t, p in zip(y_true, y_pred))
fn = sum(t == 1 and p == 0 for t, p in zip(y_true, y_pred))
print("true positives:", tp, " false alarms:", fp, " misses:", fn)
print("recall:", tp / (tp + fn))
`),
        warn("Accuracy can lie. If only 1% of emails are fraud, a model that always says “not fraud” is 99% accurate and completely useless. Check precision and recall."),
      ],
      exercise: {
        prompt: "Write `accuracy(y_true, y_pred)` and `precision(y_true, y_pred)` (positives are `1`). If nothing was predicted positive, precision should return `0.0`.",
        starter: py`
def accuracy(y_true, y_pred):
    pass

def precision(y_true, y_pred):
    pass
`,
        hint: "accuracy = correct / total. precision = tp / (tp + fp), where tp counts t==1 and p==1, fp counts t==0 and p==1.",
        solution: py`
def accuracy(y_true, y_pred):
    return sum(t == p for t, p in zip(y_true, y_pred)) / len(y_true)

def precision(y_true, y_pred):
    tp = sum(t == 1 and p == 1 for t, p in zip(y_true, y_pred))
    fp = sum(t == 0 and p == 1 for t, p in zip(y_true, y_pred))
    return tp / (tp + fp) if tp + fp else 0.0
`,
        tests: [
          test("Accuracy", py`assert accuracy([1, 0, 1, 1], [1, 0, 0, 1]) == 0.75`),
          test("Precision", py`assert precision([1, 0, 1, 0], [1, 1, 1, 0]) == 2 / 3, f"Got {precision([1,0,1,0],[1,1,1,0])}"`),
          test("No positives predicted", py`assert precision([1, 1], [0, 0]) == 0.0, "Avoid dividing by zero"`),
        ],
      },
      quiz: [
        q("A model scores 99% on training data but 60% on new data. This is…", ["Underfitting", "Overfitting", "Good generalisation", "Data leakage-proof"], 1, "It memorised the training data instead of learning the general pattern."),
        q("For cancer screening, missing a real case is very bad. Which metric matters most?", ["Precision", "Recall", "Training speed", "Model size"], 1, "Recall measures how many real cases you catch."),
      ],
    },
    {
      id: "llms",
      title: "How large language models work",
      minutes: 15,
      blocks: [
        p("A **large language model (LLM)** like Claude or GPT does one thing over and over: **predict the next token**. A token is a word or piece of a word."),
        list(
          "**Tokenise**: text is split into tokens, and each becomes a number",
          "**Predict**: a huge neural network (a **transformer**) gives a probability for every possible next token",
          "**Sample**: pick one, add it to the text, and repeat",
        ),
        p("Here is a tiny version of that idea: a **bigram model** that learns which word tends to follow which, then writes text. Real LLMs look at thousands of previous tokens, not just one, and learn far richer patterns, but the loop is the same."),
        code(py`
import random
random.seed(7)

corpus = """the cat sat on the mat . the dog sat on the log .
the cat saw the dog . the dog saw the cat on the mat ."""

words = corpus.split()
follows = {}
for a, b in zip(words, words[1:]):
    follows.setdefault(a, []).append(b)

print("after 'the':", follows["the"])

word, out = "the", ["the"]
for _ in range(12):
    word = random.choice(follows[word])   # sample the next word
    out.append(word)
print(" ".join(out))
`),
        tip("**Temperature** controls how random the sampling is. Low temperature: safe, predictable text. High: more creative, but more mistakes."),
        warn("LLMs predict *likely* text, not *true* text. They can confidently invent facts. This is called **hallucination**. Always check important claims."),
      ],
      exercise: {
        prompt: "Write `build_bigrams(text)` that returns a dict mapping each word to a list of the words that follow it, and `most_likely_next(bigrams, word)` that returns the most frequent follower (or `None` if the word is unknown).",
        starter: py`
from collections import Counter

def build_bigrams(text):
    words = text.split()
    follows = {}
    return follows

def most_likely_next(bigrams, word):
    pass
`,
        hint: "Loop over zip(words, words[1:]) and setdefault(a, []).append(b). For the second: if word not in bigrams return None, else Counter(bigrams[word]).most_common(1)[0][0].",
        solution: py`
from collections import Counter

def build_bigrams(text):
    words = text.split()
    follows = {}
    for a, b in zip(words, words[1:]):
        follows.setdefault(a, []).append(b)
    return follows

def most_likely_next(bigrams, word):
    if word not in bigrams:
        return None
    return Counter(bigrams[word]).most_common(1)[0][0]
`,
        tests: [
          test("Builds followers", py`assert build_bigrams("a b a c") == {"a": ["b", "c"], "b": ["a"]}, f"Got {build_bigrams('a b a c')}"`),
          test("Most likely next word", py`
bg = build_bigrams("i like tea i like code i love ai")
assert most_likely_next(bg, "i") == "like", f"Got {most_likely_next(bg, 'i')!r}"
`),
          test("Unknown word gives None", py`assert most_likely_next({"a": ["b"]}, "zzz") is None`),
        ],
      },
      quiz: [
        q("At its core, an LLM is trained to…", ["Search the internet", "Predict the next token", "Store a database of facts", "Run Python code"], 1, "Everything else emerges from very good next-token prediction."),
        q("An LLM confidently states a fake citation. This is…", ["A hallucination", "Overfitting", "Tokenisation", "A syntax error"], 0, "It produced plausible-looking but false text."),
      ],
    },
    {
      id: "embeddings",
      title: "Embeddings and similarity",
      minutes: 12,
      blocks: [
        p("An **embedding** turns text (or images) into a list of numbers, a **vector**, so that similar meanings get similar vectors. It is how AI search, recommendations and RAG (next track) find related content."),
        p("To compare two vectors we use **cosine similarity**: 1 means pointing the same way (very similar), 0 means unrelated."),
        code(py`
import math

def cosine(a, b):
    dot = sum(x * y for x, y in zip(a, b))
    return dot / (math.sqrt(sum(x*x for x in a)) * math.sqrt(sum(y*y for y in b)))

# Pretend 3-number embeddings: [animal-ness, food-ness, tech-ness]
vectors = {
    "puppy":  [0.9, 0.1, 0.0],
    "kitten": [0.8, 0.2, 0.1],
    "pizza":  [0.1, 0.9, 0.0],
    "laptop": [0.0, 0.1, 0.9],
}
for word, v in vectors.items():
    print(f"puppy vs {word:6}: {cosine(vectors['puppy'], v):.2f}")
`),
        tip("Real embeddings have hundreds or thousands of numbers, learned by a model. You don't choose what each number means. The model does."),
      ],
      exercise: {
        prompt: "Write `cosine(a, b)` and `most_similar(query, vectors)` which returns the **name** (key) in the `vectors` dict whose vector is most similar to `query`.",
        starter: py`
import math

def cosine(a, b):
    pass

def most_similar(query, vectors):
    pass
`,
        hint: "max(vectors, key=lambda name: cosine(query, vectors[name]))",
        solution: py`
import math

def cosine(a, b):
    dot = sum(x * y for x, y in zip(a, b))
    return dot / (math.sqrt(sum(x * x for x in a)) * math.sqrt(sum(y * y for y in b)))

def most_similar(query, vectors):
    return max(vectors, key=lambda name: cosine(query, vectors[name]))
`,
        tests: [
          test("Same direction is 1", py`assert abs(cosine([1, 2], [2, 4]) - 1) < 1e-9`),
          test("At right angles is 0", py`assert abs(cosine([1, 0], [0, 1])) < 1e-9`),
          test("Finds the closest", py`
vecs = {"puppy": [0.9, 0.1, 0], "pizza": [0.1, 0.9, 0], "laptop": [0, 0.1, 0.9]}
assert most_similar([0.8, 0.2, 0.1], vecs) == "puppy"
assert most_similar([0.1, 0.2, 0.95], vecs) == "laptop"
`),
        ],
      },
    },
  ],
};
