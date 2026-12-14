import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/produk_model.dart';
import '../providers/yesie_order_provider.dart';
import '../widgets/format_rupiah.dart';

class _ProdukPreset {
  final String label;
  final String namaProduk;
  final String kategori;
  final int harga;
  final int estimasiHari;
  final String deskripsi;

  const _ProdukPreset({
    required this.label,
    required this.namaProduk,
    required this.kategori,
    required this.harga,
    required this.estimasiHari,
    required this.deskripsi,
  });
}

const List<_ProdukPreset> _produkPresets = [
  _ProdukPreset(
    label: 'Feed IG',
    namaProduk: 'Paket Desain Feed & Story Instagram',
    kategori: 'Desain Grafis',
    harga: 75000,
    estimasiHari: 3,
    deskripsi: '9 desain konten estetik siap posting + revisi 2x.',
  ),
  _ProdukPreset(
    label: 'Undangan Web',
    namaProduk: 'Undangan Digital Website Custom',
    kategori: 'Undangan Digital',
    harga: 95000,
    estimasiHari: 4,
    deskripsi: 'Tema custom, RSVP tamu, galeri foto, dan musik latar.',
  ),
  _ProdukPreset(
    label: 'Reels / TikTok',
    namaProduk: 'Editing Video Reels / TikTok / Event',
    kategori: 'Video Editing',
    harga: 85000,
    estimasiHari: 3,
    deskripsi: 'Potongan rapi, transisi halus, color grading, dan caption.',
  ),
  _ProdukPreset(
    label: 'Poster / Flyer',
    namaProduk: 'Desain Poster & Flyer Event / Promosi',
    kategori: 'Desain Grafis',
    harga: 50000,
    estimasiHari: 2,
    deskripsi: 'Cocok untuk kegiatan kampus, katalog mini, atau promo.',
  ),
  _ProdukPreset(
    label: 'Link Bio / Page',
    namaProduk: 'Halaman Link Bio & Katalog Mini',
    kategori: 'Mini Website',
    harga: 80000,
    estimasiHari: 3,
    deskripsi: 'Tampilan rapi di HP untuk menaruh link portofolio dan order.',
  ),
];

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _disposeControllersLater(List<TextEditingController> controllers) {
    Future.delayed(const Duration(milliseconds: 300), () {
      for (final controller in controllers) {
        controller.dispose();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: colorScheme.surface,
          surfaceTintColor: Colors.transparent,
          title: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.brown.shade100),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(11),
                  child: Image.asset(
                    'assets/images/logo.png',
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [colorScheme.primary, colorScheme.secondary],
                        ),
                      ),
                      child: const Text(
                        'YO',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'YesieOrder',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  Text(
                    'Katalog & Pre-Order Kreatif',
                    style: TextStyle(fontSize: 12),
                  ),
                ],
              ),
            ],
          ),
          bottom: const TabBar(
            tabs: [
              Tab(
                icon: Icon(Icons.auto_awesome_mosaic_outlined),
                text: 'Katalog',
              ),
              Tab(icon: Icon(Icons.receipt_long_outlined), text: 'Pesanan PO'),
            ],
          ),
        ),
        body: Consumer<YesieOrderProvider>(
          builder: (context, provider, _) {
            if (provider.isLoading && provider.semuaProduk.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }

            if (provider.errorMessage != null &&
                provider.semuaProduk.isEmpty &&
                provider.preorderList.isEmpty) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        provider.errorMessage!,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: () => provider.loadAllData(),
                        child: const Text('Coba Lagi'),
                      ),
                    ],
                  ),
                ),
              );
            }

            return TabBarView(
              children: [
                _buildKatalogTab(context, provider),
                _buildPreorderTab(context, provider),
              ],
            );
          },
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => _showProdukFormDialog(context),
          icon: const Icon(Icons.add),
          label: const Text('Tambah Produk'),
        ),
      ),
    );
  }

  Widget _buildKatalogTab(BuildContext context, YesieOrderProvider provider) {
    final kategoriList = provider.kategoriList;
    final produkList = provider.produkList;
    final colorScheme = Theme.of(context).colorScheme;

    return RefreshIndicator(
      onRefresh: () => provider.loadAllData(),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
        children: [
          TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: 'Cari layanan desain, undangan, video...',
              filled: true,
              fillColor: Colors.white,
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _searchController.text.isEmpty
                  ? null
                  : IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        _searchController.clear();
                        provider.setSearchQuery('');
                      },
                    ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(color: Colors.brown.shade100),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(color: Colors.brown.shade100),
              ),
              isDense: true,
            ),
            onChanged: (value) => provider.setSearchQuery(value),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: kategoriList.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final kategori = kategoriList[index];
                final isSelected = provider.selectedKategori == kategori;
                return ChoiceChip(
                  label: Text(kategori),
                  selected: isSelected,
                  onSelected: (_) => provider.setKategori(kategori),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          if (produkList.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 48),
              child: Center(
                child: Text(
                  'Belum ada produk yang cocok.\nTekan "Tambah Produk" untuk membuat katalog baru.',
                  textAlign: TextAlign.center,
                ),
              ),
            )
          else
            ...produkList.map(
              (produk) => Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: colorScheme.secondary
                                        .withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    produk.kategori,
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                      color: colorScheme.secondary,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  produk.namaProduk,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          PopupMenuButton<String>(
                            onSelected: (value) async {
                              if (value == 'edit') {
                                _showProdukFormDialog(context, produk: produk);
                              } else if (value == 'delete' && produk.id != null) {
                                final ok = await context
                                    .read<YesieOrderProvider>()
                                    .hapusProduk(produk.id!);
                                if (!context.mounted) return;
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      ok
                                          ? 'Produk dihapus'
                                          : 'Gagal menghapus produk',
                                    ),
                                  ),
                                );
                              }
                            },
                            itemBuilder: (_) => const [
                              PopupMenuItem(
                                value: 'edit',
                                child: Text('Edit Produk'),
                              ),
                              PopupMenuItem(
                                value: 'delete',
                                child: Text('Hapus Produk'),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        produk.deskripsi,
                        style: TextStyle(color: Colors.grey.shade700),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                formatRupiah(produk.harga),
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  color: colorScheme.primary,
                                ),
                              ),
                              Text(
                                'Estimasi: ${produk.estimasiHari} hari',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                            ],
                          ),
                          FilledButton.icon(
                            onPressed: () =>
                                _showPreorderDialog(context, produk),
                            icon: const Icon(
                              Icons.shopping_bag_outlined,
                              size: 18,
                            ),
                            label: const Text('Pre-Order'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildPreorderTab(BuildContext context, YesieOrderProvider provider) {
    final orders = provider.preorderList;

    if (orders.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Belum ada pesanan pre-order.\nPilih produk di tab Katalog lalu tekan tombol "Pre-Order".',
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    const statusOptions = [
      'Menunggu Konfirmasi',
      'Sedang Dikerjakan',
      'Selesai',
    ];

    return RefreshIndicator(
      onRefresh: () => provider.loadAllData(),
      child: ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
        itemCount: orders.length,
        itemBuilder: (context, index) {
          final order = orders[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          order.namaProduk,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      if (order.id != null)
                        IconButton(
                          icon: const Icon(Icons.delete_outline),
                          tooltip: 'Hapus pesanan',
                          onPressed: () async {
                            await context
                                .read<YesieOrderProvider>()
                                .hapusPreorder(order.id!);
                          },
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text('Pemesan: ${order.namaPemesan} (${order.kontakPemesan})'),
                  Text(
                    'Jumlah: ${order.jumlah} • Tanggal: ${order.tanggalOrder}',
                  ),
                  if (order.catatan.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      'Catatan: ${order.catatan}',
                      style: TextStyle(color: Colors.grey.shade700),
                    ),
                  ],
                  const Divider(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        formatRupiah(order.totalHarga),
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (order.id != null)
                        DropdownButton<String>(
                          value: statusOptions.contains(order.status)
                              ? order.status
                              : statusOptions.first,
                          underline: const SizedBox.shrink(),
                          items: statusOptions
                              .map(
                                (st) => DropdownMenuItem(
                                  value: st,
                                  child: Text(
                                    st,
                                    style: const TextStyle(fontSize: 13),
                                  ),
                                ),
                              )
                              .toList(),
                          onChanged: (newStatus) {
                            if (newStatus != null) {
                              context
                                  .read<YesieOrderProvider>()
                                  .ubahStatusPreorder(order.id!, newStatus);
                            }
                          },
                        ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _showProdukFormDialog(
    BuildContext context, {
    ProdukModel? produk,
  }) async {
    final isEdit = produk != null;
    final namaController = TextEditingController(text: produk?.namaProduk ?? '');
    final kategoriController = TextEditingController(
      text: produk?.kategori ?? 'Desain Grafis',
    );
    final hargaController = TextEditingController(
      text: produk != null ? '${produk.harga}' : '',
    );
    final estimasiController = TextEditingController(
      text: produk != null ? '${produk.estimasiHari}' : '3',
    );
    final deskripsiController = TextEditingController(
      text: produk?.deskripsi ?? '',
    );
    final controllers = [
      namaController,
      kategoriController,
      hargaController,
      estimasiController,
      deskripsiController,
    ];
    final formKey = GlobalKey<FormState>();

    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(isEdit ? 'Edit Produk' : 'Tambah Produk'),
          content: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (!isEdit) ...[
                    const Text(
                      'Pilihan cepat:',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: _produkPresets.map((preset) {
                        return ActionChip(
                          label: Text(
                            preset.label,
                            style: const TextStyle(fontSize: 12),
                          ),
                          visualDensity: VisualDensity.compact,
                          onPressed: () {
                            namaController.text = preset.namaProduk;
                            kategoriController.text = preset.kategori;
                            hargaController.text = '${preset.harga}';
                            estimasiController.text = '${preset.estimasiHari}';
                            deskripsiController.text = preset.deskripsi;
                          },
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 10),
                  ],
                  TextFormField(
                    controller: namaController,
                    decoration: const InputDecoration(labelText: 'Nama Produk'),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Wajib diisi' : null,
                  ),
                  TextFormField(
                    controller: kategoriController,
                    decoration: const InputDecoration(labelText: 'Kategori'),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Wajib diisi' : null,
                  ),
                  TextFormField(
                    controller: hargaController,
                    decoration: const InputDecoration(labelText: 'Harga (Rp)'),
                    keyboardType: TextInputType.number,
                    validator: (v) {
                      final parsed = int.tryParse((v ?? '').trim());
                      if (parsed == null || parsed <= 0) {
                        return 'Masukkan angka > 0';
                      }
                      return null;
                    },
                  ),
                  TextFormField(
                    controller: estimasiController,
                    decoration: const InputDecoration(
                      labelText: 'Estimasi (hari)',
                    ),
                    keyboardType: TextInputType.number,
                    validator: (v) {
                      final parsed = int.tryParse((v ?? '').trim());
                      if (parsed == null || parsed <= 0) {
                        return 'Masukkan angka > 0';
                      }
                      return null;
                    },
                  ),
                  TextFormField(
                    controller: deskripsiController,
                    decoration: const InputDecoration(labelText: 'Deskripsi'),
                    maxLines: 2,
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Wajib diisi' : null,
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Batal'),
            ),
            FilledButton(
              onPressed: () async {
                if (!formKey.currentState!.validate()) return;
                final model = ProdukModel(
                  id: produk?.id,
                  namaProduk: namaController.text.trim(),
                  kategori: kategoriController.text.trim(),
                  harga: int.parse(hargaController.text.trim()),
                  estimasiHari: int.parse(estimasiController.text.trim()),
                  deskripsi: deskripsiController.text.trim(),
                );
                final provider = context.read<YesieOrderProvider>();
                final ok = isEdit
                    ? await provider.ubahProduk(model)
                    : await provider.tambahProduk(model);
                if (!dialogContext.mounted) return;
                Navigator.pop(dialogContext);
                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      ok
                          ? (isEdit
                              ? 'Produk diperbarui'
                              : 'Produk ditambahkan')
                          : (provider.errorMessage ?? 'Gagal menyimpan produk'),
                    ),
                  ),
                );
              },
              child: const Text('Simpan'),
            ),
          ],
        );
      },
    );

    _disposeControllersLater(controllers);
  }

  Future<void> _showPreorderDialog(
    BuildContext context,
    ProdukModel produk,
  ) async {
    final namaController = TextEditingController();
    final kontakController = TextEditingController();
    final jumlahController = TextEditingController(text: '1');
    final catatanController = TextEditingController();
    final controllers = [
      namaController,
      kontakController,
      jumlahController,
      catatanController,
    ];
    final formKey = GlobalKey<FormState>();

    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text('Pre-Order: ${produk.namaProduk}'),
          content: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Harga satuan: ${formatRupiah(produk.harga)}'),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: namaController,
                    decoration: const InputDecoration(labelText: 'Nama Pemesan'),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Wajib diisi' : null,
                  ),
                  TextFormField(
                    controller: kontakController,
                    decoration: const InputDecoration(
                      labelText: 'Kontak (WA / IG)',
                    ),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Wajib diisi' : null,
                  ),
                  TextFormField(
                    controller: jumlahController,
                    decoration: const InputDecoration(labelText: 'Jumlah'),
                    keyboardType: TextInputType.number,
                    validator: (v) {
                      final parsed = int.tryParse((v ?? '').trim());
                      if (parsed == null || parsed <= 0) {
                        return 'Minimal 1';
                      }
                      return null;
                    },
                  ),
                  TextFormField(
                    controller: catatanController,
                    decoration: const InputDecoration(
                      labelText: 'Catatan / Request Tema (opsional)',
                    ),
                    maxLines: 2,
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Batal'),
            ),
            FilledButton(
              onPressed: () async {
                if (!formKey.currentState!.validate()) return;
                final jumlah = int.parse(jumlahController.text.trim());
                final provider = context.read<YesieOrderProvider>();
                final ok = await provider.buatPreorder(
                  produk: produk,
                  namaPemesan: namaController.text,
                  kontakPemesan: kontakController.text,
                  jumlah: jumlah,
                  catatan: catatanController.text,
                );
                if (!dialogContext.mounted) return;
                Navigator.pop(dialogContext);
                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      ok
                          ? 'Pre-order berhasil dicatat!'
                          : (provider.errorMessage ?? 'Gagal membuat order'),
                    ),
                  ),
                );
              },
              child: const Text('Kirim PO'),
            ),
          ],
        );
      },
    );

    _disposeControllersLater(controllers);
  }
}