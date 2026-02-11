const { PrismaClient } = require('@prisma/client');
const bcrypt = require('bcryptjs');

const prisma = new PrismaClient();

async function seed() {
  try {
    console.log('🌱 Starting seed...');

    // Clear existing data
    await prisma.logAktivitas.deleteMany();
    await prisma.transaksi.deleteMany();
    await prisma.kendaraan.deleteMany();
    await prisma.areaParkir.deleteMany();
    await prisma.tarif.deleteMany();
    await prisma.user.deleteMany();

    // Seed Users
    const hashedPassword = await bcrypt.hash('password123', 10);
    await prisma.user.createMany({
      data: [
        {
          username: 'admin',
          password: hashedPassword,
          nama_lengkap: 'Admin Parkir',
          role: 'ADMIN',
          status_aktif: true,
        },
        {
          username: 'petugas',
          password: hashedPassword,
          nama_lengkap: 'Petugas Parkir',
          role: 'PETUGAS',
          status_aktif: true,
        },
        {
          username: 'owner',
          password: hashedPassword,
          nama_lengkap: 'Owner Parkir',
          role: 'OWNER',
          status_aktif: true,
        },
      ],
    });
    console.log('✅ Users seeded');

    // Seed Tarif
    await prisma.tarif.createMany({
      data: [
        {
          jenis_kendaraan: 'MOBIL',
          tarif_per_jam: 5000,
          tarif_per_hari: 50000,
          keterangan: 'Tarif untuk mobil',
        },
        {
          jenis_kendaraan: 'MOTOR',
          tarif_per_jam: 2000,
          tarif_per_hari: 20000,
          keterangan: 'Tarif untuk motor',
        },
        {
          jenis_kendaraan: 'TRUCK',
          tarif_per_jam: 10000,
          tarif_per_hari: 100000,
          keterangan: 'Tarif untuk truck',
        },
      ],
    });
    console.log('✅ Tarif seeded');

    // Seed Area Parkir
    await prisma.areaParkir.createMany({
      data: [
        { nama_area: 'Area A', kapasitas: 50, tersedia: 50 },
        { nama_area: 'Area B', kapasitas: 30, tersedia: 30 },
        { nama_area: 'Area C', kapasitas: 20, tersedia: 20 },
        { nama_area: 'Area D', kapasitas: 40, tersedia: 40 },
      ],
    });
    console.log('✅ Area Parkir seeded');

    // Seed Kendaraan
    await prisma.kendaraan.createMany({
      data: [
        {
          no_plat: 'B 1234 ABC',
          jenis_kendaraan: 'MOBIL',
          warna: 'Putih',
          pemilik: 'Budi Santoso',
        },
        {
          no_plat: 'B 5678 DEF',
          jenis_kendaraan: 'MOTOR',
          warna: 'Hitam',
          pemilik: 'Andi Wijaya',
        },
        {
          no_plat: 'B 9012 GHI',
          jenis_kendaraan: 'TRUCK',
          warna: 'Merah',
          pemilik: 'PT. Logistik Jaya',
        },
      ],
    });
    console.log('✅ Kendaraan seeded');

    console.log('🎉 Seed completed successfully!');
  } catch (error) {
    console.error('❌ Seed failed:', error);
    process.exit(1);
  } finally {
    await prisma.$disconnect();
  }
}

seed();
