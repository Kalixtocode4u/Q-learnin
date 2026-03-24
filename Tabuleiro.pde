public class Tabuleiro{
  int largura;
  int altura;
  int casa_tamanho;
  ECasa[][] casas;
  
  public Tabuleiro(){
    int largura = width;
    int altura = height;
    
    int casa_largura = largura / LINHAS;
    int casa_altura = altura / COLUNAS;
    int casa_tamanho = min(casa_largura, casa_altura);
    
    int total_largura = casa_tamanho * LINHAS;
    int total_altura = casa_tamanho * COLUNAS;
    
    ECasa[][] casas = new ECasa[LINHAS][COLUNAS];
    
    for(int i = 0; i < LINHAS; i++){
      for(int j = 0; j < COLUNAS; j++){
        casas[i][j] = ECasa.VAZIO;
      }
    }
    
    casas[floor(random(LINHAS))][floor(random(COLUNAS))] = ECasa.FOGO;
    casas[floor(random(LINHAS))][floor(random(COLUNAS))] = ECasa.FOGO;
    casas[floor(random(LINHAS))][floor(random(COLUNAS))] = ECasa.FOGO;
    casas[floor(random(LINHAS))][floor(random(COLUNAS))] = ECasa.FOGO;
    casas[LINHAS-1][COLUNAS-1] = ECasa.PREMIO;
    
    this.largura = total_largura;
    this.altura = total_altura;
    this.casa_tamanho = casa_tamanho;
    this.casas = casas;
  }
  
  public void show(){
    noStroke();
    for(int i = 0; i < LINHAS; i++){
      for(int j = 0; j < COLUNAS; j++){
        if(ehAndavel(i,j)){
          color cor = colorirCasa(Get(i,j));
          fill(cor);
          square(this.casa_tamanho * i, this.casa_tamanho * j, this.casa_tamanho);
        }
      }
    }
  }
  
  public void showMuroPremio(){
    noStroke();
    for(int i = 0; i < LINHAS; i++){
      for(int j = 0; j < COLUNAS; j++){
        ECasa casa = casas[i][j];
        if(!ehAndavel(i,j)){
          color cor = colorirCasa(Get(i,j));
          fill(cor);
          square(this.casa_tamanho * i, this.casa_tamanho * j, this.casa_tamanho);
        }
      }
    }
  }
  
  public ECasa Get(int x, int y){
    return this.casas[x][y];
  }
  
  public boolean ehAndavel(int i, int j){
    return this.casas[i][j] != ECasa.FOGO;
  }
  
  // METODO PRIVADOS
  private color colorirCasa(ECasa casa){
    color c = color(0);
    switch(casa){
      case VAZIO:
        c = color(220);
        break;
      case FOGO:
        c = color(110);
        break;
      case PREMIO:
        c = color(0,220,0);
        break;
      default:
        c = color(255);
        break;
    }
    return c;
  }
}
