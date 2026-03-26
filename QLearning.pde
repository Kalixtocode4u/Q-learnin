// VARIAVEIS GLOBAIS
final int LINHAS = 10;
final int COLUNAS = 10;

final float ALFA = 0.15;
final float GAMA = 0.99;
final float SRT_EPSILON = 1.0;
final float MIN_EPSILON = 0.001;
final float TAXA_EPSILON = 0.0015;

final int MAX_EPISODIOS = 500;
final int MAX_PASSOS = LINHAS * COLUNAS;
final int MAX_TENTATIVAS = 10;

private final int RECOMPENSA_PASSO = -5;
private final int RECOMPENSA_FOGO = -10;
private final int RECOMPENSA_PREMIO = 100;

// VARIAVEIS LOCAIS
int episodio = 1;
Tabuleiro labirinto;
Agente robo;
QTabela qtabela;
void setup(){
  size(800, 600);
  labirinto = new Tabuleiro();
  robo = new Agente(2, 2, labirinto.casa_tamanho);
  qtabela = new QTabela();
  //frameRate(1);
}

void draw(){
  background(220);
  text(qtabela.epsilon, LINHAS * labirinto.casa_tamanho+20, 50);
  
  labirinto.show();
  robo.show();
  showSetas(qtabela, labirinto, labirinto.casa_tamanho);
  
  if(episodio <= MAX_EPISODIOS){
    robo.passos++;
    
    int acao = escolherAcao(qtabela, robo.x, robo.y);
    
    int pre_x = robo.x;
    int pre_y = robo.y;
    
    fazAcao(robo, acao);
    
    int recompensa = calcularRecompensa(labirinto.Get(robo.x,robo.y));
    
    updateQTabela(qtabela, robo.x, robo.y, acao, recompensa, pre_x, pre_y);
    robo.recompensa_total += recompensa;
    labirinto.showMuroPremio();
    if(robo.status == EAgenteStatus.SUCESSO || robo.passos == MAX_PASSOS){
      qtabela.descontarEpsilon();
      episodio++;
      reset(robo);
    }
  }else{
    text("Fim", width/2, height/2);
  }
}

public void reset(Agente robo){
  robo.x = 0;
  robo.y = 0;
  robo.passos = 0;
  robo.status = EAgenteStatus.CONTINUA;
}

public void fazAcao(Agente agente, int acao){
    
  int novo_x = agente.x;
  int novo_y = agente.y;
  
  switch(acao){
    case 0:
      novo_x--;
      break;
    case 1:
      novo_x++;
      break;
    case 2:
      novo_y--;
      break;
    case 3:
      novo_y++;
      break;
  }
  
  if(novo_x < LINHAS && novo_x >= 0 && novo_y < COLUNAS && novo_y >= 0){
    if(this.labirinto.ehAndavel(novo_x, novo_y)){
      agente.x = novo_x;
      agente.y = novo_y;
      agente.status = EAgenteStatus.CONTINUA;
    }else{
      agente.status = EAgenteStatus.CONFLITO;
    }
  }
}

public int calcularRecompensa(ECasa casa){
  int reconpensa;
  switch(casa){
    case FOGO:
      reconpensa = RECOMPENSA_FOGO;
      break;
    case VAZIO:
      reconpensa = RECOMPENSA_PASSO;
      break;
    case PREMIO:
      reconpensa = RECOMPENSA_PREMIO;
      break;
    default:
      reconpensa = 0;
      break;
  }
  
  return reconpensa;
}

public int escolherAcao(QTabela qtabela, int i, int j){
  if(random(1) < qtabela.epsilon){
    int ix = floor(random(4));
    return ix;
  }else{
    return qtabela.melhorAcao(i,j);
  }
}

public void updateQTabela(QTabela qtabela, int i, int j, int acao, int recompensa, int prox_i, int prox_j){
  int q_atual = qtabela.Get(i,j,acao);
  int melhor_q = qtabela.melhorValor(prox_i,prox_j);
  int novo_q = round(q_atual + qtabela.alfa * (recompensa + qtabela.gama * melhor_q - q_atual));
  qtabela.Put(i,j, acao, novo_q);
}

void showSetas(QTabela qtabela, Tabuleiro tabuleiro, int tam){
  textAlign(CENTER);
  textSize(16);
  for(int i = 0; i < LINHAS; i++){
    for(int j = 0; j < COLUNAS; j++){
      if(tabuleiro.Get(i,j) == ECasa.VAZIO){
        int valor = qtabela.melhorValor(i,j);
        int acao = qtabela.melhorAcao(i,j);
        Seta seta = new Seta(acao, i, j, tam);
        seta.show();
        fill(0);
        text(valor, (i * tam) + (tam / 2), (j * tam) + (tam / 2) + 3);
      }
    }
  }
}
