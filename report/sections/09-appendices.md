# Appendix A: Interview Guide (Study 3, about 45 minutes)

Opening: explain the purpose, confirm consent and anonymity, ask permission to record.

1. What is your role, how long have you worked on this system, and how big is the team now compared with before the cuts?
2. Which AI coding tools does the team use, and roughly what share of new code do they produce?
3. When the cuts happened, what reasons were given? Was AI named? What was said exactly?
4. Think of a recent change to code written by someone who has since left. How did you work out what it did? Who or what did you ask?
5. Was any of that code AI-generated? Did that make it easier or harder to understand? Please give an example.
6. Are there parts of the system that nobody on the team now understands well? How did you find out?
7. Since the cuts, has the time spent on code review, debugging or incidents changed? Can you give an example?
8. Did anyone who left hand over their knowledge first? How much notice was there?
9. Has the team rehired for any of the roles that were cut, under the same or a different title, or through a contractor? What was the reason?
10. (Managers) What did you expect AI to save before the cuts, and what happened in practice?
11. Is there anything we have not asked that matters here?

Close: thank the participant and offer a summary of the findings.

# Appendix B: Comprehension Task Protocol (Study 2 and pilot)

**Setup:** an unfamiliar Java project with two modules of similar size and complexity: Module X written by a person, Module Y generated with an AI assistant. Authorship is hidden from participants. The order of modules is swapped between participants.

**Warm-up (5 min):** a short tour of the project structure; no code explanation.

**Task 1, feature location (15 min per module):** "Find where the system does [feature] and explain how it works."

**Task 2, small change (15 min per module):** "Change [feature] so that [new behaviour]."

**Think-aloud:** participants say what they are looking for and why. If silent for 20 seconds, prompt: "What are you thinking now?"

**Record:** completion time, correctness (checked by tests), files opened, searches, and any "I would ask the author" moments.

**Debrief (5 min):** which module was harder, and why?

# Appendix C: Repository-Mining Sheet (Study 1 and pilot)

| Field | Values / instructions |
|---|---|
| Repository | Name and URL |
| Sponsoring company | Name, and the date of its AI-attributed layoff announcement |
| Study window | 12 months before and 12 months after the announcement |
| Active contributors | Count of employees of the sponsor who committed in each period |
| Contributors who stopped | Employee contributors with no commits in the 6 months after the announcement |
| Abandoned files | Files whose main authors all stopped, following [16], [17] |
| AI-assisted commits | Commits with AI co-author trailers, AI tool messages or coding-agent authors (lower bound) |
| Abandoned AI-assisted files | Abandoned files that include AI-assisted commits |
| Issue response time | Median time to first response on issues, before vs after |
| Notes | Problems with data or matching dates |
