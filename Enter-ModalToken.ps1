Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
$ErrorActionPreference = 'Stop'
$form = New-Object Windows.Forms.Form
$form.Text = 'Claude and Modal | Secure credential entry'
$form.Size = [Drawing.Size]::new(585,232)
$form.StartPosition = 'CenterScreen'
$form.FormBorderStyle = 'FixedDialog'
$form.TopMost = $true
$form.MaximizeBox = $false
$form.MinimizeBox = $false
$label = New-Object Windows.Forms.Label
$label.SetBounds(18,15,540,54)
$label.Text = "Enter a fresh Modal Proxy Token for the GLM 5.4 deployment (token ID, a period, then the token secret). Windows will encrypt it for your account."
$form.Controls.Add($label)
$inputBox = New-Object Windows.Forms.TextBox
$inputBox.SetBounds(18,70,532,26)
$inputBox.UseSystemPasswordChar = $true
$form.Controls.Add($inputBox)
$save = New-Object Windows.Forms.Button
$save.Text = 'Save securely'
$save.SetBounds(331,120,115,33)
$form.AcceptButton = $save
$form.Controls.Add($save)
$cancel = New-Object Windows.Forms.Button
$cancel.Text = 'Cancel'
$cancel.SetBounds(458,120,92,33)
$cancel.DialogResult = [Windows.Forms.DialogResult]::Cancel
$form.CancelButton = $cancel
$form.Controls.Add($cancel)
$save.Add_Click({
 try {
  if ($inputBox.Text.Trim() -cnotmatch '^wk-[A-Za-z0-9_-]+\.ws-[A-Za-z0-9_-]+$') {
   [void][Windows.Forms.MessageBox]::Show($form,'Enter the token ID and secret together, separated by a period.','Check token format')
   return
  }
  $credential = ConvertTo-SecureString -String $inputBox.Text.Trim() -AsPlainText -Force
  try {
   $encrypted = ConvertFrom-SecureString -SecureString $credential
   [IO.File]::WriteAllText((Join-Path $PSScriptRoot 'modal-token.dpapi'),$encrypted)
  } finally { $credential.Dispose(); $inputBox.Clear() }
  $form.DialogResult = [Windows.Forms.DialogResult]::OK
 } catch { [void][Windows.Forms.MessageBox]::Show($form,'Windows could not save the encrypted token.','Credential storage error') }
})
$form.Add_Shown({ $form.Activate(); $inputBox.Focus() })
try { [void]$form.ShowDialog() } finally { $inputBox.Clear(); $form.Dispose() }