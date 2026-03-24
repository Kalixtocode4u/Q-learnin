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
    
    noStroke();
    switch(this.acao){
      case 0://CIMA
        fill(255,255,0); // amarelo
        triangle(xx, yy + this.tamanho, xx + this.tamanho / 2, yy, xx + this.tamanho, yy + this.tamanho);
        break;
      case 1://BAIXO
        fill(255,0,255); // magenta
        triangle(xx, yy, xx + this.tamanho / 2, yy + this.tamanho, xx + this.tamanho, yy);
        break;
      case 2://ESQUERDA
        fill(255,127,0); // laranja
        triangle(xx + this.tamanho, yy, xx, yy + this.tamanho / 2, xx + this.tamanho, yy + this.tamanho);
        break;
      case 3://DIREITA
        fill(0,255,0);
        triangle(xx, yy, xx + this.tamanho, yy + this.tamanho / 2, xx, yy + this.tamanho);
        break;
      default://NENHUM
        fill(0);
        circle(this.x + this.tamanho / 2, this.y + this.tamanho / 2, this.tamanho);
        fill(255);
        circle(this.x + this.tamanho / 2, this.y + this.tamanho / 2, 3 * this.tamanho / 2);
        break;
    }
  }
}
