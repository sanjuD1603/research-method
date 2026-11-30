# State of the Art

## Productivity of AI coding tools

Companies say AI makes developers more productive, so they need fewer of them. Early evidence came from a lab experiment. Developers who used GitHub Copilot built a small HTTP server 55.8% faster than those who did not [4]. The strongest field evidence comes from Cui et al. [5]. They studied 4,867 developers at Microsoft, Accenture and a Fortune 100 company. Developers with AI completed 26% more tasks. Junior developers gained the most.

Other studies do not agree. Becker et al. ran a randomised trial with 16 experienced open-source developers [6]. They worked on 246 real issues in projects they knew well. With AI, tasks took 19% longer. But the developers believed AI had made them about 20% faster. Vaithilingam et al. found something similar: Copilot did not save time, but users still liked it [7]. Barke et al. help explain this [8]. Developers use AI in two ways. In "acceleration" mode, they already know what to write. In "exploration" mode, they do not. AI helps mostly in acceleration mode. Liang et al. surveyed 410 developers [9]. The main reasons developers did not use AI were that its code missed requirements and was hard to control.

There is also a bigger problem: what does "productivity" mean? Razzaq et al. reviewed 218 papers [10]. They show that developer productivity depends on many factors of developer experience, not only on speed. Most AI studies measure tasks completed, or the time to build a new feature. Few measure the later work of understanding, changing and fixing that code. This is a weak base for decisions about cutting staff.

## Maintainability and quality of AI-assisted code

A few studies look beyond speed. Borg et al. ran a two-phase experiment with 151 participants, and 95% of them were professionals [11]. In Phase 1, participants added a feature, with or without AI. In Phase 2, other developers changed that code without AI. The study found no clear difference in how easy the code was to change. However, the tasks were small. Also, the second group never needed knowledge from the original authors. The authors themselves warn about "cognitive debt": developers may think less about code that AI writes for them.

Security studies are more worrying. Pearce et al. tested 1,689 programs written by Copilot in security-related situations [12]. About 40% of them had security weaknesses. In a user study, Perry et al. found that people who used AI wrote less secure code [13]. But they were more sure that their code was secure. Both studies used short tasks and older AI models, so the risk may be smaller with today's tools. Still, together with [6], they show a pattern: developers trust AI output more than its measured quality deserves.

## Program comprehension and information seeking

Understanding code takes up most of a developer's time. Xia et al. studied 78 professional developers over 3,148 working hours [14]. Developers spent about 58% of their time on program comprehension. Senior developers spent less of their time on it than juniors. This suggests that knowledge of a system, built up over years, makes maintenance faster.

Much of this knowledge is not in the code. Sharif et al. showed that open-source developers rely a lot on other people to find the information they need [15]. They ask questions through mailing lists. So understanding a system is partly social: developers learn it by asking the people who built it. This leads to a question that the productivity studies above do not ask. If AI writes the code, and the developers who used the AI are laid off, who is left to ask?

## Knowledge loss when developers leave

Software Engineering research has studied what happens when developers leave. Rigby et al. measured knowledge loss in Chromium and in a project at Avaya [16]. When a few key developers left, large parts of the system were "abandoned": nobody left on the team knew that code. Nassif and Robillard repeated this on more projects [17]. They found that extreme knowledge loss is rare, but very harmful. Robillard interviewed practitioners and built a framework of the causes and effects of knowledge loss [18]. The effects include lower code quality and slower teams. He also found that planned departures allow knowledge to be handed over, while sudden departures do not.

This research is very relevant, but it was done before generative AI. It assumes that the person who wrote the code understands it. AI-generated code breaks this assumption. The code may have a named author who never fully understood it.

## Job-market background

Job-market studies show where the cuts fall. Brynjolfsson et al. used US payroll data [19]. In the jobs most exposed to AI, including software development, employment for workers aged 22 to 25 fell by 16% compared with other groups. Employment for experienced workers stayed stable. In contrast, Humlum and Vestergaard found no clear effect on earnings or working hours in Denmark, two years after ChatGPT was released [20]. If companies stop hiring juniors but keep seniors, today's teams may cope. The long-term risk is a missing generation of developers who would have built up knowledge of the systems.
