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

    # zunahme Maschen
   a <-  reactive({round(input$zunahme_maschen * (input$mustermaschenprobe_maschen_cm/ input$mustermaschenprobe_maschen) * (input$meinemaschenprobe_maschen/ input$meinemaschenprobe_maschen_cm), 2)})
   # zunahme Reihen
   b <- reactive({round(input$zunahme_reihen * (input$mustermaschenprobe_reihen_cm/ input$mustermaschenprobe_reihen) * (input$meinemaschenprobe_reihen/ input$meinemaschenprobe_reihen_cm), 2)})

   # Zunahme Tabelle
     output$zuundabnahmen <- renderTable({
      data.frame(
        was = c("Maschen", "Reihen", "cm (Breite)", "cm (Höhe)"),
        angabe_zunahme = c(input$zunahme_maschen, input$zunahme_reihen, input$zunahme_maschen_cm, input$zunahme_reihen_cm),
        zunahme_bei_mir = c(
          a(), b(),
          input$zunahme_maschen_cm * (input$meinemaschenprobe_maschen/ input$meinemaschenprobe_maschen_cm),
          input$zunahme_reihen_cm * (input$meinemaschenprobe_reihen/ input$meinemaschenprobe_reihen_cm)
        )
      )})


    # Zunahmenrechner jede 2. Reihe
     fuerxreihen <- reactive({floor(b() / 2)})
     maschenproreihe <- reactive({a() / fuerxreihen()})
    output$zunahme <- renderUI({
      tagList(
      paste0(a(), " Maschen über ", b(), " Reihen."),
      br(),
      paste0("Entspricht 1 Masche Zu-/Abnahme pro ",round(a()/b(), 1), " Reihe."),
      br(),
      paste0("Oder ", round(b()/a(), 1), " Maschen pro Reihe."),
      br(),
      paste0("Bzw. ", fuerxreihen(), " Mal ",  ceiling(maschenproreihe()), " Maschen in jeder Hinreihe.")
      )})

  }


