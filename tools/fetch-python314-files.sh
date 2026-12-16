#!/bin/bash
# Download Python 3.14 installers and modules, GLPI Agent, TightVNC, cwRsync, libcurl, UrBackup, and OpenSSH.
# Usage: ./fetch-python314-files.sh [output_directory] (default: ./downloads)
# Prerequisites: curl and python3 with pip.
set -euo pipefail

OUT="${1:-downloads}"
mkdir -p "$OUT/win/downloads/python_modules"
mkdir -p "$OUT/mac/downloads/python_modules"
mkdir -p "$OUT/lin/downloads"
REQ="$(mktemp)"
PART=""
trap 'rm -f "$REQ"; if [ -n "$PART" ]; then rm -f "$PART"; fi' EXIT

verify_sha256() {
    python3 - "$1" "$2" <<'PY'
import hashlib
import sys

digest = hashlib.sha256()
with open(sys.argv[1], "rb") as source:
    for chunk in iter(lambda: source.read(1024 * 1024), b""):
        digest.update(chunk)
if digest.hexdigest() != sys.argv[2]:
    raise SystemExit("Incorrect SHA-256 for " + sys.argv[1])
PY
}

fetch_file() {
    local url="$1" path="$2" sha="$3"
    if [ -f "$path" ] && verify_sha256 "$path" "$sha"; then
        return
    fi
    PART="$path.part"
    curl -fsSL --retry 3 -o "$PART" "$url"
    verify_sha256 "$PART" "$sha"
    mv -f "$PART" "$path"
    PART=""
}

