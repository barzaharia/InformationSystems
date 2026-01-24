import jinja2
import os

template_dir = r"c:\Users\User\Desktop\אביב רובין\לימודים\שנה ב\Information Systems Engineering\project_037\templates"
loader = jinja2.FileSystemLoader(template_dir)
env = jinja2.Environment(loader=loader)

# Mock Flask globals
env.globals['url_for'] = lambda endpoint, **values: endpoint
env.globals['get_flashed_messages'] = lambda **kwargs: []

try:
    print("Attempting to parse select_crew.html...")
    template = env.get_template("select_crew.html")
    print("Template parsed successfully.")
    
    # Attempt to render with dummy data
    context = {
        "required_pilots": 2,
        "required_attendants": 3,
        "pilots": [(1, "John", "Doe"), (2, "Jane", "Smith")],
        "attendants": [(1, "Alice", "Wonder"), (2, "Bob", "Builder"), (3, "Charlie", "Bucket")],
        "not_enough_pilots": False,
        "not_enough_attendants": False
    }
    rendered = template.render(**context)
    print("Template rendered successfully.")
except Exception as e:
    print(f"Error: {e}")
