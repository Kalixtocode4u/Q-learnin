public class Agente{
  int tamanho;
  int x;
  int y;
  int passos;
  float recompensa_total;
  EAgenteStatus status;
  
  public Agente(int x, int y, int tamanho){
    this.x = x;
    this.y = y;
    this.tamanho = tamanho;
    this.passos = 0;
    this.recompensa_total = 0.0;
    this.status = EAgenteStatus.CONTINUA;
  }
  
  public void show(){
    fill(0,255,255);
    strokeWeight(2);
    stroke(0);
    square(this.x * this.tamanho, this.y * this.tamanho, this.tamanho);
  }
}