download_wheels() {
    local target="$1"
    local dest_path="$2"
    cat > "$REQ" <<'COMMON'
aiodns @ https://files.pythonhosted.org/packages/7f/70/72e4ab117425ccdc4d10bd523a94c1baa051a15586057d64a4c6888f9e3f/aiodns-4.0.4-py3-none-any.whl --hash=sha256:c24dd605bac70a1676ce503f967a98483ff163507198557d8e9db16267e6cfd2
certifi @ https://files.pythonhosted.org/packages/6d/39/5eec3296860b94ac20bb8ed807725b88f6adfab3f343df592afd975f5f86/certifi-2026.11.20-py3-none-any.whl --hash=sha256:7422df25243767b9877031a2248cb14d09ddac9beee846f4cef3d5c9191d488f
chardet @ https://files.pythonhosted.org/packages/cc/75/88a3eb36264375ff951bd2f9397c409727ab6aa6a18e1bd933851571d421/chardet-7.7.0-py3-none-any.whl --hash=sha256:11cf9b719ea3675a2a7d8a3071bbe4d7ea24b26bfe39a51588d515ddd05cacad
croniter @ https://files.pythonhosted.org/packages/4c/89/10f9987ebdef47dbe9db94e9c00dcbd91a6ff1aa46ad58bee5b50fa454c9/croniter-7.0.0-py3-none-any.whl --hash=sha256:92090bce3cef195a037a46b78430c4cdd6250e90671d9d7dcd9e486147daaca4
ecdsa @ https://files.pythonhosted.org/packages/51/79/119091c98e2bf49e24ed9f3ae69f816d715d2904aefa6a2baa039a2ba0b0/ecdsa-0.19.2-py2.py3-none-any.whl --hash=sha256:840f5dc5e375c68f36c1a7a5b9caad28f95daa65185c9253c0c08dd952bb7399
idna @ https://files.pythonhosted.org/packages/30/a7/caf58945e4b58d65a2e1600a58874c054186ed409c4ea39de423a0862dcb/idna-3.22-py3-none-any.whl --hash=sha256:31a31af1332d71003834bba75d6ace36b5c68932a27e803d745d3fb0e78988e4
invoke @ https://files.pythonhosted.org/packages/5a/de/bbc12563bbf979618d17625a4e753ff7a078523e28d870d3626daa97261a/invoke-3.0.3-py3-none-any.whl --hash=sha256:f11327165e5cbb89b2ad1d88d3292b5113332c43b8553b494da435d6ec6f5053
netaddr @ https://files.pythonhosted.org/packages/12/cc/f4fe2c7ce68b92cbf5b2d379ca366e1edae38cccaad00f69f529b460c3ef/netaddr-1.3.0-py3-none-any.whl --hash=sha256:c2c6a8ebe5554ce33b7d5b3a306b71bbb373e000bbbf2350dd5213cc56e3dbbe
packaging @ https://files.pythonhosted.org/packages/ba/7b/5504f91c9c2733f693d7759e50ede5d27119d4da7e5836c46d3b5ff81d56/packaging-26.4-py3-none-any.whl --hash=sha256:81383611a09c1bc0b08b76e0fd5829d7c6824c65b27a6aee339da133f4233ea2
paramiko @ https://files.pythonhosted.org/packages/13/45/fa0e8d70cb25d2dae06bc238e580a84834f6ca53a4e2408cccc19a78db7b/paramiko-5.1.0-py3-none-any.whl --hash=sha256:d9fe6d67a9d0bbf3eb85b051d26ab850b678c02d060f32915b944e5ca6d0d9e1
pathlib @ https://files.pythonhosted.org/packages/78/f9/690a8600b93c332de3ab4a344a4ac34f00c8f104917061f779db6a918ed6/pathlib-1.0.1-py3-none-any.whl --hash=sha256:f35f95ab8b0f59e6d354090350b44a80a80635d22efdedfa84c7ad1cf0a74147
pyasn1 @ https://files.pythonhosted.org/packages/19/1f/3eefd5c84c35cae44549ce1c7f7e58f7945b34f5a6bce07a135438522073/pyasn1-0.6.5-py3-none-any.whl --hash=sha256:4017b0fce125096b8573b39c989fdb1a4b19cf761e683398184550fea0e66587
pyasn1-modules @ https://files.pythonhosted.org/packages/47/8d/d529b5d697919ba8c11ad626e835d4039be708a35b0d22de83a269a6682c/pyasn1_modules-0.4.2-py3-none-any.whl --hash=sha256:29253a9207ce32b64c3ac6600edc75368f98473906e8fd1043bd6b5b1de2c14a
pycparser @ https://files.pythonhosted.org/packages/b6/ae/315bbeee126a769cbde43cf4908acb4b40408d8bf8bbf334dd7368d8dadf/pycparser-3.12-py3-none-any.whl --hash=sha256:a076f3f489b39b43ed13563a1dafe42447445bec2e294154ec5c57fcdda4c85e
python-dateutil @ https://files.pythonhosted.org/packages/2f/a9/52b89563d154433d79b51ed1eb4842bf7334cb2696891a7fe135618853d7/python_dateutil-4.0.0-py3-none-any.whl --hash=sha256:a5e246f79eb80475e691bf93862cead98decd8a498cf53ba0516fcdc0f50dc1c
requests @ https://files.pythonhosted.org/packages/a0/f4/c67b0b3f1b9245e8d266f0f112c500d50e5b4e83cb6f3b71b6528104182a/requests-2.34.2-py3-none-any.whl --hash=sha256:2a0d60c172f83ac6ab31e4554906c0f3b3588d37b5cb939b1c061f4907e278e0
semantic-version @ https://files.pythonhosted.org/packages/6a/23/8146aad7d88f4fcb3a6218f41a60f6c2d4e3a72de72da1825dc7c8f7877c/semantic_version-2.10.0-py2.py3-none-any.whl --hash=sha256:de78a3b8e0feda74cabc54aab2da702113e33ac9d9eb9d2389bcf1f58b7d9177
setuptools @ https://files.pythonhosted.org/packages/ef/55/6dc6d6bb953bdfc52519a0059592c52b6e3b8ad51cf8256dffceb55b0610/setuptools-84.2.1-py3-none-any.whl --hash=sha256:ca140b45d5325a9478f880e351484f62fef15f336462e449ca0c03c873d589c2
setuptools-rust @ https://files.pythonhosted.org/packages/46/bc/5f817f9dda733e4d6d99e7890fdb9027779ec04e4f6581e0dc1d3a04b139/setuptools_rust-1.14.0-py3-none-any.whl --hash=sha256:b5b593a58a716797b097e4a6097d1d202170327e38697721e2a335c826cbea51
setuptools-scm @ https://files.pythonhosted.org/packages/da/f5/54538a1f17ea753c42b0928dc2e62986d463f8c393340b9a1e602f2d4dd9/setuptools_scm-10.3.4-py3-none-any.whl --hash=sha256:82f34c3e3084fc2b57d397200637cc13f2338004052d2fee47baa5f0e902464e
six @ https://files.pythonhosted.org/packages/b7/ce/149a00dd41f10bc29e5921b496af8b574d8413afcd5e30dfa0ed46c2cc5e/six-1.17.0-py2.py3-none-any.whl --hash=sha256:4721f391ed90541fddacab5acf947aa0d3dc7d27b2e1e8eda2be8970586c3274
typing-extensions @ https://files.pythonhosted.org/packages/49/d3/b8441a820a491ddfc024b0b0cf0393375b75ea13866d9c66727e54c2fc80/typing_extensions-4.16.0-py3-none-any.whl --hash=sha256:481caa481374e813c1b176ada14e97f1f67a4539ce9cfeb3f350d78d6370c2e8
tzdata @ https://files.pythonhosted.org/packages/0a/66/9a06c2227fedfd4919f0eaaa8b94377d9730882a7e4f95823c9a331ab5e1/tzdata-2026.6-py2.py3-none-any.whl --hash=sha256:0a10eec6e13ef16b627fabed9a5f2ba61a62b1c67f327305f4e7e412a70b4aec
urllib3 @ https://files.pythonhosted.org/packages/92/9d/c4e665119135114480843e7ab388fa94d8480650450e6f8e26b70d323a4c/urllib3-2.8.0-py3-none-any.whl --hash=sha256:0cf3cae568d36aa9576b28dfb35f11328f1cb974ca7647d9475ebb86c75ac6e3
vcs-versioning @ https://files.pythonhosted.org/packages/73/1d/ad4064bf12f4503bf61e65d74c93c523672776d25ee0a06aaf42ae09ef3f/vcs_versioning-2.6.0-py3-none-any.whl --hash=sha256:f8bebd1302ebc12e67ceb30fc7dd698ec969414b6fa43b30c3f14ac9b1e72c41
wheel @ https://files.pythonhosted.org/packages/2e/29/69cfbb602cd91690c55d38ba9fe53e6a7e76a6fa647bf38f19c138d25449/wheel-0.48.0-py3-none-any.whl --hash=sha256:3217dcc807155e45db462d7ef2431f5ddda0d7273b700d05a67b271ceb1287ab
COMMON

    case "$target" in
        win_amd64|win_arm64)
            cat >> "$REQ" <<'WINDOWS'
