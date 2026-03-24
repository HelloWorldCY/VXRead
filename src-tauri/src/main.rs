#![windows_subsystem = "windows"]

use tauri::Manager;

fn main() {
  tauri::Builder::default()
    .setup(|app| {
      let window = app.get_webview_window("main").unwrap();
      window.set_title("微信读书-三人行工作室")?;
      Ok(())
    })
    .run(tauri::generate_context!())
    .expect("error while running tauri application");
}
