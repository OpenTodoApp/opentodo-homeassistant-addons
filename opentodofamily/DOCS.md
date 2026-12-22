# OpenTodoFamily

1. You need an OpenTodo, version 1.18 or later. The **OpenTodo** add-on in this repository is one.
2. Write a **Setup code** of 12 characters or more in **Configuration**, and start the add-on. The first install takes a
   minute: Home Assistant builds it on your machine.
3. **Open Web UI** opens it on port 8419 of your Home Assistant machine. Enter the setup code, then the address of your
   OpenTodo, such as `http://192.168.1.10:8080` (not `localhost`), and sign in with the account that owns the workspace of
   your home.

It answers only at the address where you connected the home. To move to another one, for example to https behind a
reverse proxy, write it in **Address**. It opens in its own tab, not in Home Assistant's sidebar, because it needs an
address of its own.

The home itself is in OpenTodo. The add-on keeps the sign-ins and the key that protects them, and Home Assistant's
backups include both; the add-on stops while they are copied.

Guide: https://github.com/OpenTodoApp/OpenTodoFamily/blob/main/docs/using.md. Problems: https://github.com/OpenTodoApp/OpenTodoFamily/issues
