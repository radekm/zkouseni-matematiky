// Stav celé aplikace. Zatím prázdný, bude se rozšiřovat.
struct App {}

impl eframe::App for App {
    fn ui(&mut self, ui: &mut eframe::egui::Ui, _frame: &mut eframe::Frame) {
        eframe::egui::CentralPanel::default().show(ui, |ui| {
            ui.heading("Zkoušení matematiky");
        });
    }
}

fn main() {
    tracing_subscriber::fmt().json().init();
    tracing::info!("Starting application");

    let native_options = eframe::NativeOptions {
        viewport: eframe::egui::ViewportBuilder::default()
            .with_title("Zkoušení matematiky")
            .with_inner_size([800.0, 600.0]),
        ..Default::default()
    };
    eframe::run_native(
        "zkouseni-matematiky",
        native_options,
        Box::new(|_cc| Ok(Box::new(App {}))),
    ).expect("Failed to run application");

    tracing::info!("Application finished");
}
