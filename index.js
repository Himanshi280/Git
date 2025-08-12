// const tracer = require('dd-trace').init()
const tracer = require("dd-trace").init({
    logInjection: true, // Automatically injects trace IDs into logs
  });
const express = require("express")
var app = express()
app.get("/",function(request,response){
response.send("Hello H!")
})
app.get("/app",function(request,response){
    response.send("Hello h!")
    })
app.listen(10000, function () {
console.log("Started application on port %d", 10000)
});