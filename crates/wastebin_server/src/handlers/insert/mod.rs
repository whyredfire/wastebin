pub mod api;
pub mod form;

use crate::Highlighter;

/// Guess the extension of `text` off the async runtime. Detection is advisory: a failure means
/// no extension, never a failed insert.
async fn detect_extension(highlighter: Highlighter, text: String) -> Option<String> {
    tokio::task::spawn_blocking(move || highlighter.detect_extension(&text))
        .await
        .ok()
        .flatten()
}
