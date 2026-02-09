🗞️ The Gossip Project — Sinatra

A small web application built with Ruby and Sinatra that allows users to:

create gossips,

store them in a CSV file,

display all gossips,

view a single gossip using a dynamic route.

🚀 Features

Home page displaying all gossips

Form to create a new gossip

Gossips saved in db/gossip.csv

Dynamic route to display one gossip: /gossip/:id

🛠️ Technologies

Ruby

Sinatra

ERB (templates)

CSV

Bundler

📁 Project Structure
the_gossip_project_sinatra/
│
├── Gemfile
├── config.ru
├── README.md
│
├── db/
│   └── gossip.csv
│
├── lib/
│   ├── controller.rb
│   └── gossip.rb
│
└── lib/views/
    ├── index.erb
    ├── new_gossip.erb
    └── show.erb

⚙️ Installation

Clone the project:

git clone <repository_url>
cd the_gossip_project_sinatra


Install dependencies:

bundle install


Start the server:

rackup


or with auto-reload:

rerun rackup

🌐 Usage

Open your browser and go to:

Home page:

http://localhost:9292/


Create a new gossip:

http://localhost:9292/gossip/new


View a gossip:

http://localhost:9292/gossip/0
http://localhost:9292/gossip/1
http://localhost:9292/gossip/2

🧠 Main Routes
get '/' do
  erb :index
end

get '/gossip/new' do
  erb :new_gossip
end

post '/gossip/new' do
  Gossip.new(params[:gossip_author], params[:gossip_content]).save
end

get '/gossip/:id' do
  gossip = Gossip.find(params[:id].to_i)
  erb :show, locals: { gossip: gossip }
end

🗃️ Data Storage

All gossips are stored in a CSV file:

db/gossip.csv


Each row contains:

author,content

👤 Author

Project made by: Dim
As part of a Ruby / Sinatra learning project.

📌 Possible Improvements

Add CSS styling

Edit gossips

Delete gossips

Use a real database (SQLite)

Error handling for missing gossips