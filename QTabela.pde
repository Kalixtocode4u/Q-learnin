public class QTabela{
  int[][][] tabela;
  float alfa;
  float gama;
  float epsilon;
  float min_epsilon;
  float taxa_epsilon;
  float srt_epsilon; 
  
  public QTabela(){
    int[][][] tabela = new int[LINHAS][COLUNAS][4];
    
    for(int a = 0; a < LINHAS; a++){
      for(int b = 0; b < COLUNAS; b++){
        for(int c = 0; c < EAcao.TAMANHO; c++){
          tabela[a][b][c] = 0;
        }
      }
    }
    
    this.tabela = tabela;
    this.alfa = ALFA;
    this.gama = GAMA;
    this.epsilon = SRT_EPSILON;
    this.min_epsilon = MIN_EPSILON;
    this.taxa_epsilon = TAXA_EPSILON;
    this.srt_epsilon = SRT_EPSILON;
  }
  
  // METODOS
  public int Get(int i, int j, int acao){
    return this.tabela[i][j][acao];
  }
  
  public void Put(int i, int j, int acao, int valor){
    this.tabela[i][j][acao] = valor;
  }
  
  public int melhorValor(int i, int j){
    int valor = -9999;
    for(int acao : EAcao.TODOS){
      if(valor < this.tabela[i][j][acao]){
        valor = this.tabela[i][j][acao];
      }
    }
    return valor;
  }
  
  public int melhorAcao(int i, int j){
    int valor = -999;
    int melhorAcao = EAcao.NENHUM;
    for(int acao : EAcao.TODOS){
      if(valor < this.tabela[i][j][acao] && this.tabela[i][j][acao] != 0){
        valor = this.tabela[i][j][acao];
        melhorAcao = acao;
      }
    }
    return melhorAcao;
  }
  
  public void descontarEpsilon(){
    this.epsilon = max(this.epsilon - this.taxa_epsilon, this.min_epsilon);
  }
  
  public void update(float alfa, float gama, float srt_epsilon, float min_epsilon, float taxa_epsilon){
    this.alfa = alfa;
    this.gama = gama;
    this.srt_epsilon = srt_epsilon;
    this.min_epsilon = min_epsilon;
    this.taxa_epsilon = taxa_epsilon;
    this.epsilon = max(this.epsilon, min_epsilon);
  }
}