aiofiles @ https://files.pythonhosted.org/packages/bc/8a/340a1555ae33d7354dbca4faa54948d76d89a27ceef032c8c3bc661d003e/aiofiles-25.1.0-py3-none-any.whl --hash=sha256:abe311e527c862958650f9438e859c1fa7568a141b22abcd015e120e86a85695
annotated-types @ https://files.pythonhosted.org/packages/99/91/8acff4f5e50511b911bbccb72b8628a49c68ce14148cd9f6431094859a90/annotated_types-0.8.0-py3-none-any.whl --hash=sha256:f072f4d804ea359e4eaf198b1af7a8b0943881a87f31bb764f8bf219bb9419e0
comtypes @ https://files.pythonhosted.org/packages/89/dc/818b43a6766800973e1611aeaff55e20cb38e36f3c499db1795838675f44/comtypes-1.5.0-py3-none-any.whl --hash=sha256:c648ed3b243b1eb3b7cb893a873d1b35104ca1c8922061f4b1efafeb255bacb5
legacy-cgi @ https://files.pythonhosted.org/packages/8c/7e/e7394eeb49a41cc514b3eb49020223666cbf40d86f5721c2f07871e6d84a/legacy_cgi-2.6.4-py3-none-any.whl --hash=sha256:7e235ce58bf1e25d1fc9b2d299015e4e2cd37305eccafec1e6bac3fc04b878cd
ply @ https://files.pythonhosted.org/packages/a3/58/35da89ee790598a0700ea49b2a66594140f44dec458c07e8e3d4979137fc/ply-3.11-py2.py3-none-any.whl --hash=sha256:096f9b8350b65ebd2fd1346b12452efe5b9607f7482813ffca50c22722a807ce
pydantic @ https://files.pythonhosted.org/packages/8a/8c/824a686c4ba815ddb0722f9e66272088bccd4e1ae1d2f7015375e4a4fc7f/pydantic-2.14.4-py3-none-any.whl --hash=sha256:653a2ad9f6d8858529c77c72717d0ea991d6c6837fe683246b2f4b2bbfc3fadc
pyparsing @ https://files.pythonhosted.org/packages/38/bb/d215ee7c73b61497b28a5503f9f53523f294fcc936762b7caf90e0c1c2b5/pyparsing-3.3.3-py3-none-any.whl --hash=sha256:ece8c00a69cf01b45d0b1dedabb469c90d8caf996d4fda40f147627a122849a4
pypiwin32 @ https://files.pythonhosted.org/packages/d0/1b/2f292bbd742e369a100c91faa0483172cd91a1a422a6692055ac920946c5/pypiwin32-223-py3-none-any.whl --hash=sha256:67adf399debc1d5d14dffc1ab5acacb800da569754fafdc576b2a039485aa775
pytz @ https://files.pythonhosted.org/packages/b6/25/564f3fc5b70c1398d706c51f2b1470d0ea0b1b2f96fee67877b6f5bdf3b6/pytz-2026.6-py2.py3-none-any.whl --hash=sha256:7fed3fee8fd6bd4a2b7b75a8d56021d0624127bf69bd5691f115db929ac570b3
repoze-lru @ https://files.pythonhosted.org/packages/6f/a1/cc0848069e3937651582c74db0fdddda96f853060a25617754a264913afe/repoze_lru-0.8-py3-none-any.whl --hash=sha256:979a30d2e567e31f292009ba4467aa444c89ee0da3e3013980c35f1fb4f19d99
routes @ https://files.pythonhosted.org/packages/9b/d4/d3c7d029de6287ff7bd048e628920d4336b4f8d82cfc00ff078bdbb212a3/Routes-2.5.1-py2.py3-none-any.whl --hash=sha256:fab5a042a3a87778eb271d053ca2723cadf43c95b471532a191a48539cb606ea
simplejson @ https://files.pythonhosted.org/packages/e7/d0/4e7cb7326ac0fd56d226e61a7a4cdf98b071aded443cfcd730c19f357650/simplejson-4.3.0-py3-none-any.whl --hash=sha256:48d5d79d723300b49f18bbd88d786c0410cc58b869c121024a132e2e49f9cf35
sip @ https://files.pythonhosted.org/packages/e2/d9/6069bdd7be065166ce0b24f386b1f056a97aa39b4d4261fcd91ebe31f308/sip-6.17.3-py3-none-any.whl --hash=sha256:6a29643f93415c21c6175c7fda86034fdc215736bea283eea3dc732eb036efe4
toml @ https://files.pythonhosted.org/packages/44/6f/7120676b6d73228c96e17f1f794d8ab046fc910d781c8d151120c3f1569e/toml-0.10.2-py2.py3-none-any.whl --hash=sha256:806143ae5bfb6a3c6e736a764057db0e6a0e05e338b5630894a5f779cabb4f9b
typing-inspection @ https://files.pythonhosted.org/packages/de/0c/ea2544850a7c135e15033a5c7a8e7211136184b7ae63e2239d557c2b3019/typing_inspection-0.4.5-py3-none-any.whl --hash=sha256:bc210535442b39e1bf2805e0c7a17dfd6a4ace760c84c7f7d16245d23a6b1c39
webob @ https://files.pythonhosted.org/packages/c1/71/370a65bc7726a1cbf478445c898c7affe907aa42e2e9e5bb38319db74115/webob-1.8.11-py2.py3-none-any.whl --hash=sha256:4addd1d38d6a7fbe0eda22d45f25a40d74c8b290f3a99c0ac3d4023cf21f2da2
wmi @ https://files.pythonhosted.org/packages/ee/b9/a80d1ed4d115dac8e2ac08d16af046a77ab58e3d186e22395bf2add24090/WMI-1.5.1-py2.py3-none-any.whl --hash=sha256:1d6b085e5c445141c475476000b661f60fff1aaa19f76bf82b7abb92e0ff4942
WINDOWS
            ;;
    esac

    case "$target" in
        win_amd64)
            cat >> "$REQ" <<'AMD64'
