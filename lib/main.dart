import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
void main() => runApp(MaterialApp(home: PanelFF(), debugShowCheckedModeBanner: false));
class PanelFF extends StatefulWidget { @override _PanelFFState createState() => _PanelFFState(); }
class _PanelFFState extends State<PanelFF> {
  double general = 195, rojo = 190, mira2 = 175, mira4 = 165;
  String modo = "FOV 120 + Smooth Ultra - Galaxy S9";
  void aplicarFluido() { setState(() { general = 195; rojo = 190; mira2 = 175; mira4 = 165; modo = "Modo Levanta Mira Fluido ACTIVADO"; }); }
  void copiar() { Clipboard.setData(ClipboardData(text: "General:$general Rojo:$rojo 2x:$mira2 4x:$mira4 DPI:520 FOV:120")); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Copiado, pegalo en Free Fire"))); }
  @override Widget build(BuildContext context) {
    return Scaffold(backgroundColor: Colors.black, appBar: AppBar(title: Text("FF FLUIDO - S9"), backgroundColor: Colors.red),
    body: Padding(padding: EdgeInsets.all(16), child: Column(children: [
      Text(modo, style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
      SizedBox(height: 20),
      slider("General", general, (v)=>setState(()=>general=v)),
      slider("Punto Rojo", rojo, (v)=>setState(()=>rojo=v)),
      slider("Mira 2x", mira2, (v)=>setState(()=>mira2=v)),
      slider("Mira 4x", mira4, (v)=>setState(()=>mira4=v)),
      SizedBox(height: 20),
      ElevatedButton(onPressed: aplicarFluido, child: Text("ACTIVAR FOV 120 + SMOOTH ULTRA"), style: ElevatedButton.styleFrom(backgroundColor: Colors.red, minimumSize: Size(double.infinity, 50))),
      SizedBox(height: 10),
      ElevatedButton(onPressed: copiar, child: Text("COPIAR CONFIG PARA FF")),
      SizedBox(height: 10),
      Text("Galaxy S9 - DPI 520 - Pon esto en Opciones de desarrollador", style: TextStyle(color: Colors.grey)),
    ])));
  }
  Widget slider(String t, double v, Function(double) c) => Column(children: [Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(t, style: TextStyle(color: Colors.white)), Text(v.toInt().toString(), style: TextStyle(color: Colors.red))]), Slider(value: v, min: 0, max: 200, activeColor: Colors.red, onChanged: c)]);
}
