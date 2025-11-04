<?php

use App\Http\Controllers\Api\MahasiswaController;
use App\Http\Controllers\JadwalController;
use App\Http\Controllers\MataKuliahController;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;

Route::apiResource('mahasiswa', MahasiswaController::class);
Route::apiResource('matakuliah', MataKuliahController::class);

Route::get('/jadwal', [JadwalController::class, 'index']);
Route::post('/jadwal', [JadwalController::class, 'store']);
Route::get('/jadwal/{id}', [JadwalController::class, 'show']);
Route::put('/jadwal/{id}', [JadwalController::class, 'update']);
Route::delete('/jadwal/{id}', [JadwalController::class, 'destroy']);