bcrypt @ https://files.pythonhosted.org/packages/81/51/1bdc534261dcf82057a9918077542e1ada017df96edaa68ae265f57092a6/bcrypt-5.1.0-cp39-abi3-win_amd64.whl --hash=sha256:d9e79c79748f58817e1b74dcf9b6d838b6079e4b6a5065bb8a2dd8dcc4e62629
cffi @ https://files.pythonhosted.org/packages/a7/06/1c3e01e3ba14c39f6d10bfbac52753b7e22259e38088e5cfe1d704918690/cffi-2.1.1-cp314-cp314-win_amd64.whl --hash=sha256:3222ba5d678f80a030e6afbcc33dc1ae5cb45facabb61cee2c7016b8432fde48
charset-normalizer @ https://files.pythonhosted.org/packages/a0/4e/0d31216be12c3146dd282b043957805d4dda8806cd7b99c90273d251f0f2/charset_normalizer-3.5.3-cp314-cp314-win_amd64.whl --hash=sha256:b66a0e045cf859d7418f26a554509b65f21ebb6d90a95152460781939e8264f4
cryptography @ https://files.pythonhosted.org/packages/18/83/bf4889a36372945397435ab22b9129de03c8c3c6ae5f511fdb160e97797f/cryptography-51.0.1-cp311-abi3-win_amd64.whl --hash=sha256:4cff43c6fde29acf0466adca952a9be5832e08fc4486d2e2bc500578b15c4854
lmdb @ https://files.pythonhosted.org/packages/f2/d3/f45b08dfa48415b98482c5f98b21c46a60f6d76796cb14659533686fec4c/lmdb-3.0.0-cp314-cp314-win_amd64.whl --hash=sha256:d34876ba920b8f2c7b30af2cd8de94133070242fa0b42dfbd26d508044681220
lxml @ https://files.pythonhosted.org/packages/48/35/d901dff630dee146b0c3efeb4d1038c46bb30654bcb021d6f0f797bb4acc/lxml-6.2.1-cp314-cp314-win_amd64.whl --hash=sha256:4507e3c6e0586c7d26aae76afe0c397a438f428ec8b9924ed60b2a482b6c24c7
netifaces-plus @ https://files.pythonhosted.org/packages/9e/bf/c8a8d4e38ad59d88d116aa651a27e1c3ab92c72aa36f28e30d3b4646cbaf/netifaces_plus-0.12.5-cp314-cp314-win_amd64.whl --hash=sha256:2c4ab6ce371c8e575d9504b0b6d75ab094f6fb4a9f649ff46185250d6c2daf62
pillow @ https://files.pythonhosted.org/packages/50/e2/7ad17747517e4c813dca78257d6bb593466f8231baf1384bc98d92745edb/pillow-13.0.0-cp314-cp314-win_amd64.whl --hash=sha256:f7cbb7a64e7ec664775195e4f81923bc8a93d9451b963f844e59118f63147a7a
psutil @ https://files.pythonhosted.org/packages/b4/90/e2159492b5426be0c1fef7acba807a03511f97c5f86b3caeda6ad92351a7/psutil-7.2.2-cp37-abi3-win_amd64.whl --hash=sha256:eb7e81434c8d223ec4a219b5fc1c47d0417b12be7ea866e24fb5ad6e84b3d988
pycares @ https://files.pythonhosted.org/packages/e9/ab/67d56d9681785cbaa49e7676bbb12a373b1382440d7eb3441d6517cb1e94/pycares-5.2.1-cp314-cp314-win_amd64.whl --hash=sha256:4a465e7e87bfdeb12cbb3d3a2def6311be728a61929a961162264d308ff8f8fc
pycryptodome @ https://files.pythonhosted.org/packages/10/c5/2b3a1b6a9ca5578903f78a51bae4f2e7bd23f9c3bd2670cecb3f88bea841/pycryptodome-4.8.0-cp39-abi3-win_amd64.whl --hash=sha256:c8898b32d09d64b8101f02092f398e4754436a979c3d2a7897cfa8af2bccf008
pycurl @ https://files.pythonhosted.org/packages/e2/28/18618c0cde022846a8a51dbc2bff8eaea8602b20b53c178c80d19667c8a7/pycurl-7.49.1-cp314-cp314-win_amd64.whl --hash=sha256:ca4f5d6322c935d0c74b9c2c2583c1be4f6a05a6315223167ed4e274a2209c22
pydantic-core @ https://files.pythonhosted.org/packages/bd/da/feb489c6252364355d1f314a284a542cd6788cebe83f9507d4af81c95f4a/pydantic_core-2.50.5-cp314-cp314-win_amd64.whl --hash=sha256:887424ba7c2145e97f131bc2cc73383a8c464d7bcd56eb98bbd941afb6868b95
pynacl @ https://files.pythonhosted.org/packages/41/ad/334600e8cacc7d86587fe5f565480fde569dfb487389c8e1be56ac21d8ac/pynacl-1.6.2-cp38-abi3-win_amd64.whl --hash=sha256:62985f233210dee6548c223301b6c25440852e13d59a8b81490203c3227c5ba0
pyqt6 @ https://files.pythonhosted.org/packages/22/a2/9b45fd134614f76ea9ba37dded8e57360a6a8d73407bff6a93bc214aed01/pyqt6-6.12.1-cp310-abi3-win_amd64.whl --hash=sha256:91c3a6a520f3e35e022bb7e05a6bf7d47d5b25eb0f0d6ca9c734c18d12d470ff
pyqt6-qt6 @ https://files.pythonhosted.org/packages/28/c6/26fd9524059e71a2ae89c5c8bd7e8f2358e49641b0273471e3f9ad13f902/pyqt6_qt6-6.12.1-py3-none-win_amd64.whl --hash=sha256:1ab5f90b863cbc074f8f097a9ddf8bfff7efa6a3048e4bb59bb94fc904a5ac91
pyqt6-sip @ https://files.pythonhosted.org/packages/29/5c/bd1a36a72c0d217ef67edc571c07ea83d9de6ad765d711530ebfca3ceec8/pyqt6_sip-13.13.1-cp314-cp314-win_amd64.whl --hash=sha256:f2f18b1410676b6a7651862ce99d17ba56b7c113fdbae2c231b395d69f0224d3
pywin32 @ https://files.pythonhosted.org/packages/21/82/3bf86d2e2808902013132e1ce905a7da0da53790f3836c64bf44d55e24f3/pywin32-312-cp314-cp314-win_amd64.whl --hash=sha256:a4dd3a848290ef724347b19f301045831d8e802fa4464f491b98b1e0a081432e
pyyaml @ https://files.pythonhosted.org/packages/b4/b5/e5cf6ca786f8a5b9bd91e01fe8f2113300bc5628fcfdd3ca02d271970824/pyyaml-6.0.4-cp314-cp314-win_amd64.whl --hash=sha256:1d2f08c122727c86f8303bb1dd45159ca1de1f2d68798e671ec46974e321008e
websockets @ https://files.pythonhosted.org/packages/6d/85/2496a24de80c215b55a15f037bc368a2ed0ce7ecb1e909039ff4e76395de/websockets-17.4-cp314-cp314-win_amd64.whl --hash=sha256:70293c25d79d1f084fdd665894481547575e429d2a75e8d72caec2f6b6b07af8
AMD64
            python3 -m pip download --no-deps --require-hashes -r "$REQ" \
                --only-binary=:all: --platform win_amd64 --python-version 3.14 \
                --implementation cp --abi cp314 --abi none -d "$dest_path/python_modules"
            ;;
        win_arm64)
            cat >> "$REQ" <<'ARM64'
