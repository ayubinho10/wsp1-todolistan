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

    helpers do 

        def get_catgeories
            db.execute('SELECT * FROM categories ORDER BY name')
        end
        


    get '/' do        
        erb(:'todos/index')
    end

end
