public class Seta{
  int acao;
  int x;
  int y;
  int tamanho;
  
  public Seta(int acao, int x, int y, int tamanho){
    this.acao = acao;
    this.x = x;
    this.y = y;
    this.tamanho = tamanho;
  }
  
  public void show(){
    int xx = this.x * this.tamanho;
    int yy = this.y * this.tamanho;
    
    float margem = this.tamanho / 4;
    
    //float lado = this.tamanho - margem;
    //float triangulo_altura = (lado * sqrt(3)) / 2;
    //float algo = lado - triangulo_altura;
    
    noStroke();
    switch(this.acao){
      case 0://CIMA
        fill(255,255,0);
        triangle(xx + margem,
                 yy + this. tamanho - margem,
                 xx + this.tamanho / 2,
                 yy + margem,
                 xx + this.tamanho - margem,
                 yy + this.tamanho - margem
                );
        break;
      case 1://BAIXO
        fill(255,0,255); // magenta
        triangle(xx + margem,
                  yy + margem,
                  xx + this.tamanho / 2,
                  yy + this.tamanho - margem,
                  xx + this.tamanho - margem,
                  yy + margem
        );
        break;
      case 2://ESQUERDA
        fill(255,127,0); // laranja
        triangle(xx + this.tamanho - margem,
                  yy + margem,
                  xx + margem,
                  yy + this.tamanho / 2,
                  xx + this.tamanho - margem,
                  yy + this.tamanho - margem
         );
        break;
      case 3://DIREITA
        fill(0,255,0);
        triangle(xx + margem,
                  yy + margem,
                  xx + this.tamanho - margem,
                  yy + this.tamanho / 2,
                  xx + margem,
                  yy + this.tamanho - margem
        );
        break;
      default://NENHUM
        fill(200);
        circle(xx + this.tamanho / 2, yy + this.tamanho / 2, 2 * this.tamanho / 3);
        break;
    }
  }
}