bcrypt @ https://files.pythonhosted.org/packages/30/95/1a33824208dd0d26b8bb885caac285dcbcc5a09490634118e54c0e8bc012/bcrypt-5.1.0-cp39-abi3-win_arm64.whl --hash=sha256:2c192e4c1e740bd145e2bdec244ea1dfba243405c361abcfd7eaf15b2442f226
cffi @ https://files.pythonhosted.org/packages/87/5b/da4e39efe18eeb89cf580ea9cfc66b6a7c3eadb808fc0cc1d3a295cb5a5d/cffi-2.1.1-cp314-cp314-win_arm64.whl --hash=sha256:ab36d55f9ed2d067327667c2fea18dda018eb628dd6347aa01dda6cf1f5d3836
charset-normalizer @ https://files.pythonhosted.org/packages/68/5c/8c8f2202314b8918d51146ab2337af9721c9e7c74867c86f625556f657b9/charset_normalizer-3.5.3-cp314-cp314-win_arm64.whl --hash=sha256:b8fc4fe56992b089d6177021fe6db641321bb2bc2fc7a1abf815c29a80ca2137
cryptography @ https://files.pythonhosted.org/packages/ce/fd/4eb773148aec8a4e7e862561cc48782bdc9885f28b70315c6ed49e532f9c/cryptography-51.0.1-cp311-abi3-win_arm64.whl --hash=sha256:4f5bfcf5736c4ab02a0fe25ae0fd1f9fc4153632e52bbe4a6f61a2cdd89d8ebe
lmdb @ https://files.pythonhosted.org/packages/9a/ca/7b9329a2129b4ceec5210686d49338a1388b82befc8a1c63b152dcd6b4d7/lmdb-3.0.0-cp314-cp314-win_arm64.whl --hash=sha256:9feccf2fe5d7826dd745618350f58f675093093da7187b976c2fa6942a23297a
lxml @ https://files.pythonhosted.org/packages/6d/91/f4659a1a046912970278fb6d3ca4406c0679c7e5b2a8f2e0f508e42dce6c/lxml-6.2.1-cp314-cp314-win_arm64.whl --hash=sha256:a7c3045e758e57f9a454bfeb3ac74245749f5c95c108442c0825321fdaae56d9
netifaces-plus @ https://files.pythonhosted.org/packages/a9/31/0d0bac0624a77e094d37d9ff4a39fe1792f9195a6943250d120b147aa33d/netifaces_plus-0.12.5-cp314-cp314-win_arm64.whl --hash=sha256:973cf35ba5c8303ea42458adfa05fd6a55234df844f4c851cc1fca9a77106ca1
pillow @ https://files.pythonhosted.org/packages/41/9f/e5b51f2ce8ef4563215334035403ce61a244f93a2e65c24a940131618f87/pillow-13.0.0-cp314-cp314-win_arm64.whl --hash=sha256:a6aaa7871aebca081eb5c45f83e845bbd9712ae99fa9286dbfdcee835e63f4b4
psutil @ https://files.pythonhosted.org/packages/8c/c7/7bb2e321574b10df20cbde462a94e2b71d05f9bbda251ef27d104668306a/psutil-7.2.2-cp37-abi3-win_arm64.whl --hash=sha256:8c233660f575a5a89e6d4cb65d9f938126312bca76d8fe087b947b3a1aaac9ee
pycares @ https://files.pythonhosted.org/packages/8e/53/e584d4c05f63473e929d6774254e2e7b5529a01aa9625bb8603760da0623/pycares-5.2.1-cp314-cp314-win_arm64.whl --hash=sha256:3db315688e0042b47c97a0752adebbd2e31799f51c6da034c34a5a1b8e2d52a3
pycryptodome @ https://files.pythonhosted.org/packages/b9/f9/c5643f1d114bc73384d635d109e1cb7575e76de1d5977f9111edf0748883/pycryptodome-4.8.0-cp39-abi3-win_arm64.whl --hash=sha256:d70ce02728ff4d165cd14e4726a18268fcbd1418773042deac81305d574708a7
pycurl @ https://files.pythonhosted.org/packages/5e/29/8fae2983ff13a71f1bff650e2d7b557108212cbd7d13219eb1c47446f7ba/pycurl-7.49.1-cp314-cp314-win_arm64.whl --hash=sha256:31997a8319aa31bbe297c463e833bba1b8a23cf40086cb5f59f357d71ec00720
pydantic-core @ https://files.pythonhosted.org/packages/cd/81/a3bc7bee867be70ec58b3ef3d84e88420fc2d6fd52a8830a3f3a75f0891e/pydantic_core-2.50.5-cp314-cp314-win_arm64.whl --hash=sha256:e7dd59f498ef42077f22db607571249db41997227018cb84644ba0059f8b5719
pynacl @ https://files.pythonhosted.org/packages/29/7d/5945b5af29534641820d3bd7b00962abbbdfee84ec7e19f0d5b3175f9a31/pynacl-1.6.2-cp38-abi3-win_arm64.whl --hash=sha256:834a43af110f743a754448463e8fd61259cd4ab5bbedcf70f9dabad1d28a394c
pyqt6 @ https://files.pythonhosted.org/packages/01/7a/c7580ca2d2c49753e1f48dab77d4360859e45e8b64e90b6a3c3c2509b241/pyqt6-6.12.1-cp310-abi3-win_arm64.whl --hash=sha256:86f77dcb30882014fce9fe0912d9d7aed7f20f17b957b7c5fb0ee67410e89870
pyqt6-qt6 @ https://files.pythonhosted.org/packages/96/93/1b8932e71642fb37b018644c1af52af61e2b02ea980e03a658c48e3344fe/pyqt6_qt6-6.12.1-py3-none-win_arm64.whl --hash=sha256:2a5fcffb71a07cb434485004fd7ad83e76766de08142cc30802f9fd386f00ecb
pyqt6-sip @ https://files.pythonhosted.org/packages/7a/1f/8dc9b29d7e768a87ce0f1ee65d8706a57d39427005e5290f0a23d7b4f701/pyqt6_sip-13.13.1-cp314-cp314-win_arm64.whl --hash=sha256:e52f87f5417b0a335e6f7f8921e3611632868f956267830150b0e467674867a6
pywin32 @ https://files.pythonhosted.org/packages/a4/0e/73f6d6800b4f27655abd9e9f6aaeaefcddb2b946e4674efa2bab184a7f7b/pywin32-312-cp314-cp314-win_arm64.whl --hash=sha256:9fce94568364e0155e6dfb781ac5d95903be8baf28670632beab1b523f300daa
pyyaml @ https://files.pythonhosted.org/packages/75/9c/d78ce9adda3f7db933f73bb2b17ede76f5786fff747a2b73f6e8a6b7bab5/pyyaml-6.0.4-cp314-cp314-win_arm64.whl --hash=sha256:33506a2620f0e7c49858f09cb44e99f144878d03af3d9c10aa136e9a1d103bcd
websockets @ https://files.pythonhosted.org/packages/eb/27/9db924cb0dbf22eade78d98fbae77790f9bf6bc729e6ab29aef9d68e4156/websockets-17.4-py3-none-any.whl --hash=sha256:c6bd2c9781915592b209160d0f017d4c7c82ad53075e6b0c24d2a89299e7f9e9
ARM64
            python3 -m pip download --no-deps --require-hashes -r "$REQ" \
                --only-binary=:all: --platform win_arm64 --python-version 3.14 \
                --implementation cp --abi cp314 --abi none -d "$dest_path/python_modules"
            ;;
        macos)
            cat >> "$REQ" <<'MACOS'
