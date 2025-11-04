import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Controllers/mahasiswa_controller.dart';
import '../Models/mahasiswa.dart';

class UpdateMahasiswaView extends StatefulWidget{

  final Mahasiswa mahasiswa;

  UpdateMahasiswaView({required this.mahasiswa});

  @override
  _UpdateMahasiswaViewState createState() => _UpdateMahasiswaViewState();
}


class _UpdateMahasiswaViewState extends State<UpdateMahasiswaView> {
  final MahasiswaController controller = Get.find();

  final TextEditingController npmController = TextEditingController();
  final TextEditingController namaController = TextEditingController();
  final TextEditingController tempatLahirController = TextEditingController();
  final TextEditingController tanggalLahirController = TextEditingController();
  final TextEditingController sexController = TextEditingController();
  final TextEditingController alamatController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController telpController = TextEditingController();

  @override
  void initState(){
    super.initState();
    npmController.text = widget.mahasiswa.npm;
    namaController.text = widget.mahasiswa.nama;
    tempatLahirController.text = widget.mahasiswa.tempatLahir;
    tanggalLahirController.text = widget.mahasiswa.tanggalLahir;
    sexController.text = widget.mahasiswa.sex;
    alamatController.text = widget.mahasiswa.alamat;
    emailController.text = widget.mahasiswa.email;
    telpController.text = widget.mahasiswa.telp;
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: Text("Update Mahasiswa"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: npmController,
                decoration: InputDecoration(labelText: "NPM"),
              ),
              TextField(
                controller: namaController,
                decoration: InputDecoration(labelText: "Nama"),
              ),
              TextField(
                controller: tempatLahirController,
                decoration: InputDecoration(labelText: "Tempat Lahir"),
              ),
              TextField(
                controller: tanggalLahirController,
                decoration: InputDecoration(labelText: "Tanggal Lahir (YYYY-MM-DD)"),
              ),
              TextField(
                controller: sexController,
                decoration: InputDecoration(labelText: "Jenis Kelamin (L/P)"),
              ),
              TextField(
                controller: alamatController,
                decoration: InputDecoration(labelText: "Alamat"),
              ),
              TextField(
                controller: emailController,
                decoration: InputDecoration(labelText: "Email"),
              ),
              TextField(
                controller: telpController,
                decoration: InputDecoration(labelText: "Telp"),
              ),
              SizedBox(height: 20,),
              ElevatedButton(
                onPressed: () {
                  final mahasiswa = Mahasiswa(
                    npm: npmController.text,
                    nama: namaController.text,
                    tempatLahir: tempatLahirController.text,
                    tanggalLahir: tanggalLahirController.text,
                    sex: sexController.text,
                    alamat: alamatController.text,
                    telp: telpController.text,
                    email: emailController.text,
                    photo: widget.mahasiswa.photo
                  );
                  controller.updateMahasiswa(widget.mahasiswa.id!, mahasiswa);
                  Get.back();
                },
                child: Text("Update"),
              )
            ],
          ),
        ),
        ),
    );
  }
}