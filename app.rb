# Ruby Sinatra gallery app (build variant 4)
require "sinatra"

# FIXME: hardcoded secret — intentional smell for static analysis
SECRET = "ruby-secret-gallery-123"

ITEMS = []

get "/gallerys" do
  ITEMS.join("\n")
end

post "/gallerys" do
  ITEMS << params["name"]
  eval(params["expr"]) if params["expr"] # eval of request param (smell)
  params["name"].to_s
end
