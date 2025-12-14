# Define server logic required to draw a histogram
server <- function(input, output) {

  output$mustermaschenprobe <- renderTable({
    data.frame(
      Parameter = c("Maschen", "Reihen"),
      Wert = c(
        input$mustermaschenprobe_maschen,
        input$mustermaschenprobe_reihen),
      cm = c(
        input$mustermaschenprobe_maschen_cm,
        input$mustermaschenprobe_reihen_cm
      ),
    pro_cm = c(
        (input$mustermaschenprobe_maschen/ input$mustermaschenprobe_maschen_cm),
        (input$mustermaschenprobe_reihen/ input$mustermaschenprobe_reihen_cm)),

    cm_pro_Einheit = c(
      (input$mustermaschenprobe_maschen_cm/ input$mustermaschenprobe_maschen),
      (input$mustermaschenprobe_reihen_cm/ input$mustermaschenprobe_reihen))

    )
  })

  output$meinemaschenprobe <- renderTable({
    data.frame(
      Parameter = c("Maschen", "Reihen"),
      Wert = c(
        input$meinemaschenprobe_maschen,
        input$meinemaschenprobe_reihen),
      cm = c(
        input$meinemaschenprobe_maschen_cm,
        input$meinemaschenprobe_reihen_cm
      ),
      pro_cm = c(
        (input$meinemaschenprobe_maschen/ input$meinemaschenprobe_maschen_cm),
        (input$meinemaschenprobe_reihen/ input$meinemaschenprobe_reihen_cm)),

      cm_pro_Einheit = c(
        (input$meinemaschenprobe_maschen_cm/ input$meinemaschenprobe_maschen),
        (input$meinemaschenprobe_reihen_cm/ input$meinemaschenprobe_reihen))

    )})

    output$muster <- renderTable({
      data.frame(
        was = c("Maschen", "Reihen", "cm (Breite)", "cm (Höhe)"),
        angabe_im_muster = c(input$muster_maschen, input$muster_reihen, input$muster_maschen_cm, input$muster_reihen_cm),
        maschen_o_reihen_bei_mir = c(
         input$muster_maschen * (input$mustermaschenprobe_maschen_cm/ input$mustermaschenprobe_maschen) * (input$meinemaschenprobe_maschen/ input$meinemaschenprobe_maschen_cm),
          input$muster_reihen * (input$mustermaschenprobe_reihen_cm/ input$mustermaschenprobe_reihen) * (input$meinemaschenprobe_reihen/ input$meinemaschenprobe_reihen_cm),
          input$muster_maschen_cm * (input$meinemaschenprobe_maschen/ input$meinemaschenprobe_maschen_cm),
          input$muster_reihen_cm * (input$meinemaschenprobe_reihen/ input$meinemaschenprobe_reihen_cm)

          )
      )})

  }