bcrypt @ https://files.pythonhosted.org/packages/15/b6/6936634945d9066fec2f1f1a2805899c8dd5f61181bc3502fcc4b1c019c9/bcrypt-5.1.0-cp39-abi3-macosx_11_0_arm64.whl --hash=sha256:124a9bdaad305f845432112ed085e97ade92e37903b3e6e2ed5588290034eec9
cffi @ https://files.pythonhosted.org/packages/b3/a9/9db617d05d7367c1ad0ab00b3aa6e6f9281edd689b4ee9ea0e5a84e89c97/cffi-2.1.1-cp314-cp314-macosx_11_0_arm64.whl --hash=sha256:661c298b4821edebead0c91edd2b00374d67ad7c5a1f7a91d4442633b79d6a72
charset-normalizer @ https://files.pythonhosted.org/packages/de/f4/8a4dd59b77e505ce3fbfd27bf3cafedf27ef946bfd6b4c074f0d4a705fc9/charset_normalizer-3.5.3-cp314-cp314-macosx_10_15_universal2.whl --hash=sha256:8231365b03b702b516aad35c9515694177ac31c9dc6240326f07308a4c45c708
configparser @ https://files.pythonhosted.org/packages/48/07/6e0660b7d5012a4ad4459da74135f6487d51de5c8e43a80a5bc603f195b2/configparser-7.3.0-py3-none-any.whl --hash=sha256:301444a02c87d115db7fb76eb8900cb5f79e1cb667c7e86537308dd822584a6a
cryptography @ https://files.pythonhosted.org/packages/49/7f/8e4e67c45d820ac683a7c99e0542f2f2a30cc7431f1233bda41669edbd29/cryptography-51.0.1-cp311-abi3-macosx_11_0_arm64.whl --hash=sha256:bd30acaa76c9f3a0037cb2a9250558bf207b98b9fc97dc1322654986f8a789c2
lmdb @ https://files.pythonhosted.org/packages/a6/56/82f4cb9a16329b61a465f093c0f0156e50490d2bb572cce79cd575dfc02a/lmdb-3.0.0-cp314-cp314-macosx_11_0_arm64.whl --hash=sha256:88004c2b4862e5ec67cec8a766d3955e0fd31a05400a521a6c86784988915e21
lxml @ https://files.pythonhosted.org/packages/c3/11/41063470d6151c5dd2c9d716f8b21f1502f4a73fc01f52dbbec46474fdeb/lxml-6.2.1-cp314-cp314-macosx_10_15_universal2.whl --hash=sha256:5358dd5661a33aaf60022f2a2367d9296a788f3f2e2560dbcdbefb6d88fefbd3
netifaces-plus @ https://files.pythonhosted.org/packages/d0/f5/b98f606a39a5a3425e4a14352c386de4174ac1b78cc07d9097119aa04e24/netifaces_plus-0.12.5-cp314-cp314-macosx_11_0_arm64.whl --hash=sha256:85285052dc35bcfc72f8eb0f9a32dbc4f7123dd202f7da1a24063508edb95112
pillow @ https://files.pythonhosted.org/packages/b5/f4/0bf6f1ac9ba7ee2ffe9914aeb410a1035a0c1a3c42f122388d7fc950bc4b/pillow-13.0.0-cp314-cp314-macosx_11_0_arm64.whl --hash=sha256:d9b0a2bee3f3e03e9f29057aedb807dbf1e1d96ee1b9d0f422d9db6c8583271d
psutil @ https://files.pythonhosted.org/packages/80/c4/f5af4c1ca8c1eeb2e92ccca14ce8effdeec651d5ab6053c589b074eda6e1/psutil-7.2.2-cp36-abi3-macosx_11_0_arm64.whl --hash=sha256:1a7b04c10f32cc88ab39cbf606e117fd74721c831c98a27dc04578deb0c16979
pycares @ https://files.pythonhosted.org/packages/88/6b/776fee25ad29e1a8661fd46c37be1f7c2eebca6708943db99208908f3df8/pycares-5.2.1-cp314-cp314-macosx_11_0_arm64.whl --hash=sha256:120520916b98c88c98e6deb870680f96bad7d94ce70bc31fd19db9478b211161
pycryptodome @ https://files.pythonhosted.org/packages/a2/9c/e8b7b7aa97730afd92d9c3e9c1d9bba6291a384b806c94765a1766532903/pycryptodome-4.8.0-cp39-abi3-macosx_10_9_universal2.whl --hash=sha256:01a99d36af12e6c60770f106cb949ac43bb5fbee65ba2ca2f7d94604406d210a
pycurl @ https://files.pythonhosted.org/packages/7f/d0/15ab0444779bdf00ed1ded26a017c5ec8118b89092dffcee2fdfbeffa117/pycurl-7.49.1-cp314-cp314-macosx_11_0_arm64.whl --hash=sha256:778b35d0d054b04ae3bfdacc450e9928dac65afc7bf732ea9d71319ea1fe7e8b
pynacl @ https://files.pythonhosted.org/packages/be/7b/4845bbf88e94586ec47a432da4e9107e3fc3ce37eb412b1398630a37f7dd/pynacl-1.6.2-cp38-abi3-macosx_10_10_universal2.whl --hash=sha256:c949ea47e4206af7c8f604b8278093b674f7c79ed0d4719cc836902bf4517465
pyopenssl @ https://files.pythonhosted.org/packages/7b/8e/39d2bdd0bf6fb2c454cecacfeeb593f38e3f082d6516d41de72f10b05f37/pyopenssl-26.5.1-py3-none-any.whl --hash=sha256:4bac4bdf7c4a8004318afbf6291b0a67da0ac5c83c70a277215cd7a846f5df1c
pyyaml @ https://files.pythonhosted.org/packages/71/40/de4380acb2bcc733f502a7c8562b08f741890741dcaa8a7f018c87acc060/pyyaml-6.0.4-cp314-cp314-macosx_11_0_arm64.whl --hash=sha256:7335809813ec838d9cd334b1744cda33deb141c9ef23a9c0df371c37980d3851
MACOS
            python3 -m pip download --no-deps --require-hashes -r "$REQ" \
                --only-binary=:all: --platform macosx_11_0_arm64 \
                --platform macosx_10_15_universal2 --python-version 3.14 \
                --implementation cp --abi cp314 --abi none -d "$dest_path/python_modules"
            ;;
    esac

    python3 - "$REQ" "$dest_path/python_modules" <<'PY'
