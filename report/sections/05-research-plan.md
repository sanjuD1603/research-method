# Preliminary Research Plan

**Design.** We propose a mixed-methods study with three parts. Each part answers one RQ and uses a different data source. This lets us compare (triangulate) the results.

## Study 1: Repository mining (RQ1)

We will choose 10 to 20 open-source projects backed by companies that announced AI-related layoffs between 2024 and 2026. Using the git history, we will measure knowledge loss (abandoned files and lines) before and after the layoff date. We will follow the methods of Rigby et al. [16] and Nassif and Robillard [17]. We will mark AI-assisted commits using clear signs, such as AI co-author lines in commit messages and pull requests opened by coding agents. Much AI use leaves no trace, so this count is a minimum, and we will report it that way.

## Study 2: Comprehension experiment (RQ2)

About 30 developers will do maintenance tasks on a codebase they do not know, such as feature location and a small change. Each participant will work on both AI-generated and human-written modules of similar size and complexity (a within-subjects design). They cannot ask the original author. We will measure time and correctness. We will also record think-aloud comments and how participants look for information (files opened, searches, questions asked). This builds on the design of Borg et al. [11], but removes the authors and uses unfamiliar code.

## Study 3: Interviews (RQ3)

We will interview 10 to 12 developers and engineering managers from teams that went through AI-related cuts, including some that later rehired. The interview guide (Appendix A) asks for real examples, not opinions. We will analyse the transcripts with thematic analysis [21]. We will start with Robillard's knowledge-loss framework [18] as our first set of codes.

## Validity, ethics and timeline

Open-source projects may not represent closed company code. Also, interviewees may defend their company's decisions. We reduce these risks by comparing all three data sources. The study needs approval from the UL Faculty Research Ethics Committee, and all participants will stay anonymous. Study 1 runs from January to February 2027, Study 2 from March to April, and Study 3 from April to June. This matches the MSc dissertation period.
