## Vector DB Use Case

A traditional keyword-based search would not be enough for this kind of system. Keyword search only looks for exact words or phrases. But legal documents are complex, and the same idea can be written in many different ways. For example, a “termination clause” might not always use those exact words. So, a keyword search might miss important parts or return too many irrelevant results.

This is where a vector database becomes useful. A vector database does not just look at words, it understands the meaning behind them. It converts both the contract text and the user’s question into numerical representations (called embeddings). Then it finds sections of the document that are most similar in meaning to the question.

In this case, the 500-page contracts can be broken into smaller chunks, and each chunk is stored as a vector. When a lawyer asks a question in plain English, the system searches for the most relevant chunks based on meaning, not just keywords.

This makes the search much smarter and more accurate. Lawyers can quickly find the exact clauses they need without reading the entire document. So overall, a vector database plays a key role in making the system fast, efficient, and easy to use.