import hashlib
import pathlib
import sys
from urllib.parse import unquote, urlsplit

requirements, directory = map(pathlib.Path, sys.argv[1:])
for line in requirements.read_text().splitlines():
    if not line.strip():
        continue
    _, _, url, hash_option = line.split()
    filename = unquote(urlsplit(url).path.rsplit("/", 1)[-1])
    if not hash_option.startswith("--hash=sha256:"):
        raise SystemExit("Invalid hash in requirement: " + line)
    expected = hash_option.split(":", 1)[1]
    path = directory / filename
    digest = hashlib.sha256()
    with path.open("rb") as source:
        for chunk in iter(lambda: source.read(1024 * 1024), b""):
            digest.update(chunk)
    if digest.hexdigest() != expected:
        raise SystemExit("Incorrect SHA-256 for " + str(path))
PY
}

fetch_file "https://github.com/PowerShell/Win32-OpenSSH/releases/download/10.4.0.0p1-Preview/OpenSSH-Win64-v10.4.0.0.msi" \
    "$OUT/win/downloads/OpenSSH-Win64-v10.4.0.0.msi" 788d8643464a01eb63640a2fd746f9ed23d106b5a901a35f88dc8cd40e446ac9
fetch_file "https://github.com/PowerShell/Win32-OpenSSH/releases/download/10.4.0.0p1-Preview/OpenSSH-ARM64-v10.4.0.0.msi" \
    "$OUT/win/downloads/OpenSSH-ARM64-v10.4.0.0.msi" 75fa139d8975eedb706d9180f454e2148af09d417692825f383fe00610b00e21

