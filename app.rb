
require 'debug'
require "awesome_print"

class App < Sinatra::Base
    register Sinatra::Reloader

    def db
        return @db if @db

        @db = SQLite3::Database.new(DB_PATH)
        @db.results_as_hash = true

        @db
    end
    get '/todos' do
    end  
    @todos = db.execute ('SELECT * FROM products')
    ap @todos
    erb(:"todos/index")
end
get '/todos/:id' do | id |
    @todos = db.execute



end

