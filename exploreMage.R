library(shiny)
library(DT)

load("sallf.rda")
ui = fluidPage(
 sidebarLayout(
  sidebarPanel(
   helpText("MAGE export tables"),
   selectInput("type", "type", choices=sort(names(sallf)))
   ),
  mainPanel(
   tabsetPanel(
    tabPanel("split", 
	     helpText("Click on a row to initiate drs_hub formation and file retrieval"),
	     DT::dataTableOutput("basic")),
    tabPanel("allfi",
	     helpText("This is a searchable dump of all available files.  Please use the 'split' tab to drill down and import content"),
	     DT::dataTableOutput("allfi")),
    tabPanel("about", 
	     helpText("MAGE export from AnVIL Data explorer"),
	     verbatimTextOutput("selected_row_data")
	     )
   )
  )
 )
)
server = function(input, output) {
 kpitems= c("pfb:file_name", "pfb:drs_uri", "pfb:file_size")
 output$basic = DT::renderDataTable({
	 DT::datatable(sallf[[input$type]][,kpitems], selection="single")
  })
 output$allfi = DT::renderDataTable({
	 do.call(rbind, sallf)
 })

 observeEvent(input$basic_rows_selected, {
    # Get the index of the selected row
    selected_index <- input$basic_rows_selected

    if (length(selected_index) > 0) {
      # Get the actual data from the selected row using the index
      selected_row <- sallf[[input$type]][selected_index,,drop=FALSE]

      # Output the selected row data for demonstration
      output$selected_row_data <- renderPrint({
        print(selected_row)
      })
    }
  })
 }
runApp(list(ui=ui, server=server))


   
