import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';
import 'package:webview_flutter_platform_interface/webview_flutter_platform_interface.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // debug yazısını kaldırır
      title: 'Firenk Teknoloji',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Firenk Teknoloji"),
        backgroundColor: Colors.deepPurple,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Butonlar
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const WebViewPage(
                      url: "https://docs.firenk.com/#/belge-liste",
                      title: "Tekli Dosya Yükle",
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 14),
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text("Tekli Dosya Ekle"),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const WebViewPage(
                      url: "https://docs.firenk.com/#/toplu-belge-yukle",
                      title: "Toplu Belge Yükle",
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 14),
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text("Toplu Belge Ekle"),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const UrlInputPage(),
                  ),
                );
              },
              icon: const Icon(Icons.link),
              label: const Text("URL ile Aç"),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 14),
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
            const SizedBox(height: 24),
            // Proje Bilgileri Kartı
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.info_outline,
                          color: Colors.deepPurple,
                          size: 28,
                        ),
                        const SizedBox(width: 12),
                        const Text(
                          "Proje Bilgileri",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepPurple,
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 24),
                    _buildInfoRow(
                      "Proje Tipi",
                      "Flutter Projesi",
                      Icons.flutter_dash,
                    ),
                    const SizedBox(height: 12),
                    _buildInfoRow(
                      "Proje Adı",
                      "webview_app",
                      Icons.folder,
                    ),
                    const SizedBox(height: 12),
                    _buildInfoRow(
                      "Flutter SDK",
                      "^3.10.3",
                      Icons.code,
                    ),
                    const SizedBox(height: 12),
                    _buildInfoRow(
                      "Uygulama Versiyonu",
                      "1.0.0+1",
                      Icons.tag,
                    ),
                    const SizedBox(height: 16),
                    const Divider(height: 24),
                    const Text(
                      "Kullanılan Pluginler",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildPluginItem("webview_flutter", "^4.13.0"),
                    _buildPluginItem("webview_flutter_android", "^4.10.11"),
                    _buildPluginItem("cupertino_icons", "^1.0.8"),
                    const SizedBox(height: 16),
                    const Divider(height: 24),
                    const Text(
                      "Açıklama",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.grey[300]!),
                      ),
                      child: const Text(
                        "Bu uygulama, Flutter framework'ü kullanılarak geliştirilmiş bir WebView uygulamasıdır. "
                        "Ionic web uygulamasını mobil platformlarda görüntülemek ve dosya yükleme işlemlerini "
                        "desteklemek için tasarlanmıştır. WebView sayfalarında dosya seçme, belge yükleme ve "
                        "URL ile sayfa açma gibi özellikler sunmaktadır.",
                        style: TextStyle(
                          fontSize: 14,
                          height: 1.5,
                          color: Colors.black87,
                        ),
                        textAlign: TextAlign.justify,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, IconData icon) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Colors.deepPurple),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPluginItem(String name, String version) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        children: [
          const Icon(Icons.extension, size: 18, color: Colors.deepPurple),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              name,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.deepPurple[100],
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              version,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.deepPurple,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// WebView Sayfası
class WebViewPage extends StatefulWidget {
  final String url;
  final String title;

  const WebViewPage({
    super.key,
    required this.url,
    required this.title,
  });

  @override
  State<WebViewPage> createState() => _WebViewPageState();
}

class _WebViewPageState extends State<WebViewPage> {
  late final WebViewController _controller;
  bool _isLoading = true;
  String _currentUrl = "";

  @override
  void initState() {
    super.initState();
    _currentUrl = widget.url;
    
    // ÇÖZÜM 1: Cache'i başlangıçta temizle
    _controller = WebViewController()
      ..clearCache()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onNavigationRequest: (NavigationRequest request) {
            // ÇÖZÜM 2: NavigationDelegate ile ERR_CACHE_MISS ve hatalı URL'leri yakala
            final url = request.url;
            
            // ERR_CACHE_MISS içeren URL'leri yakala
            if (url.contains("ERR_CACHE_MISS") || url.contains("err_cache_miss")) {
              final current = _currentUrl.isNotEmpty 
                  ? _currentUrl.split('?')[0]
                  : widget.url.split('?')[0];
              _controller.clearCache();
              _loadUrlWithCacheHeaders(current);
              return NavigationDecision.prevent;
            }
            
            // about:blank gibi hatalı URL'leri yakala
            if (url == "about:blank") {
              final current = _currentUrl.isNotEmpty 
                  ? _currentUrl.split('?')[0]
                  : widget.url.split('?')[0];
              _controller.clearCache();
              _loadUrlWithCacheHeaders(current);
              return NavigationDecision.prevent;
            }
            
            // Sadece http/https URL'lerine izin ver
            if (url.startsWith("http://") || url.startsWith("https://")) {
              return NavigationDecision.navigate;
            }
            
            // Diğer durumlarda reload et
            final current = _currentUrl.isNotEmpty 
                ? _currentUrl.split('?')[0]
                : widget.url.split('?')[0];
            _controller.clearCache();
            _loadUrlWithCacheHeaders(current);
            return NavigationDecision.prevent;
          },
          onPageStarted: (url) {
            // Her sayfa başladığında cache'i temizle
            _controller.clearCache();
            setState(() {
              _isLoading = true;
              _currentUrl = url;
            });
          },
          onPageFinished: (url) {
            setState(() {
              _isLoading = false;
            });
            // Cache temizleme - sayfa yüklendikten sonra da temizle
            _controller.clearCache();
            // Android için dosya seçme desteğini etkinleştir
            _enableFileUpload();
            // Cache kontrolü için JavaScript injection
            _injectCacheControlScript();
          },
          onWebResourceError: (WebResourceError error) {
            setState(() {
              _isLoading = false;
            });
            
            // ERR_CACHE_MISS hatasını özel olarak handle et - sessizce yeniden yükle
            final errorCode = error.errorCode;
            final errorDescription = error.description.toLowerCase();
            
            if (errorCode == -105 || 
                errorCode == -2 || 
                errorDescription.contains('err_cache_miss') ||
                errorDescription.contains('net::err_cache_miss') ||
                errorDescription.contains('failed to fetch') ||
                errorDescription.contains('network error')) {
              // ERR_CACHE_MISS hatası durumunda agresif yeniden yükleme
              Future.delayed(const Duration(milliseconds: 300), () {
                if (mounted) {
                  // Önce cache'i temizle
                  _controller.clearCache();
                  // Sonra URL'yi header'larla yeniden yükle
                  _loadUrlWithCacheHeaders(_currentUrl.isNotEmpty ? _currentUrl : widget.url);
                }
              });
              return; // Hata mesajı gösterme
            }
            
            // Diğer hatalar için kullanıcıya bildir
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text("Sayfa yükleme hatası: ${error.description}"),
                backgroundColor: Colors.red,
                duration: const Duration(seconds: 4),
                action: SnackBarAction(
                  label: "Yeniden Dene",
                  textColor: Colors.white,
                  onPressed: () {
                    _controller.clearCache();
                    final current = _currentUrl.isNotEmpty 
                        ? _currentUrl.split('?')[0]
                        : widget.url.split('?')[0];
                    _loadUrlWithCacheHeaders(current);
                  },
                ),
              ),
            );
          },
        ),
      );
    
    // Android için dosya yükleme desteğini etkinleştir
    _configureAndroidWebView();
    
    // ÇÖZÜM 3: Cache-Control header'ları ile yükle
    _loadUrlWithCacheHeaders(widget.url);
  }

  // ÇÖZÜM 3: Cache-Control header'ları ile URL yükleme
  void _loadUrlWithCacheHeaders(String url) {
    final uri = Uri.parse(url);
    
    // Timestamp ekle
    final ts = DateTime.now().millisecondsSinceEpoch;
    
    final cleanUrl = uri.hasQuery 
        ? "$url&_ts=$ts"
        : "$url?_ts=$ts";
    
    // Header'lar ile yükle
    _controller.loadRequest(
      Uri.parse(cleanUrl),
      headers: {
        "Cache-Control": "no-cache, no-store, must-revalidate",
        "Pragma": "no-cache",
        "Expires": "0",
      },
    );
  }

  // JavaScript ile cache kontrolü injection
  Future<void> _injectCacheControlScript() async {
    try {
      await _controller.runJavaScript('''
        (function() {
          // Meta tag'ler ile cache kontrolü
          if (document.head) {
            var metaCache = document.createElement('meta');
            metaCache.httpEquiv = 'Cache-Control';
            metaCache.content = 'no-cache, no-store, must-revalidate';
            document.head.appendChild(metaCache);
            
            var metaPragma = document.createElement('meta');
            metaPragma.httpEquiv = 'Pragma';
            metaPragma.content = 'no-cache';
            document.head.appendChild(metaPragma);
            
            var metaExpires = document.createElement('meta');
            metaExpires.httpEquiv = 'Expires';
            metaExpires.content = '0';
            document.head.appendChild(metaExpires);
          }
          
          // Fetch API'yi override ederek cache kontrolü
          if (window.fetch) {
            const originalFetch = window.fetch;
            window.fetch = function(...args) {
              if (args[1]) {
                args[1].cache = 'no-store';
                args[1].headers = args[1].headers || {};
                args[1].headers['Cache-Control'] = 'no-cache, no-store, must-revalidate';
                args[1].headers['Pragma'] = 'no-cache';
              } else {
                args[1] = {
                  cache: 'no-store',
                  headers: {
                    'Cache-Control': 'no-cache, no-store, must-revalidate',
                    'Pragma': 'no-cache'
                  }
                };
              }
              return originalFetch.apply(this, args);
            };
          }
          
          // XMLHttpRequest'i override ederek cache kontrolü
          if (window.XMLHttpRequest) {
            const originalOpen = XMLHttpRequest.prototype.open;
            XMLHttpRequest.prototype.open = function(method, url, ...rest) {
              this.addEventListener('loadstart', function() {
                this.setRequestHeader('Cache-Control', 'no-cache, no-store, must-revalidate');
                this.setRequestHeader('Pragma', 'no-cache');
              });
              return originalOpen.apply(this, [method, url, ...rest]);
            };
          }
        })();
      ''');
    } catch (e) {
      debugPrint('Cache control script injection hatası: $e');
    }
  }

  void _configureAndroidWebView() {
    if (_controller.platform is AndroidWebViewController) {
      final androidController = _controller.platform as AndroidWebViewController;
      
      // Dosya seçme desteğini etkinleştir
      androidController.setOnShowFileSelector(_androidFilePicker);
    }
  }

  void _enableFileUpload() {
    // Dosya seçme desteği zaten _configureAndroidWebView içinde ayarlanıyor
    // Bu metod artık gerekli değil ama geriye dönük uyumluluk için bırakılıyor
  }

  Future<List<String>> _androidFilePicker(FileSelectorParams params) async {
    try {
      const platform = MethodChannel('com.example.webview_app/file_picker');
      
      // FileSelectorParams'den acceptTypes'ı al
      final acceptTypes = params.acceptTypes;
      
      // HTML input'un multiple attribute'unu kontrol et
      // Eğer acceptTypes boş değilse ve birden fazla dosya seçilebilir
      final allowMultiple = true; // WebView'de genellikle çoklu seçim desteklenir
      
      final List<dynamic>? result = await platform.invokeMethod('pickFiles', {
        'acceptTypes': acceptTypes,
        'allowMultiple': allowMultiple,
      });
      return result?.cast<String>() ?? [];
    } catch (e) {
      debugPrint('Dosya seçme hatası: $e');
      return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Colors.deepPurple,
        actions: [
          IconButton(
            onPressed: () {
              // Cache temizle ve timestamp ile yeniden yükle
              _controller.clearCache();
              // Mevcut URL'yi al (query parametrelerini temizle)
              final cleanUrl = _currentUrl.isNotEmpty 
                  ? _currentUrl.split('?')[0].split('&')[0]
                  : widget.url.split('?')[0].split('&')[0];
              _loadUrlWithCacheHeaders(cleanUrl);
            },
            icon: const Icon(Icons.refresh),
            tooltip: "Yenile",
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert),
            onSelected: (value) {
              if (value == 'clear_cache') {
                _controller.clearCache();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Cache temizlendi"),
                    duration: Duration(seconds: 2),
                  ),
                );
              } else if (value == 'reload') {
                _controller.clearCache();
                final current = _currentUrl.isNotEmpty 
                    ? _currentUrl.split('?')[0]
                    : widget.url.split('?')[0];
                _loadUrlWithCacheHeaders(current);
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'reload',
                child: Row(
                  children: [
                    Icon(Icons.refresh, size: 20),
                    SizedBox(width: 8),
                    Text('Yenile'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'clear_cache',
                child: Row(
                  children: [
                    Icon(Icons.delete_outline, size: 20),
                    SizedBox(width: 8),
                    Text('Cache Temizle'),
                  ],
                ),
              ),
            ],
          ),
          IconButton(
            onPressed: () async {
              if (await _controller.canGoBack()) {
                _controller.goBack();
              }
            },
            icon: const Icon(Icons.arrow_back),
            tooltip: "Geri",
          ),
          IconButton(
            onPressed: () async {
              if (await _controller.canGoForward()) {
                _controller.goForward();
              }
            },
            icon: const Icon(Icons.arrow_forward),
            tooltip: "İleri",
          ),
        ],
      ),
      body: Stack(
        children: [
          WebViewWidget(controller: _controller),
          if (_isLoading) const Center(child: CircularProgressIndicator()),
        ],
      ),
    );
  }
}

