;#region Auto-Execute ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

#Requires AutoHotkey v2.0

dim := [256,128]

imgM := Map(), imgM.Default := false
for str in ["ani","bmp","cur","emf","exif","gif","ico","jpg","png","tif","wmf"]
    imgM[str] := true

SplitPath A_ScriptName,,,,&noext
SplitPath Trim(FileRead(noext ".cfg")," `t`r`n"), &path2, &path1

srcA    := [path1 "\", path2]
listOut := []

; vex := vexNew("VexaSort")

; vex := VexGui("VexaSort")

test := Gui()

vex := VexGui("VexaSort")

;@Debug-Breakpoint
ExitApp

; vex.AddButton()

;#endregion

class VexGui extends Gui {
    __Init(){
        super.__Init()

        ; CLASS
        img := Map(), img.Default := false

        for str in ["ani","bmp","cur","emf","exif","gif","ico","jpg","png","tif","wmf"]
            img[str] := true

        VexGui._ImageTypes := img
        
        ; INSTANCE
        this.Dimensions := [256,128]

        SplitPath A_ScriptName,,,,&noext
        SplitPath Trim(FileRead(noext ".cfg")," `t`r`n"), &src2, &src1

        this.Source := [src1 "\", src2]


    }

    __New(title?, options?){
        super.__New(options?, title?)

        dim := this.Dimensions
        src := this.Source

        this.OnEvent("DropFiles", this._LoadFile)

        this.AddButton("w" dim[1], 'Open: "...\' src[2] '"').OnEvent("Click", this._OpenSource)

        this.AddListBox("Section ReadOnly HScroll" 2*dim[1] " r4 w" dim[1])

        this.Show()
    }

    _LoadFile(*){

    }

    _OpenSource(*){

    }
}

;#region VexGui ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

vexNew(name) {
    thisGui := Gui(,name), thisGui.OnEvent("DropFiles", loadFile)
    
    thisGui.AddButton("w" dim[1], 'Open: "...\' srcA[2] '"').OnEvent("Click", openSrc)
    
    cBox := thisGui.AddListBox("Section ReadOnly HScroll" 2*dim[1] " r4 w" dim[1])
    
    loop files srcA[1] "*", "R" {
        if imgM[A_LoopFileExt] {
            cPic := thisGui.AddPicture("Hidden w-1 h" dim[2], A_LoopFilePath)
            break
    }}
    levels := 0

    fileD := []

    loop files srcA[1] "*", "D" {
        if (A_LoopFileName != srcA[2])
            fileD.Push(A_LoopFilePath)
    }

    loop files srcA[1] "*", "DR" {
        StrReplace A_LoopFilePath, "\",,, &cnt
        levels := Max(cnt, levels)
    }
    StrReplace srcA[1], "\",,, &cnt

    levels -= (--cnt)

    drops := []

    loop levels {
        drops.Push(this := thisGui.AddDDL("Sort w" dim[1]))
        this.OnEvent("Change", UpdateDDL.Bind(A_Index))
    }

    cConf := thisGui.AddButton("Disabled w" dim[1]) ; .OnEvent("Click", )

    UpdateDDL(0)
    UpdateBtn()

    thisGui.Show("w" 2*thisGui.MarginX + dim[1])

    thisObj := {Gui    : thisGui,
                ListBox: cBox   , 
            }
}

;#endregion

; test := vexGui.Submit(0)
; OutputDebug PathDDL()

;#region Functions ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

; Open the "source" directory.
openSrc(*) => Run("explore " srcA[1] srcA[2])

; Load files on drag-&-drop.
LoadFile(guiL, c, fileA, *){
    ; cBox.Delete()
    ; cPic.Visible := false

    ; global listOut := []
    ;        fileD   := []

    ; for fil in fileA ; load top-level files first
    ;     InStr(FileGetAttrib(fil), "D")? fileD.Push(fil) : listOut.Push(fil)

    ; for fil in fileD { ; then recursively load from directories
    ;     loop files fil "\*", "R"
    ;         listOut.Push(A_LoopFilePath)
    ; }
    ; for fil in listOut { ; set first image as thumbnail
    ;     SplitPath fil,,,&ext
    ;     if imgM[ext] {
    ;         cPic.Value   := fil
    ;         cPic.Visible := true
    ;         break
    ; }}
    ; fileA := []

    ; for fil in listOut { ; remove "source" prefix before listing
    ;     fileA.Push(StrReplace(fil, srcA[1],,,,1))
    ; }
    ; cBox.Add(fileA)
    ; UpdateBtn()
}

UpdateBtn(len := listOut.Length) {
    ; cConf.Enabled := (bool := (len!=0))

    ; cConf.Text := bool? "Hard Link: " len " file(s)" : "Drop files on window to continue..."
}

UpdateDDL(val,*){
    ; ++val

    ; for ddl in drops {
    ;     ddl.Visible := (A_Index <= val)
        
    ;     if A_Index = val {
    ;         ddl.Delete()
    ;         loop files PathDDL() "*", "D" {
    ;             if (A_Index > 1) || (A_LoopFileName != srcA[2])
    ;                 ddl.Add([A_LoopFileName])
    ;         }
    ;         else
    ;             ddl.Visible := false
    ;     }
    ; }
}

; PathDDL(arr := drops){
;     out := srcA[1]

;     for ddl in arr {
;         if !ddl.Text
;             break
;         out .= ddl.Text "\"
;     }
;     return out
; }

;#endregion
