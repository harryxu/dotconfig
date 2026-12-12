local uname = os.getenv("OS") ~= "Windows_NT" and rex.exec({ "/usr/bin/uname", "-s" })
if uname and uname.stdout:match("^Darwin%s*$") then
    rex.bind("ctrl+cmd+h", "pane.focus.left")
    rex.bind("ctrl+cmd+j", "pane.focus.down")
    rex.bind("ctrl+cmd+k", "pane.focus.up")
    rex.bind("ctrl+cmd+l", "pane.focus.right")
end
