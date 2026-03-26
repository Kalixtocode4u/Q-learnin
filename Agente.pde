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
    
    int xx = this.x * this.tamanho;
    int yy = this.y * this.tamanho;
    
    // CORPO
    fill(0,255,255);
    strokeWeight(2);
    stroke(0);
    square(xx, yy, this.tamanho);
    
    // OLHOS
    int olho_tamanho = this.tamanho / 3;
    int olho_offset = olho_tamanho / 3;
    stroke(0,120,120);
    strokeWeight(7);
    
    line(xx + olho_offset, yy + olho_offset, xx + olho_offset + olho_tamanho, yy + olho_offset + olho_tamanho);
    line(xx + olho_offset * 2 + olho_tamanho, yy + olho_offset + olho_tamanho, xx + olho_offset * 2 + olho_tamanho * 2, yy + olho_offset);
  }
}
