<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Mahasiswa;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;

class MahasiswaController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        return Mahasiswa::all();
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $validatedData = $request->validate([
            'npm' => 'required|string|unique:mahasiswas,npm', 
            'nama'=> 'required|string|max:255',
            'tempat_lahir' => 'required|string|max:255',
            'tanggal_lahir' => 'required|date',
            'sex' => 'required|string',
            'alamat' => 'required|string',
            'telp' => 'required|string|max:15',
            'email' => 'required|string|email|max:255|unique:mahasiswas,email',
            'photo' => 'nullable|string'
        ]);

        $mahasiswa = Mahasiswa::create($validatedData);
        return response()->json($mahasiswa, 201);

    }

    /**
     * Display the specified resource.
     */
    public function show(string $id)
    {
        return Mahasiswa::findOrFail($id);
    }
    
    /**
     * Update the specified resource in storage.
    */
    public function update(Request $request, Mahasiswa $mahasiswa)
    {
         $validatedData = $request->validate([
            'npm' => [
                'sometimes', // 'sometimes' berarti hanya validasi jika field ada
                'string',
                // Sintaks unique yang benar untuk update
                Rule::unique('mahasiswas', 'npm')->ignore($mahasiswa->id),
            ],
            'nama'=> 'sometimes|string|max:255',
            'tempat_lahir' => 'sometimes|string|max:255',
            'tanggal_lahir' => 'sometimes|date',
            'sex' => 'sometimes|string',
            'alamat' => 'sometimes|string',
            'telp' => 'sometimes|string|max:15',
            'email' => [
                'sometimes',
                'string',
                'email',
                'max:255',
                Rule::unique('mahasiswas', 'email')->ignore($mahasiswa->id),
            ],
            'photo' => 'nullable|string'
        ]);

        $mahasiswa->update($validatedData);
        
        return $mahasiswa;
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(Mahasiswa $mahasiswa)
    {
        $mahasiswa->delete();

        return response()->noContent();
    }
}
