# OpenTodo Wall

1. Write a **Setup code** of 12 characters or more in **Configuration**, and start the add-on. The first install takes a
   minute: Home Assistant builds it on your machine.
2. **Open Web UI** opens it on port 8421 of your Home Assistant machine. Make your account with the setup code.
3. To connect the OpenTodo or Read add-on, turn on **Apps on my network**, and use this machine's address, such as
   `http://192.168.1.10:8080` (not `localhost`).

It opens in its own tab, not in Home Assistant's sidebar, because it needs an address of its own. Behind a reverse proxy
with https, write that address in **Address**.

Your walls and pictures are in the add-on, and Home Assistant's backups include them; the add-on stops while they are copied.

Guide: https://github.com/OpenTodoApp/OpenTodoWall/blob/main/docs/using.md. Problems: https://github.com/OpenTodoApp/OpenTodoWall/issues