/// URL Giriş Sayfası
class UrlInputPage extends StatefulWidget {
  const UrlInputPage({super.key});

  @override
  State<UrlInputPage> createState() => _UrlInputPageState();
}

class _UrlInputPageState extends State<UrlInputPage> {
  final TextEditingController _urlController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  String _formatUrl(String url) {
    url = url.trim();
    if (url.isEmpty) return url;
    
    // Eğer http:// veya https:// ile başlamıyorsa ekle
    if (!url.startsWith('http://') && !url.startsWith('https://')) {
      url = 'https://$url';
    }
    
    return url;
  }

  void _openWebView() {
    if (_formKey.currentState!.validate()) {
      final url = _formatUrl(_urlController.text);
      
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => WebViewPage(
            url: url,
            title: "Web Tarayıcı",
          ),
        ),
      );
    }
  }

  @override
  void dispose() {
    _urlController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("URL Gir"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextFormField(
                controller: _urlController,
                decoration: InputDecoration(
                  labelText: "URL",
                  hintText: "https://www.example.com",
                  prefixIcon: const Icon(Icons.link),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.grey[100],
                ),
                keyboardType: TextInputType.url,
                textInputAction: TextInputAction.go,
                onFieldSubmitted: (_) => _openWebView(),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Lütfen bir URL girin";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: _openWebView,
                icon: const Icon(Icons.open_in_browser),
                label: const Text("Aç"),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 16),
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                "Örnek: www.google.com veya https://docs.firenk.com",
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 12,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
