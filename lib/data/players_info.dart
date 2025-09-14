import 'package:flutter/material.dart';

final List<Map<String, dynamic>> players = [
    {   
      'image': AssetImage('assets/nop.png'), 
      'speed': 85.0,
      'health': 70.0,
      'name': 'Snoopy',
      'description':'Puede transformarse en "As del Aire" para evadir obstáculos o en "Joe Cool" para congelar enemigos con estilo.'
    },
    {
      'image': AssetImage('assets/charls.png'),
      'speed': 65.0,
      'health': 60.0,
      'name': 'Charlie Brown',
      'description':'A pesar de su baja tasa de éxito, recupera moral para el equipo cada vez que falla con su super bat.'
    },
    {
      'image': AssetImage('assets/w.png'),
      'speed': 95.0,
      'health': 60.0,
      'name': 'Woodstock',
      'description':'Pequeño pero valiente, puede volar rápidamente para esquivar ataques y distraer a los enemigos.'
    },
    {
      'image': AssetImage('assets/hermana.png'),
      'speed': 65.0,
      'health': 60.0,
      'name': 'Sally Brown',
      'description':'Distrae enemigos con sus monólogos inocentes y cura al equipo con su optimismo.'
    },
    {
      'image': AssetImage('assets/ojos.png'),
      'speed': 65.0,
      'health': 60.0,
      'name': 'Marcie',
      'description':'Estratega del equipo, puede analizar patrones de enemigos y proporcionar ventajas tácticas.'
    },
  ];