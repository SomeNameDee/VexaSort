#Requires AutoHotkey v2.0

SplitPath A_ScriptName,,,,&noext

SplitPath Trim(FileRead(noext ".cfg")," `t`r`n"), &path2, &path1

srcA := [path1 "\", path2]

vexGui := Gui(, "VexaSort")

openSrc(*) => Run("explore " srcA[1] srcA[2])

vexGui.AddButton(, "Open").OnEvent("Click", openSrc)

levels := 0

loop files srcA[1] "*", "DR" {
    StrReplace A_LoopFilePath, "\",,, &cnt
    levels := Max(cnt, levels)
}
StrReplace srcA[1], "\",,, &cnt

levels -= (--cnt)

drops := []

loop levels {
    drops.Push(this := vexGui.AddDDL("Sort"))
    this.OnEvent("Change", UpdateDDL.Bind(A_Index))
}

vexGui.Show()

UpdateDDL(0)

test := vexGui.Submit(0)

OutputDebug PathDDL()

UpdateDDL(val,*){
    ++val

    for ddl in drops {
        ddl.Visible := (A_Index <= val)
        
        if A_Index = val {
            ddl.Delete()
            loop files PathDDL() "*", "D" {
                if (A_Index > 1) || (A_LoopFileName != srcA[2])
                    ddl.Add([A_LoopFileName])
            }
            else
                ddl.Visible := false
        }
    }
}

PathDDL(arr := drops){
    out := srcA[1]

    for ddl in arr {
        if !ddl.Text
            break
        out .= ddl.Text "\"
    }
    return out
}
