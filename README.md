# Homebrew tap for protonURL

Share passwords, API keys and files through **one-time, end-to-end encrypted links** from your terminal, with the [`protonurl`](https://www.npmjs.com/package/protonurl) command-line tool.

```sh
brew install protonurl/protonurl/protonurl
export PROTONURL_API_KEY=your-key   # free key: https://protonurl.com/en/free-trial.html

protonurl create -f ./id_ed25519 -d 1h
protonurl status 'https://protonurl.com/en/abc…'
protonurl --help
```

Content is encrypted on your machine (AES-256-GCM): protonURL only receives encrypted data, and the key stays after the `#` of the link.

- [All integrations](https://protonurl.com/en/integrations.html)
- [API documentation](https://protonurl.com/api-docs.html)
- [How protonURL encrypts your secrets](https://protonurl.com/en/cryptography.html)

MIT License.