fetch_file "https://hndl.urbackup.org/Client/2.5.26/UrBackup%20Client%202.5.26.exe" \
    "$OUT/win/downloads/UrBackup_Client_2.5.26.exe" ba8bec15d81a295419e46d3ee75280962c1c8a24c6ddcaba18e498dfc306a556
fetch_file "https://hndl.urbackup.org/Client/2.5.26/UrBackup%20Client%20Linux%202.5.26.sh" \
    "$OUT/lin/downloads/UrBackup_Client_Linux_2.5.26.sh" 632c20b1d3886cc994928991c50692b15e1c15efab99fd59b21be92d0621f300

fetch_file "https://mirrors.kernel.org/sources.redhat.com/cygwin/x86_64/release/curl/libcurl4/libcurl4-8.24.0-1-x86_64.tar.xz" \
    "$OUT/win/downloads/libcurl4-8.24.0-1-x86_64.tar.xz" 607e8e354a2d6f6c8f2f1d91e1de36dafdd23e60af3209c5f84a1c4340bfd007

fetch_file "https://itefix.net/downloads/cwrsync/cwrsync_6.2.8_x64_free.zip" \
    "$OUT/win/downloads/cwrsync_6.2.8_x64_free.zip" 118a625efc42c4fd48e73c919e2ad179fd01c0df0e5e3070635c11a73e42de5d

fetch_file "https://www.tightvnc.com/download/2.8.91/tightvnc-2.8.91-gpl-setup-64bit.msi" \
    "$OUT/win/downloads/tightvnc-2.8.91-gpl-setup-64bit.msi" 1e62d0c6a61ea0cbe8427c1ed4a926e84c53b0da85bf97056bd2261a88ac8bf8
    
fetch_file "https://github.com/glpi-project/glpi-agent/releases/download/1.22/GLPI-Agent-1.22-x64.msi" \
    "$OUT/win/downloads/GLPI-Agent-1.22-x64.msi" d8c6dfdd2a6a7a59df0b84ae848300e7602c4bdf8c6cdc30edceefbc6844ba85
fetch_file "https://github.com/glpi-project/glpi-agent/releases/download/1.22/glpi-agent-1.22-linux-installer.pl" \
    "$OUT/lin/downloads/glpi-agent-1.22-linux-installer.pl" be0496e49869ce7429adb9923f31e7bfa6491291f55a192f03ccda82c8734ea2
fetch_file "https://github.com/glpi-project/glpi-agent/releases/download/1.22/GLPI-Agent-1.22_arm64.pkg" \
    "$OUT/mac/downloads/GLPI-Agent-1.22_arm64.pkg" 4c907927f06cb9b4b64fba908fa3697e9d601b861f99a7f893ca270be3257be0

fetch_file "https://www.python.org/ftp/python/3.14.10/python-3.14.10-amd64.exe" \
    "$OUT/win/downloads/python-3.14.10-amd64.exe" 92480239264744fe0386a1bd8275786fefa126e3129e56a68e22b52c73329965
fetch_file "https://www.python.org/ftp/python/3.14.10/python-3.14.10-arm64.exe" \
    "$OUT/win/downloads/python-3.14.10-arm64.exe" 5b9547e4edae2f6fb2fbfec5e26cf91b4ea191e3b07f7727d5a2c5c2cca93ed3
fetch_file "https://www.python.org/ftp/python/3.14.10/python-3.14.10-macos11.pkg" \
    "$OUT/mac/downloads/python-3.14.10-macos11.pkg" 286c7018aa2730f6747ca433dccdc2b31be45f078a9ea0ffa44d5f06368fd2d7

fetch_file "https://files.pythonhosted.org/packages/dc/05/45328ba05b9c055cf2430339da7274820a93691ad4e543c6842069a78422/slixmpp-1.18.0.tar.gz" \
    "$OUT/win/downloads/python_modules/slixmpp-1.18.0.tar.gz" 070ba4976c1aba2aeb79fa58b3b5bf12bc114dc002c2cfbc0204baa62cccfdf1
fetch_file "https://files.pythonhosted.org/packages/dc/05/45328ba05b9c055cf2430339da7274820a93691ad4e543c6842069a78422/slixmpp-1.18.0.tar.gz" \
    "$OUT/mac/downloads/python_modules/slixmpp-1.18.0.tar.gz" 070ba4976c1aba2aeb79fa58b3b5bf12bc114dc002c2cfbc0204baa62cccfdf1

fetch_file "https://files.pythonhosted.org/packages/4b/b0/23f0cc21c943355fc5d49f1933e97812269d7a865daef5b9758b62902d46/plyvel-1.5.1.tar.gz" \
    "$OUT/win/downloads/python_modules/plyvel-1.5.1.tar.gz" 3caf6009e4fc24fbf8712d3f5ef3da7e56495c26a488df2161218fc34e46019c
fetch_file "https://files.pythonhosted.org/packages/4b/b0/23f0cc21c943355fc5d49f1933e97812269d7a865daef5b9758b62902d46/plyvel-1.5.1.tar.gz" \
    "$OUT/mac/downloads/python_modules/plyvel-1.5.1.tar.gz" 3caf6009e4fc24fbf8712d3f5ef3da7e56495c26a488df2161218fc34e46019c

download_wheels win_amd64 $OUT/win/downloads
download_wheels win_arm64 $OUT/win/downloads
download_wheels macos $OUT/mac/downloads
echo "Verified files downloaded to $OUT"
