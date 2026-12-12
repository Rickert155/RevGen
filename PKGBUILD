# Maintainer: Rickert155 <maksim@webcadev.ru>
pkgname=revgen
pkgver=1.0.0
pkgrel=1
pkgdesc="Reverse Shell Generator (RevGen) - Generate reverse shells for pentesting"
arch=('x86_64')
url="https://github.com/Rickert155/RevGen"
license=('WTFPL')
depends=('python' 'python-pip')
makedepends=('git')
source=("git+https://github.com/Rickert155/RevGen.git")
sha256sums=('SKIP')

prepare() {
    cd "$srcdir/RevGen"
    chmod +x revgen.py
}

build() {
    cd "$srcdir/RevGen"
    python -m py_compile revgen.py
}

package() {
    cd "$srcdir/RevGen"

    # Установка скрипта в /usr/bin
    install -Dm755 revgen.py "$pkgdir/usr/bin/revgen"

    # Установка лицензии
    install -Dm644 LICENSE "$pkgdir/usr/share/licenses/$pkgname/LICENSE"

    # Установка документации
    install -Dm644 README.md "$pkgdir/usr/share/doc/$pkgname/README.md"
}

