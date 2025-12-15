ui <- fluidPage(

  # Application title
  titlePanel("Strickzeug"),

  # Sidebar with a slider input for number of bins
  sidebarLayout(
    sidebarPanel(

      wellPanel(title = "Mustermaschenprobe",
                strong("Mustermaschenprobe"),
      # Mustermaschenprobe
      numericInput(inputId = "mustermaschenprobe_maschen",
                  "Maschen in Mustermaschenprobe",
                  value = 0,
                  min = 0),

      numericInput(inputId = "mustermaschenprobe_reihen",
                   "Reihen in Mustermaschenprobe",
                   value = 0,
                   min = 0),

      numericInput(inputId = "mustermaschenprobe_maschen_cm",
                   "cm in Mustermaschenprobe (Breite)",
                   value = 10,
                   min = 0),

      numericInput(inputId = "mustermaschenprobe_reihen_cm",
                   "cm in Mustermaschenprobe (Höhe)",
                   value = 10,
                   min = 0)
      ),

      # Meine Maschenprobe
      wellPanel(title = "Meine Maschenprobe",
                strong("Meine Maschenprobe"),
      numericInput(inputId = "meinemaschenprobe_maschen",
                   "Maschen in meiner Maschenprobe",
                   value = 0,
                   min = 0),

      numericInput(inputId = "meinemaschenprobe_reihen",
                   "Reihen in meiner Maschenprobe",
                   value = 0,
                   min = 0),

      numericInput(inputId = "meinemaschenprobe_maschen_cm",
                   "cm in meiner Maschenprobe (Breite)",
                   value = 0,
                   min = 0),

      numericInput(inputId = "meinemaschenprobe_reihen_cm",
                   "cm in meiner Maschenprobe (Höhe)",
                   value = 0,
                   min = 0),


    ),

    wellPanel(title = "Angaben im Muster",
              strong("Angaben im Muster"),

              numericInput(inputId = "muster_maschen",
                           "Maschen im Muster",
                           value = 0,
                           min = 0),

              numericInput(inputId = "muster_reihen",
                           "Reihen im Muster",
                           value = 0,
                           min = 0),

              numericInput(inputId = "muster_maschen_cm",
                           "cm in Muster (Breite)",
                           value = 0,
                           min = 0),

              numericInput(inputId = "muster_reihen_cm",
                           "cm in Muster (Höhe)",
                           value = 0,
                           min = 0)),

    wellPanel(
      strong("Anzahl der Maschen für Zu-/Abnahme"),

              numericInput(inputId = "zunahme_maschen",
                           "Maschen",
                           value = 0,
                           min = 0),

              numericInput(inputId = "zunahme_reihen",
                           "über ... Reihen",
                           value = 0,
                           min = 0),
              numericInput(inputId = "zunahme_maschen_cm",
                           "Zunahme cm in Muster (Breite)",
                           value = 0,
                           min = 0),

              numericInput(inputId = "zunahme_reihen_cm",
                           "Zunahme cm in Muster (Höhe)",
                           value = 0,
                           min = 0))


    ),

    # Show a plot of the generated distribution
    mainPanel(
      h3("Mustermaschenprobe"),
      tableOutput("mustermaschenprobe"),
      h3("Meine Maschenprobe"),
      tableOutput("meinemaschenprobe"),
      h3("Im Muster"),
      tableOutput("muster"),
      h3("Zu- und Abnahmen"),
      tableOutput("zuundabnahmen"),
      uiOutput("zunahme")


      )
  ))

