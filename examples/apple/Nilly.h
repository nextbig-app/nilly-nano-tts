#ifndef NILLY_H
#define NILLY_H
#ifdef __cplusplus
extern "C" {
#endif
// Pass three non-null, null-terminated UTF-8 strings. The WAV path must be new.
// Returns 0 on success, 1 for invalid arguments, 2 for a model error,
// 3 for a synthesis error, 4 for a file creation error, or 5 for a write error.
int nilly_synthesize(const char *model_path, const char *text, const char *wav_path);
#ifdef __cplusplus
}
#endif
#endif
