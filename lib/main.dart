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
                      url: "https://docs.firenk.com/#/belge-liste?tesisId=1&token=eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJkZW1vLnVzZXIiLCJleHAiOjE3NjY5OTgzMjYsImF1dGgiOiJST0xFX1VTRVIiLCJpYXQiOjE3NjUyNzAzMjYsInVzZXJJZCI6NzI1NH0.WhYmkCMh09dy1wYJ2cWAB3q-iBWK6TEvEHP1JbXKtt29Bhi7HJy9AsMHtGGOUogBjb_pT456KJ4SVBNiVpBS6Q",
                      title: "Belge Liste",
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 14),
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text("Belge Liste"),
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
              label: const Text("URL ile Aç TEST"),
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
                          "Flutter Proje Bilgileri",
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
  String? _bearerToken;

  @override
  void initState() {
    super.initState();
    // URL'den token'ı çıkar ve sakla
    final uri = Uri.parse(widget.url);
    _bearerToken = uri.queryParameters['token'];
    // Token'ı URL'den çıkarılmış temiz URL oluştur
    final cleanParams = Map<String, String>.from(uri.queryParameters);
    cleanParams.remove('token');
    final cleanUri = uri.replace(queryParameters: cleanParams);
    _currentUrl = cleanUri.toString();
    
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
              final current = _currentUrl.isNotEmpty ? _currentUrl : widget.url;
              _controller.clearCache();
              _loadUrlWithCacheHeaders(current);
              return NavigationDecision.prevent;
            }
            
            // about:blank gibi hatalı URL'leri yakala
            if (url == "about:blank") {
              final current = _currentUrl.isNotEmpty ? _currentUrl : widget.url;
              _controller.clearCache();
              _loadUrlWithCacheHeaders(current);
              return NavigationDecision.prevent;
            }
            
            // Sadece http/https URL'lerine izin ver
            if (url.startsWith("http://") || url.startsWith("https://")) {
              return NavigationDecision.navigate;
            }
            
            // Diğer durumlarda reload et
            final current = _currentUrl.isNotEmpty ? _currentUrl : widget.url;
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
            // Sayfa başladığında token injection'ı yap (erken)
            if (_bearerToken != null && _bearerToken!.isNotEmpty) {
              _injectBearerTokenEarly();
            }
          },
          onPageFinished: (url) {
            setState(() {
              _isLoading = false;
            });
            // Cache temizleme - sayfa yüklendikten sonra da temizle
            _controller.clearCache();
            // Android için dosya seçme desteğini etkinleştir
            _enableFileUpload();
            // Cache kontrolü ve token injection için JavaScript injection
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
                  final current = _currentUrl.isNotEmpty ? _currentUrl : widget.url;
                  _loadUrlWithCacheHeaders(current);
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
                    final current = _currentUrl.isNotEmpty ? _currentUrl : widget.url;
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

  // Cache-Control header'ları ve Bearer Token ile URL yükleme
  void _loadUrlWithCacheHeaders(String url) {
    final uri = Uri.parse(url);
    
    // URL'den token parametresini çıkar (eğer varsa)
    final cleanParams = Map<String, String>.from(uri.queryParameters);
    final token = cleanParams.remove('token');
    final tokenToUse = token ?? _bearerToken;
    
    final cleanUri = uri.replace(queryParameters: cleanParams);
    final cleanUrl = cleanUri.toString();
    
    // Timestamp ekle
    final ts = DateTime.now().millisecondsSinceEpoch;
    final finalUrl = cleanUri.hasQuery 
        ? "$cleanUrl&_ts=$ts"
        : "$cleanUrl?_ts=$ts";
    
    // Header'lar ile yükle
    final headers = <String, String>{
      "Cache-Control": "no-cache, no-store, must-revalidate",
      "Pragma": "no-cache",
      "Expires": "0",
    };
    
    // Bearer token'ı header'a ekle
    if (tokenToUse != null && tokenToUse.isNotEmpty) {
      headers["Authorization"] = "Bearer $tokenToUse";
    }
    
    _controller.loadRequest(
      Uri.parse(finalUrl),
      headers: headers,
    );
  }

  // Sayfa başladığında erken token injection (DOMContentLoaded'dan önce)
  Future<void> _injectBearerTokenEarly() async {
    try {
      final token = _bearerToken ?? '';
      if (token.isEmpty) return;
      
      await _controller.runJavaScript('''
        (function() {
          var bearerToken = '$token';
          
          // Fetch API'yi hemen override et
          if (window.fetch) {
            const originalFetch = window.fetch;
            window.fetch = function(...args) {
              if (args[1]) {
                args[1].headers = args[1].headers || {};
                if (bearerToken && !args[1].headers['Authorization'] && !args[1].headers['authorization']) {
                  args[1].headers['Authorization'] = 'Bearer ' + bearerToken;
                }
              } else if (args.length === 1) {
                args[1] = {
                  headers: {}
                };
                if (bearerToken) {
                  args[1].headers['Authorization'] = 'Bearer ' + bearerToken;
                }
              }
              return originalFetch.apply(this, args);
            };
          }
          
          // XMLHttpRequest'i hemen override et
          if (window.XMLHttpRequest) {
            const originalOpen = XMLHttpRequest.prototype.open;
            XMLHttpRequest.prototype.open = function(method, url, ...rest) {
              var result = originalOpen.apply(this, [method, url, ...rest]);
              if (bearerToken) {
                try {
                  this.setRequestHeader('Authorization', 'Bearer ' + bearerToken);
                } catch (e) {}
              }
              return result;
            };
          }
        })();
      ''');
    } catch (e) {
      debugPrint('Erken token injection hatası: $e');
    }
  }

  // JavaScript ile cache kontrolü ve token temizleme injection
  Future<void> _injectCacheControlScript() async {
    try {
      final token = _bearerToken ?? '';
      if (token.isEmpty) return;
      
      await _controller.runJavaScript('''
        (function() {
          // Geçmiş bearer token'ları temizle
          try {
            // localStorage'dan token'ları temizle
            var keysToRemove = [];
            for (var i = 0; i < localStorage.length; i++) {
              var key = localStorage.key(i);
              if (key && (key.toLowerCase().includes('token') || 
                          key.toLowerCase().includes('auth') ||
                          key.toLowerCase().includes('bearer'))) {
                keysToRemove.push(key);
              }
            }
            keysToRemove.forEach(function(key) {
              localStorage.removeItem(key);
            });
            
            // sessionStorage'dan token'ları temizle
            var sessionKeysToRemove = [];
            for (var i = 0; i < sessionStorage.length; i++) {
              var key = sessionStorage.key(i);
              if (key && (key.toLowerCase().includes('token') || 
                          key.toLowerCase().includes('auth') ||
                          key.toLowerCase().includes('bearer'))) {
                sessionKeysToRemove.push(key);
              }
            }
            sessionKeysToRemove.forEach(function(key) {
              sessionStorage.removeItem(key);
            });
            
            // Cookie'lerden token'ları temizle
            document.cookie.split(";").forEach(function(cookie) {
              var eqPos = cookie.indexOf("=");
              var name = eqPos > -1 ? cookie.substr(0, eqPos).trim() : cookie.trim();
              if (name && (name.toLowerCase().includes('token') || 
                          name.toLowerCase().includes('auth') ||
                          name.toLowerCase().includes('bearer'))) {
                document.cookie = name + "=;expires=Thu, 01 Jan 1970 00:00:00 GMT;path=/";
                document.cookie = name + "=;expires=Thu, 01 Jan 1970 00:00:00 GMT;path=/;domain=" + window.location.hostname;
              }
            });
          } catch (e) {
            console.log('Token temizleme hatası:', e);
          }
          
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
          
          // Bearer token'ı global değişkene kaydet
          var bearerToken = '$token';
          window.__BEARER_TOKEN__ = bearerToken;
          
          // Fetch API'yi override ederek cache kontrolü ve Authorization header ekleme
          if (window.fetch) {
            const originalFetch = window.fetch;
            window.fetch = function(...args) {
              if (args[1]) {
                args[1].cache = args[1].cache || 'no-store';
                args[1].headers = args[1].headers || {};
                args[1].headers['Cache-Control'] = 'no-cache, no-store, must-revalidate';
                args[1].headers['Pragma'] = 'no-cache';
                // Bearer token ekle - HER ZAMAN ekle (override eder)
                if (bearerToken) {
                  args[1].headers['Authorization'] = 'Bearer ' + bearerToken;
                }
              } else {
                args[1] = {
                  cache: 'no-store',
                  headers: {
                    'Cache-Control': 'no-cache, no-store, must-revalidate',
                    'Pragma': 'no-cache'
                  }
                };
                if (bearerToken) {
                  args[1].headers['Authorization'] = 'Bearer ' + bearerToken;
                }
              }
              return originalFetch.apply(this, args);
            };
          }
          
          // XMLHttpRequest'i override ederek cache kontrolü ve Authorization header ekleme
          if (window.XMLHttpRequest) {
            const originalOpen = XMLHttpRequest.prototype.open;
            const originalSetRequestHeader = XMLHttpRequest.prototype.setRequestHeader;
            
            XMLHttpRequest.prototype.open = function(method, url, ...rest) {
              var result = originalOpen.apply(this, [method, url, ...rest]);
              // Bearer token'ı HER ZAMAN ekle
              if (bearerToken) {
                try {
                  this.setRequestHeader('Authorization', 'Bearer ' + bearerToken);
                } catch (e) {
                  // Header zaten ayarlanmış olabilir, tekrar dene
                  setTimeout(function() {
                    try {
                      this.setRequestHeader('Authorization', 'Bearer ' + bearerToken);
                    } catch (e2) {}
                  }.bind(this), 0);
                }
              }
              this.setRequestHeader('Cache-Control', 'no-cache, no-store, must-revalidate');
              this.setRequestHeader('Pragma', 'no-cache');
              return result;
            };
            
            // setRequestHeader'i de override et - Authorization header'ını koru
            XMLHttpRequest.prototype.setRequestHeader = function(name, value) {
              if (name.toLowerCase() === 'authorization' && bearerToken && !value.toLowerCase().includes('bearer ' + bearerToken.toLowerCase())) {
                // Eğer farklı bir authorization header set edilmeye çalışılıyorsa, bizim token'ımızı kullan
                value = 'Bearer ' + bearerToken;
              }
              return originalSetRequestHeader.apply(this, [name, value]);
            };
          }
          
          // Axios gibi kütüphaneler için de override (eğer varsa)
          if (window.axios) {
            const originalAxiosRequest = window.axios.Axios.prototype.request;
            window.axios.Axios.prototype.request = function(config) {
              config = config || {};
              config.headers = config.headers || {};
              if (bearerToken) {
                config.headers['Authorization'] = 'Bearer ' + bearerToken;
              }
              return originalAxiosRequest.apply(this, [config]);
            };
          }
          
          // jQuery AJAX için override (eğer varsa)
          if (window.jQuery && window.jQuery.ajaxSetup) {
            window.jQuery.ajaxSetup({
              beforeSend: function(xhr) {
                if (bearerToken) {
                  xhr.setRequestHeader('Authorization', 'Bearer ' + bearerToken);
                }
              }
            });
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
              // Mevcut URL'yi al
              final current = _currentUrl.isNotEmpty ? _currentUrl : widget.url;
              _loadUrlWithCacheHeaders(current);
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
                final current = _currentUrl.isNotEmpty ? _currentUrl : widget.url;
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
