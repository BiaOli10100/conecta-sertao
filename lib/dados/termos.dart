// Representa cada termo do glossário.
class Termo {
  final String nome;
  final String definicao;

  const Termo(
    this.nome,
    this.definicao,
  );
}

// Termos relacionados à conectividade e à internet.
const List<Termo> termos = [
  Termo(
    'Banda larga',
    'Conexão de internet com capacidade de transmitir grandes volumes de dados.',
  ),
  Termo(
    'Conectividade',
    'Capacidade de conectar dispositivos, pessoas e redes para trocar informações.',
  ),
  Termo(
    'Download',
    'Transferência de arquivos ou dados da internet para um dispositivo.',
  ),
  Termo(
    'Fibra óptica',
    'Tecnologia que utiliza sinais de luz para transmitir dados.',
  ),
  Termo(
    'Internet',
    'Rede mundial que interliga dispositivos e redes de computadores.',
  ),
  Termo(
    'IP',
    'Endereço que identifica um dispositivo em uma rede que utiliza o protocolo IP.',
  ),
  Termo(
    'Modem',
    'Equipamento que realiza a comunicação entre a rede do usuário e o serviço de conexão.',
  ),
  Termo(
    'Provedor',
    'Empresa ou organização que oferece serviços de acesso à internet.',
  ),
  Termo(
    'Rede local',
    'Rede que conecta dispositivos em uma área limitada, como uma casa ou escola.',
  ),
  Termo(
    'Roteador',
    'Equipamento que encaminha dados entre redes e conecta diferentes dispositivos.',
  ),
  Termo(
    'Wi-Fi',
    'Tecnologia que permite a conexão sem fio entre dispositivos e uma rede.',
  ),
];