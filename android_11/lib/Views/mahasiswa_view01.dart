import 'package:android_11/Views/update_mahasiswa_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Controllers/mahasiswa_controller.dart';
import 'create_mahasiswa_view.dart';

class MahasiswaView01 extends StatelessWidget{
  final MahasiswaController controller = Get.put(MahasiswaController());

  MahasiswaView01({super.key});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: Text("Data Mahasiswa"),
      ),
      body: Column(
        children: [
          Expanded(child: Obx((){
            if (controller.mahasiswaList.isEmpty) {
              return Center(child: Text("Data Mahasiswa IsEmpty"),);
            }
            return ListView.builder(
              itemCount: controller.mahasiswaList.length,
              itemBuilder: (context, index){
                final mahasiswa = controller.mahasiswaList[index];
                return Card(
                  margin: EdgeInsets.all(10),
                  elevation: 5,
                  child: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundImage: NetworkImage(
                            mahasiswa.photo ?? 'https://imgsrv2.voi.id/0Y9Dpm8Gpbh2rxOSrgQK31cRLTx4e25vPDyOacxHAek/auto/1200/675/sm/1/bG9jYWw6Ly8vcHVibGlzaGVycy8zOTc4NzMvMjAyNDA3MTEyMDIxLW1haW4uY3JvcHBlZF8xNzIwNzA0MTM0LmpwZw.jpg'
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                mahasiswa.nama,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18
                                ),
                              ),
                              Text("NPM : ${mahasiswa.npm}"),
                              Text("Nama : ${mahasiswa.nama}")
                            ],
                          ),
                        ),
                        IconButton( 
                          icon: Icon(Icons.update),
                          onPressed: () {
                            Get.to(
                              () => UpdateMahasiswaView(mahasiswa: mahasiswa)
                            );
                          },
                        ),
                        IconButton(
                          icon: Icon(Icons.delete),
                          onPressed: (){
                            controller.deleteMahasiswa(mahasiswa.id!);
                          },
                        )
                      ],
                    ),
                  ),
                );
              }
            );
            }),
          ),
          ElevatedButton(
            onPressed: () {
              Get.to(CreateMahasiswaView());
            }, child: Text("Create Mahasiswa"))
        ],
      ),
    );
  }
}