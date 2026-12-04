# Create a Public Key from a PEM Private Key

Use this on a Linux or VS Code Bash terminal to derive an SSH public key from a PEM private key.

> **Security:** Never commit, upload, copy into chat, or share the `.pem` private key. This example uses a fictional file name only.

## Commands

```bash
chmod 600 /home/christian/Downloads/YETY-VM-2026_key.pem

ssh-keygen -y -f /home/christian/Downloads/YETY-VM-2026_key.pem

ssh-keygen -y -f /home/christian/Downloads/YETY-VM-2026_key.pem > /home/christian/Downloads/YETY-VM-2026_key.pub
```

- `chmod 600` restricts private-key access to its owner.
- The second command displays the derived public key in the terminal.
- The third command writes the derived public key to `YETY-VM-2026_key.pub`.

Only distribute the `.pub` file. Keep the `.pem` file private and delete it from the Downloads folder when it is no longer needed.
