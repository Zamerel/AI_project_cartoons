"""GUI (tkinter) + clipspy"""
import json
import tkinter as tk
from pathlib import Path
from tkinter import messagebox
import clips

BASE = Path(__file__).parent
KB_PATH = BASE / "kb" / "cartoons.clp"
TXT_PATH = BASE / "resources" / "texts_en.json"


class App:
    def __init__(self, root):
        self.root = root
        self.txt = json.loads(TXT_PATH.read_text(encoding="utf-8"))
        root.title(self.txt["ui"]["title"])
        self.frame = tk.Frame(root, padx=20, pady=20)
        self.frame.pack(fill="both", expand=True)

        self.env = clips.Environment()
        self.env.load(str(KB_PATH))
        self.restart()

    # communication with clips
    def restart(self):
        self.env.reset()
        self.env.run()
        self.next_screen()

    def pending_questions(self):
        return list(self.env.find_template("question").facts())

    def solutions(self):
        return [str(f["id"]) for f in self.env.find_template("solution").facts()]

    def send_answer(self, qid, values):
        self.env.assert_string(
            f"(answer (question {qid}) (value {' '.join(values)}))")
        self.env.run()
        self.next_screen()

    # screens
    def clear(self):
        for w in self.frame.winfo_children():
            w.destroy()

    def next_screen(self):
        pending = self.pending_questions()
        if pending:
            self.show_question(pending[0])
        else:
            self.show_result()

    def show_question(self, fact):
        qid, qtype = str(fact["id"]), str(fact["type"])
        options = [str(o) for o in fact["options"]]
        q = self.txt["questions"][qid]

        self.clear()
        tk.Label(self.frame, text=q["text"], font=("Arial", 13, "bold"),
                 wraplength=420, justify="left").pack(anchor="w", pady=(0, 10))

        if qtype == "single":
            var = tk.StringVar(value="")
            for o in options:
                tk.Radiobutton(self.frame, text=q["options"][o], variable=var,
                               value=o).pack(anchor="w")
            get_selected = lambda: [var.get()] if var.get() else []
        else:  # multi
            vars_ = {o: tk.IntVar() for o in options}
            for o in options:
                tk.Checkbutton(self.frame, text=q["options"][o],
                               variable=vars_[o]).pack(anchor="w")
            get_selected = lambda: [o for o in options if vars_[o].get()]

        def on_next():
            selected = get_selected()
            if not selected:
                messagebox.showinfo("", self.txt["ui"]["pick_something"])
                return
            self.send_answer(qid, selected)

        tk.Button(self.frame, text=self.txt["ui"]["next"],
                  command=on_next).pack(pady=15)

    def show_result(self):
        self.clear()
        ids = self.solutions()
        if ids:
            tk.Label(self.frame, text=self.txt["ui"]["result_header"],
                     font=("Arial", 13, "bold")).pack(anchor="w", pady=(0, 10))
            for i in ids:
                tk.Label(self.frame, text="• " + self.txt["solutions"][i]).pack(anchor="w")
        else:
            tk.Label(self.frame, text=self.txt["ui"]["no_results"]).pack()
        tk.Button(self.frame, text=self.txt["ui"]["restart"],
                  command=self.restart).pack(pady=15)


if __name__ == "__main__":
    root = tk.Tk()
    App(root)
    root.mainloop()
