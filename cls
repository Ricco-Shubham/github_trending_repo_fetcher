[33mcommit 531f9ecd5c34631b95ba989b958f78e67a2c227e[m[33m ([m[1;36mHEAD[m[33m -> [m[1;32mmain[m[33m)[m
Author: Shubham Singh <officeshubhamsingh@gmail.com>
Date:   Fri Oct 3 20:04:36 2025 +0530

    first commit

[1mdiff --git a/09-08-2025.pdf b/09-08-2025.pdf[m
[1mdeleted file mode 100644[m
[1mindex e91cc52..0000000[m
[1m--- a/09-08-2025.pdf[m
[1m+++ /dev/null[m
[36m@@ -1 +0,0 @@[m
[31m-[m
[1mdiff --git a/README.md b/README.md[m
[1mindex 045d5cd..4825ce2 100644[m
[1m--- a/README.md[m
[1m+++ b/README.md[m
[36m@@ -3,7 +3,7 @@[m
 ### Installation Instruction[m
 [m
 ```bash[m
[31m-conda create -n github_star_repo python=3.11 -y[m
[31m-conda activate github_star_repo[m
[32m+[m[32mconda create -n github_trending_repo_fetcher python=3.11 -y[m
[32m+[m[32mconda activate github_trending_repo_fetcher[m
 pip install -r requirements.txt[m
 ```"# github_trending_repo_fetcher" [m
[1mdiff --git a/config/config.yaml b/config/config.yaml[m
[1mindex 3ca9b0f..19177ca 100644[m
[1m--- a/config/config.yaml[m
[1m+++ b/config/config.yaml[m
[36m@@ -1,6 +1,6 @@[m
 scraper:[m
   trending_url: "https://github.com/trending"[m
[31m-  since: "monthly" # daily, weekly, monthly[m
[32m+[m[32m  since: "daily" # daily, weekly, monthly[m
   user_agent: "Mozilla/5.0 (Windows NT 10.0; Win64; x64)"[m
 [m
 database:[m
[1mdiff --git a/data/github_trending.db b/data/github_trending.db[m
[1mindex 11cd3be..55dfd32 100644[m
Binary files a/data/github_trending.db and b/data/github_trending.db differ
[1mdiff --git a/instructions.txt b/instructions.txt[m
[1mindex 00859e9..14a507c 100644[m
[1m--- a/instructions.txt[m
[1m+++ b/instructions.txt[m
[36m@@ -1,3 +1,3 @@[m
[31m-conda create -n github_star_repo python=3.11 -y[m
[31m-conda activate github_star_repo[m
[32m+[m[32mconda create -n github_trending_repo_fetcher python=3.11 -y[m
[32m+[m[32mconda activate ggithub_trending_repo_fetcher[m
 pip install -r requirements.txt[m
\ No newline at end of file[m
[1mdiff --git a/output/top_repos_plot.png b/output/top_repos_plot.png[m
[1mindex d459d56..413e569 100644[m
Binary files a/output/top_repos_plot.png and b/output/top_repos_plot.png differ
[1mdiff --git a/src/__pycache__/database.cpython-312.pyc b/src/__pycache__/database.cpython-312.pyc[m
[1mnew file mode 100644[m
[1mindex 0000000..23cbc8b[m
Binary files /dev/null and b/src/__pycache__/database.cpython-312.pyc differ
[1mdiff --git a/src/__pycache__/plotting.cpython-312.pyc b/src/__pycache__/plotting.cpython-312.pyc[m
[1mnew file mode 100644[m
[1mindex 0000000..5a9d709[m
Binary files /dev/null and b/src/__pycache__/plotting.cpython-312.pyc differ
[1mdiff --git a/src/__pycache__/scraper.cpython-312.pyc b/src/__pycache__/scraper.cpython-312.pyc[m
[1mnew file mode 100644[m
[1mindex 0000000..0583700[m
Binary files /dev/null and b/src/__pycache__/scraper.cpython-312.pyc differ
[1mdiff --git a/src/__pycache__/stats.cpython-312.pyc b/src/__pycache__/stats.cpython-312.pyc[m
[1mnew file mode 100644[m
[1mindex 0000000..7c16fe4[m
Binary files /dev/null and b/src/__pycache__/stats.cpython-312.pyc differ
[1mdiff --git a/src/__pycache__/utils.cpython-312.pyc b/src/__pycache__/utils.cpython-312.pyc[m
[1mnew file mode 100644[m
[1mindex 0000000..d2ce470[m
Binary files /dev/null and b/src/__pycache__/utils.cpython-312.pyc differ
[1mdiff --git a/src/utils.py b/src/utils.py[m
[1mindex e85eaa2..9eb3e79 100644[m
[1m--- a/src/utils.py[m
[1m+++ b/src/utils.py[m
[36m@@ -9,9 +9,9 @@[m [mdef load_config(path: str) -> dict:[m
 def ensure_folder_exists(folder_path: str):[m
     os.makedirs(folder_path, exist_ok=True)[m
 [m
[31m-# def get_today_date() -> str:[m
[31m-#     return datetime.now().strftime("%Y-%m-%d")[m
[31m-[m
 def get_today_date() -> str:[m
[31m-    yesterday = datetime.now() - timedelta(days=3)[m
[31m-    return yesterday.strftime("%Y-%m-%d")[m
\ No newline at end of file[m
[32m+[m[32m    return datetime.now().strftime("%Y-%m-%d")[m
[32m+[m
[32m+[m[32m# def get_today_date() -> str:[m
[32m+[m[32m#     yesterday = datetime.now() - timedelta(days=3)[m
[32m+[m[32m#     return yesterday.strftime("%Y-%m-%d")[m
\ No newline at end of file[m
[1mdiff --git a/test/ai_wikipedia_summary.csv b/test/ai_wikipedia_summary.csv[m
[1mdeleted file mode 100644[m
[1mindex 90581ce..0000000[m
[1m--- a/test/ai_wikipedia_summary.csv[m
[1m+++ /dev/null[m
[36m@@ -1,4 +0,0 @@[m
[31m-field,value[m
[31m-heading,Artificial intelligence[m
[31m-first_paragraph,"Artificial intelligence(AI) is the capability ofcomputational systemsto perform tasks typically associated withhuman intelligence, such aslearning,reasoning,problem-solving,perception, anddecision-making. It is afield of researchincomputer sciencethat develops and studies methods andsoftwarethat enable machines toperceive their environmentand uselearningandintelligenceto take actions that maximize their chances of achieving defined goals.[1]"[m
[31m-top_internal_links_count,1786[m
[1mdiff --git a/test/beautiful_soup_tutorial.ipynb b/test/beautiful_soup_tutorial.ipynb[m
[1mdeleted file mode 100644[m
[1mindex b9ed3d1..0000000[m
[1m--- a/test/beautiful_soup_tutorial.ipynb[m
[1m+++ /dev/null[m
[36m@@ -1,2074 +0,0 @@[m
[31m-{[m
[31m- "cells": [[m
[31m-  {[m
[31m-   "cell_type": "markdown",[m
[31m-   "id": "ed7d1b96",[m
[31m-   "metadata": {},[m
[31m-   "source": [[m
[31m-    "# Check if scraping is allowed using robots.txt"[m
[31m-   ][m
[31m-  },[m
[31m-  {[m
[31m-   "cell_type": "code",[m
[31m-   "execution_count": 1,[m
[31m-   "id": "f2e3f63c",[m
[31m-   "metadata": {},[m
[31m-   "outputs": [],[m
[31m-   "source": [[m
[31m-    "from urllib import robotparser\n",[m
[31m-    "\n",[m
[31m-    "robots_url = \"https://en.wikipedia.org/robots.txt\"\n",[m
[31m-    "rp = robotparser.RobotFileParser()\n",[m
[31m-    "rp.set_url(robots_url)\n",[m
[31m-    "rp.read()"[m
[31m-   ][m
[31m-  },[m
[31m-  {[m
[31m-   "cell_type": "code",[m
[31m-   "execution_count": 4,[m
[31m-   "id": "ae3c035b",[m
[31m-   "metadata": {},[m
[31m-   "outputs": [[m
[31m-    {[m
[31m-     "name": "stdout",[m
[31m-     "output_type": "stream",[m
[31m-     "text": [[m
[31m-      "Allowed to scrape? True\n"[m
[31m-     ][m
[31m-    }[m
[31m-   ],[m
[31m-   "source": [[m
[31m-    "target = \"https://en.wikipedia.org/wiki/Artificial_intelligence\"\n",[m
[31m-    "print(\"Allowed to scrape?\", rp.can_fetch(\"*\", target))"[m
[31m-   ][m
[31m-  },[m
[31m-  {[m
[31m-   "cell_type": "markdown",[m
[31m-   "id": "7f8835cf",[m
[31m-   "metadata": {},[m
[31m-   "source": [[m
[31m-    "# Sending an HTTP GET request"[m
[31m-   ][m
[31m-  },[m
[31m-  {[m
[31m-   "cell_type": "code",[m
[31m-   "execution_count": 6,[m
[31m-   "id": "be7df3d6",[m
[31m-   "metadata": {},[m
[31m-   "outputs": [],[m
[31m-   "source": [[m
[31m-    "import requests"[m
[31m-   ][m
[31m-  },[m
[31m-  {[m
[31m-   "cell_type": "code",[m
[31m-   "execution_count": 9,[m
[31m-   "id": "42da02f3",[m
[31m-   "metadata": {},[m
[31m-   "outputs": [],[m
[31m-   "source": [[m
[31m-    "url = \"https://en.wikipedia.org/wiki/Artificial_intelligence\"\n",[m
[31m-    "headers = None\n",[m
[31m-    "\n",[m
[31m-    "resp = requests.get(url, headers=headers, timeout=5)"[m
[31m-   ][m
[31m-  },[m
[31m-  {[m
[31m-   "cell_type": "code",[m
[31m-   "execution_count": 18,[m
[31m-   "id": "66af93d5",[m
[31m-   "metadata": {},[m
[31m-   "outputs": [[m
[31m-    {[m
[31m-     "name": "stdout",[m
[31m-     "output_type": "stream",[m
[31m-     "text": [[m
[31m-      "Status code : 200\n",[m
[31m-      "Content-Type : text/html; charset=UTF-8\n",[m
[31m-      "First 100 char of HTML page : <!DOCTYPE html>\n",[m
[31m-      "<html class=\"client-nojs vector-feature-language-in-header-enabled vector-feature-la\n"[m
[31m-     ][m
[31m-    }[m
[31m-   ],[m
[31m-   "source": [[m
[31m-    "print(f\"Status code : {resp.status_code}\")\n",[m
[31m-    "print(f\"Content-Type : {resp.headers.get('Content-Type')}\")\n",[m
[31m-    "print(f\"First 100 char of HTML page : {resp.text[:100]}\")"[m
[31m-   ][m
[31m-  },[m
[31m-  {[m
[31m-   "cell_type": "markdown",[m
[31m-   "id": "c9f1456c",[m
[31m-   "metadata": {},[m
[31m-   "source": [[m
[31m-    "# Parsing HTML with BeautifulSoup"[m
[31m-   ][m
[31m-  },[m
[31m-  {[m
[31m-   "cell_type": "code",[m
[31m-   "execution_count": 19,[m
[31m-   "id": "99914530",[m
[31m-   "metadata": {},[m
[31m-   "outputs": [],[m
[31m-   "source": [[m
[31m-    "from bs4 import BeautifulSoup"[m
[31m-   ][m
[31m-  },[m
[31m-  {[m
[31m-   "cell_type": "code",[m
[31m-   "execution_count": 20,[m
[31m-   "id": "add95411",[m
[31m-   "metadata": {},[m
[31m-   "outputs": [],[m
[31m-   "source": [[m
[31m-    "soup = BeautifulSoup(resp.text, \"lxml\")\n",[m
[31m-    "# soup = BeautifulSoup(resp.text, \"html.parser\")"[m
[31m-   ][m
[31m-  },[m
[31m-  {[m
[31m-   "cell_type": "code",[m
[31m-   "execution_count": 22,[m
[31m-   "id": "78712d0d",[m
[31m-   "metadata": {},[m
[31m-   "outputs": [[m
[31m-    {[m
[31m-     "data": {[m
[31m-      "text/plain": [[m
[31m-       "'Artificial intelligence - Wikipedia'"[m
[31m-      ][m
[31m-     },[m
[31m-     "execution_count": 22,[m
[31m-     "metadata": {},[m
[31m-     "output_type": "execute_result"[m
[31m-    }[m
[31m-   ],[m
[31m-   "source": [[m
[31m-    "soup.title.get_text()"[m
[31m-   ][m
[31m-  },[m
[31m-  {[m
[31m-   "cell_type": "code",[m
[31m-   "execution_count": 23,[m
[31m-   "id": "93abe863",[m
[31m-   "metadata": {},[m
[31m-   "outputs": [[m
[31m-    {[m
[31m-     "name": "stdout",[m
[31m-     "output_type": "stream",[m
[31m-     "text": [[m
[31m-      "Main heading :  Artificial intelligence\n"[m
[31m-     ][m
[31m-    }[m
[31m-   ],[m
[31m-   "source": [[m
[31m-    "heading = soup.find(\"h1\", id=\"firstHeading\").get_text(strip=True)\n",[m
[31m-    "print(\"Main heading : \", heading)"[m
[31m-   ][m
[31m-  },[m
[31m-  {[m
[31m-   "cell_type": "code",[m
[31m-   "execution_count": 28,[m
[31m-   "id": "001d04a5",[m
[31m-   "metadata": {},[m
[31m-   "outputs": [[m
[31m-    {[m
[31m-     "name": "stdout",[m
[31m-     "output_type": "stream",[m
[31m-     "text": [[m
[31m-      "First paragraph : Artificial intelligence(AI) is the capability ofcomputational systemsto perform tasks typically associated withhuman intelligence, such aslearning,reasoning,problem-solving,perception, anddecision-making. It is afield of researchincomputer sciencethat develops and studies methods andsoftwarethat enable machines toperceive their environmentand uselearningandintelligenceto take actions that maximize their chances of achieving defined goals.[1]\n"[m
[31m-     ][m
[31m-    }[m
[31m-   ],[m
[31m-   "source": [[m
[31m-    "content_div = soup.find(\"div\", id=\"mw-content-text\")\n",[m
[31m-    "\n",[m
[31m-    "first_paragraph = \"\"\n",[m
[31m-    "\n",[m
[31m-    "for p in content_div.find_all(\"p\"):\n",[m
[31m-    "    text = p.get_text(strip=True)\n",[m
[31m-    "    if len(text) > 50:\n",[m
[31m-    "        first_paragraph = text\n",[m
[31m-    "        break\n",[m
[31m-    "\n",[m
[31m-    "print(f\"First paragraph : {first_paragraph}\")"[m
[31m-   ][m
[31m-  },[m
[31m-  {[m
[31m-   "cell_type": "code",[m
[31m-   "execution_count": 30,[m
[31m-   "id": "0e836fa9",[m
[31m-   "metadata": {},[m
[31m-   "outputs": [[m
[31m-    {[m
[31m-     "name": "stdout",[m
[31m-     "output_type": "stream",[m
[31m-     "text": [[m
[31m-      "Internal wiki links found:  1786\n",[m
[31m-      "Sample links: \n",[m
[31m-      "https://en.wikipedia.org/wiki/Robopocalypse\n",[m
[31m-      "https://en.wikipedia.org/wiki/Andy_Clark\n",[m
[31m-      "https://en.wikipedia.org/wiki/Prompt_(natural_language)\n",[m
[31m-      "https://en.wikipedia.org/wiki/Aristotle\n",[m
[31m-      "https://en.wikipedia.org/wiki/Transformer_(machine_learning_model)\n",[m
[31m-      "https://en.wikipedia.org/wiki/Greenhouse_gas_emissions\n",[m
[31m-      "https://en.wikipedia.org/wiki/Asilomar_Conference_on_Beneficial_AI\n",[m
[31m-      "https://en.wikipedia.org/wiki/Neurons\n",[m
[31m-      "https://en.wikipedia.org/wiki/First-order_logic\n",[m
[31m-      "https://en.wikipedia.org/wiki/Problem_of_other_minds\n",[m
[31m-      "https://en.wikipedia.org/wiki/Fifth_generation_computer\n",[m
[31m-      "https://en.wikipedia.org/wiki/Norvig\n",[m
[31m-      "https://en.wikipedia.org/wiki/Artificial_intelligence_content_detection\n",[m
[31m-      "https://en.wikipedia.org/wiki/IRobot\n",[m
[31m-      "https://en.wikipedia.org/wiki/Genetic_algorithms\n",[m
[31m-      "https://en.wikipedia.org/wiki/Harvest_Automation\n",[m
[31m-      "https://en.wikipedia.org/wiki/Adaptable_robotics\n",[m
[31m-      "https://en.wikipedia.org/wiki/Automation\n",[m
[31m-      "https://en.wikipedia.org/wiki/Philosophy_of_economics\n",[m
[31m-      "https://en.wikipedia.org/wiki/Philosophy\n",[m
[31m-      "https://en.wikipedia.org/wiki/Intelligence_explosion\n",[m
[31m-      "https://en.wikipedia.org/wiki/Ubiquitous_computing\n",[m
[31m-      "https://en.wikipedia.org/wiki/AAAI\n",[m
[31m-      "https://en.wikipedia.org/wiki/SHRDLU\n",[m
[31m-      "https://en.wikipedia.org/wiki/Observation\n",[m
[31m-      "https://en.wikipedia.org/wiki/Scientific_law\n",[m
[31m-      "https://en.wikipedia.org/wiki/Echo_state_network\n",[m
[31m-      "https://en.wikipedia.org/wiki/Sergei_P._Kurdyumov\n",[m
[31m-      "https://en.wikipedia.org/wiki/Scientific_Revolution\n",[m
[31m-      "https://en.wikipedia.org/wiki/Computation_time\n",[m
[31m-      "https://en.wikipedia.org/wiki/Artificial_intelligence_in_industry\n",[m
[31m-      "https://en.wikipedia.org/wiki/Intractable_problem\n",[m
[31m-      "https://en.wikipedia.org/wiki/Generative_artificial_intelligence\n",[m
[31m-      "https://en.wikipedia.org/wiki/DeepMind\n",[m
[31m-      "https://en.wikipedia.org/wiki/Strong_AI_hypothesis\n",[m
[31m-      "https://en.wikipedia.org/wiki/Rationalism\n",[m
[31m-      "https://en.wikipedia.org/wiki/Runway_(company)#Services_and_technologies\n",[m
[31m-      "https://en.wikipedia.org/wiki/Isaac_Newton\n",[m
[31m-      "https://en.wikipedia.org/wiki/Carl_Benedikt_Frey\n",[m
[31m-      "https://en.wikipedia.org/wiki/Batch_normalization\n",[m
[31m-      "https://en.wikipedia.org/wiki/Design_of_experiments\n",[m
[31m-      "https://en.wikipedia.org/wiki/System_on_a_chip\n",[m
[31m-      "https://en.wikipedia.org/wiki/Military_applications_of_artificial_intelligence\n",[m
[31m-      "https://en.wikipedia.org/wiki/Human%E2%80%93computer_interaction\n",[m
[31m-      "https://en.wikipedia.org/wiki/Prolog\n",[m
[31m-      "https://en.wikipedia.org/wiki/Expert_systems\n",[m
[31m-      "https://en.wikipedia.org/wiki/Sentiment_analysis\n",[m
[31m-      "https://en.wikipedia.org/wiki/HP_Newquist\n",[m
[31m-      "https://en.wikipedia.org/wiki/W._Ross_Ashby\n",[m
[31m-      "https://en.wikipedia.org/wiki/Decision_tree\n",[m
[31m-      "https://en.wikipedia.org/wiki/Descriptive_research\n",[m
[31m-      "https://en.wikipedia.org/wiki/Quantum_computing\n",[m
[31m-      "https://en.wikipedia.org/wiki/Convolution\n",[m
[31m-      "https://en.wikipedia.org/wiki/Companion_robot\n",[m
[31m-      "https://en.wikipedia.org/wiki/Human_Compatible#Russell's_three_principles\n",[m
[31m-      "https://en.wikipedia.org/wiki/Scientific_formalism\n",[m
[31m-      "https://en.wikipedia.org/wiki/Theory_of_computation\n",[m
[31m-      "https://en.wikipedia.org/wiki/ALGOL_60\n",[m
[31m-      "https://en.wikipedia.org/wiki/Hexapod_(robotics)\n",[m
[31m-      "https://en.wikipedia.org/wiki/Government_Accountability_Office\n",[m
[31m-      "https://en.wikipedia.org/wiki/Embedded_system\n",[m
[31m-      "https://en.wikipedia.org/wiki/Electronic_design_automation\n",[m
[31m-      "https://en.wikipedia.org/wiki/Synthetic_intelligence\n",[m
[31m-      "https://en.wikipedia.org/wiki/Cyberwarfare\n",[m
[31m-      "https://en.wikipedia.org/wiki/Anti-realism\n",[m
[31m-      "https://en.wikipedia.org/wiki/Linguistics\n",[m
[31m-      "https://en.wikipedia.org/wiki/The_New_Yorker\n",[m
[31m-      "https://en.wikipedia.org/wiki/Analytic%E2%80%