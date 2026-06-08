"""
Day 1 Workshop: CLI Task Tracker
Stores tasks in tasks.json so they persist between sessions.
Commands: add, list, complete, delete
"""

import json
import sys
from pathlib import Path

TASKS_FILE = Path(__file__).parent / "tasks.json"


def load_tasks():
    if not TASKS_FILE.exists():
        return []
    return json.loads(TASKS_FILE.read_text())


def save_tasks(tasks):
    TASKS_FILE.write_text(json.dumps(tasks, indent=2))


def add_task(description):
    tasks = load_tasks()
    tasks.append({"id": len(tasks) + 1, "description": description, "done": False})
    save_tasks(tasks)
    print(f"Added: {description}")


def list_tasks():
    tasks = load_tasks()
    if not tasks:
        print("No tasks yet. Add one with: python task_tracker.py add 'your task'")
        return
    for task in tasks:
        status = "[x]" if task["done"] else "[ ]"
        print(f"{task['id']}. {status} {task['description']}")


def complete_task(task_id):
    tasks = load_tasks()
    for task in tasks:
        if task["id"] == int(task_id):
            task["done"] = True
            save_tasks(tasks)
            print(f"Completed: {task['description']}")
            return
    print(f"Task {task_id} not found.")


def delete_task(task_id):
    tasks = load_tasks()
    tasks = [t for t in tasks if t["id"] != int(task_id)]
    save_tasks(tasks)
    print(f"Deleted task {task_id}.")


COMMANDS = {"add": add_task, "list": list_tasks, "complete": complete_task, "delete": delete_task}

if __name__ == "__main__":
    if len(sys.argv) < 2 or sys.argv[1] not in COMMANDS:
        print("Usage: python task_tracker.py [add|list|complete|delete] [args]")
        sys.exit(1)

    command = sys.argv[1]
    args = sys.argv[2:]

    if command == "list":
        list_tasks()
    else:
        COMMANDS[command](*args)
