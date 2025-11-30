# Ruby Demo Site

![Ruby](https://img.shields.io/badge/ruby-3.2.9-red)
![Sinatra](https://img.shields.io/badge/sinatra-2.2-blue)
![I18n](https://img.shields.io/badge/i18n-1.14-lightgrey)
![Tailwind](https://img.shields.io/badge/tailwindcss-latest-blue)
![Render](https://img.shields.io/badge/render-deployed-brightgreen)

**Interactive Ruby demo site with user messages, language switching, and user list**

> A simple demo web app built with Ruby and Sinatra.  
> Features server-side time display, message posting, language switching, and a list of users.

---

## Endpoints

| Path           | Method | Description                                         |
|----------------|--------|---------------------------------------------------|
| `/`            | `GET`  | Main page with server time, message form, and language switch |
| `/users`       | `GET`  | Displays a list of predefined users              |
| `/api/users`   | `GET`  | Returns users as JSON                             |
| `/message`     | `GET`  | Displays the last posted message                 |
| `/message`     | `POST` | Accepts a message from the form and redirects to GET |
| `/lang/:locale`| `GET`  | Switches language (`en` or `ru`) and stores in session |

---

## Features

- **Server-side time** displayed on the main page  
- **Message form** with POST/redirect/GET flow  
- **Language switching** with session persistence  
- **User list** displayed on a separate page  
- Simple and responsive UI using **Tailwind CSS**  

---

## Technology Stack

- **Ruby 3.2.9** – dynamic programming language  
- **Sinatra 2.2** – lightweight web framework  
- **Sinatra-contrib** – helpers for JSON, reloader, and more  
- **I18n 1.14** – internationalization framework  
- **Tailwind CSS** – utility-first responsive UI framework  
- **Render.com** – zero-config deployment for Ruby apps  

---

## Deploy in 10 seconds

[![Deploy to Render](https://render.com/images/deploy-to-render-button.svg)](https://render.com/deploy)
