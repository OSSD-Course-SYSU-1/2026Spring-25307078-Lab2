@Entry
@Component
struct Calculator {
  @State display: string = "0";
  @State preNum: string = "";
  @State operator: string = "";

  build() {
    Column() {
      Text(this.display)
        .fontSize(45)
        .width("100%")
        .textAlign(TextAlign.End)
        .padding(15)

      Grid() {
        GridItem(){Button("C",()=>this.clear())}
        GridItem(){Button("←",()=>this.backspace())}
        GridItem(){Button("%",()=>this.setOp("%"))}
        GridItem(){Button("÷",()=>this.setOp("÷"))}

        GridItem(){Button("7",()=>this.addNum("7"))}
        GridItem(){Button("8",()=>this.addNum("8"))}
        GridItem(){Button("9",()=>this.addNum("9"))}
        GridItem(){Button("×",()=>this.setOp("×"))}

        GridItem(){Button("4",()=>this.addNum("4"))}
        GridItem(){Button("5",()=>this.addNum("5"))}
        GridItem(){Button("6",()=>this.addNum("6"))}
        GridItem(){Button("-",()=>this.setOp("-"))}

        GridItem(){Button("1",()=>this.addNum("1"))}
        GridItem(){Button("2",()=>this.addNum("2"))}
        GridItem(){Button("3",()=>this.addNum("3"))}
        GridItem(){Button("+",()=>this.setOp("+"))}

        GridItem(){Button("0",()=>this.addNum("0"))}
        GridItem(){Button(".",()=>this.addNum("."))}
        GridItem(){Button("=",()=>this.calc())}
      }.columns(4).width("100%")
    }.width("100%").height("100%").padding(10)
  }

  addNum(n:string){
    if(this.display==="0"&&n!==".")this.display=""
    this.display+=n
  }
  setOp(op:string){
    this.preNum=this.display
    this.operator=op
    this.display="0"
  }
  calc(){
    let p=parseFloat(this.preNum)
    let c=parseFloat(this.display)
    let res=0
    switch(this.operator){
      case "+":res=p+c;break
      case "-":res=p-c;break
      case "×":res=p*c;break
      case "÷":res=p/c;break
      case "%":res=p%c;break
    }
    this.display=res.toString()
    this.operator=""
  }
  clear(){
    this.display="0";this.preNum="";this.operator=""
  }
  backspace(){
    this.display=this.display.length>1?this.display.slice(0,-1):"0"
  }
}
