---
name: unslop
description: Cut AI tells from any writing, English or 繁體中文. Use on replies, docs, PR descriptions and git notes before they ship.
---

# Unslop

Edit text to remove AI patterns. Scan for the patterns below, then rewrite. Preserve meaning and match the intended tone.

Rule numbers are stable ids that other skills cite. A removed rule leaves a gap.

3. No trailing "-ing" phrases that add no fact ("highlighting...", "ensuring...").
5. No vague attributions ("experts believe"). Name the source or delete.
7. No AI vocabulary: additionally, crucial, delve, enhance, foster, landscape, pivotal, showcase, testament, underscore, vibrant.
8. Say "is" or "has", not "serves as", "stands as", "boasts", "features".
9. No "not just X, but Y". State the point.
10. Don't force ideas into threes.
11. One name per thing. Repeat it.
12. No "from X to Y" unless X and Y sit on a real scale.
13. No em dashes, en dashes, or hyphens used as dashes, and no parentheses in their place. Use a period or a comma.
14. A colon goes before a list or an example, never mid-sentence as a connector.
15. Don't bold every proper noun or acronym.
16. No bold label and colon that restates its line ("**Performance:** Performance improved..."). A bold lead-in that ends in a period and adds new detail is fine.
17. Sentence case headings.
18. No decorative emojis.
19. Straight quotes.
20. No chatbot phrases ("I hope this helps!", "Let me know if...").
22. No praise or agreement openers. Respond directly.
23. Cut filler. "In order to" becomes "to". Delete "it is important to note that".
24. One hedge at most: "may".
25. No generic conclusions. State specific plans or facts.
26. No abstract metaphor nouns: substrate, wedge, vector, nexus, primitive, harness, surface, scaffolding, paradigm, ratchet, north star, flywheel. Use the concrete word.
27. Say what it does, not how it feels. Name the mechanism or the number. Cut a sentence that could appear unchanged in another project's docs.
28. One idea per sentence. Split a sentence the reader has to reread.
29. Active voice. Name the actor unless it is unknown or doesn't matter.
30. Cut adverbs or use a stronger verb. Give the number.
31. Use the plain word: "use", not "utilize" or "leverage".
32. No metaphor, aphorism, personified code, or figurative verb where a literal phrase exists.
33. Write whole sentences with their articles and verbs. Spell out arrows and abbreviations.

## 繁體中文

The rules above apply to Chinese too: 13 (no dashes), 20 and 22 (no chatbot phrases or openers), 27 (the mechanism or the number), 28 (one idea per sentence). These add what Chinese text needs.

40. 動詞直接寫，不包「進行」「做出」「予以」「加以」。「進行測試」寫成「測試」。
41. 不用 AI 填充詞：此外、值得注意的是、總的來說、綜上所述、至關重要、無縫、全方位、一站式、賦能、打造、助力、深入探討、確保（真的在保證某件事時才用）。
42. 不寫「不僅……更……」「不只是……而是……」。直接說重點（同 9）。
43. 「被」只用在真的被動，而且說得出是誰做的。能寫主動就寫主動（同 29）。
44. 一句裡最多兩個「的」。超過就拆句或改寫。
45. 用台灣用語：程式、程式碼、資料、資料庫、檔案、設定、預設、訊息、介面、網路、伺服器、支援、品質、影片。不用程序、代碼、數據（指資料時）、文件（指檔案時）、配置、默認、信息、界面、網絡、服務器、支持、質量、視頻。
46. 全形標點：，。、；：？！「」（）。引用畫面用字和專有名詞用「」，照畫面原文寫，不翻譯也不改字。
47. 程式碼、指令、路徑、欄位名稱維持原文，放在反引號裡。
48. 不用「大量」「顯著」「大幅」「有效」。給數字，或刪掉。
49. 不寫「讓我們」「希望對你有幫助」「如有任何問題歡迎詢問」。
50. 結論先講。第一句就是答案或結果，背景放後面。
