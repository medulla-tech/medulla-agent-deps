%global __provides_exclude_from ^%_var/lib/tomcat/webapps/guacamole/classpath/.*$

%define use_git                1
%define git                    SHA

Summary:	Dependancies needed for pulse windows agent
Name:		medulla-agent-deps
Version:	3.2.4
%if ! %use_git
Release:        0%{?dist}
%else
Release:        0.%git.1%{?dist}
%endif
Source0:	%{name}-%{version}.tar.gz
Source1:    https://agents.medulla-tech.io/3.0/win/downloads/python-3.14.10-amd64.exe
Source2:    https://agents.medulla-tech.io/3.0/win/downloads/libcurl4-8.0.1-1.tar.xz
Source3:    https://agents.medulla-tech.io/3.0/win/downloads/cwrsync_6.2.8_x64_free.zip
Source4:    https://agents.medulla-tech.io/3.0/win/downloads/LGPO.zip
Source5:    https://agents.medulla-tech.io/3.0/win/downloads/OpenSSH-Win64.zip
Source6:    https://agents.medulla-tech.io/3.0/win/downloads/fusioninventory-agent_windows-x64_2.6.exe
Source7:    https://agents.medulla-tech.io/3.0/win/downloads/tightvnc-2.8.90-gpl-setup-64bit.msi
Source19:   https://agents.medulla-tech.io/3.0/win/downloads/UrBackup_Client_2.5.25.exe
Source20:   https://agents.medulla-tech.io/3.0/win/downloads/paexec_1_29.exe
Source22:   https://agents.medulla-tech.io/3.0/win/downloads/GLPI-Agent-1.12-x64.msi
Source23:   https://agents.medulla-tech.io/3.0/win/downloads/vim.exe
Source24:   https://agents.medulla-tech.io/3.0/win/downloads/rustdesk-1.2.3-x86_64.exe
Source25:   https://agents.medulla-tech.io/3.0/win/downloads/python-3.14.10-arm64.exe
Source26:   https://agents.medulla-tech.io/3.0/win/downloads/curl-8.18.0_5-win64a-mingw.zip

Source100:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/pypiwin32-223-py3-none-any.whl
Source101:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/pywin32-312-cp314-cp314-win_amd64.whl
Source102:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/netifaces_plus-0.12.5-cp314-cp314-win_amd64.whl
Source103:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/comtypes-1.5.0-py3-none-any.whl
Source104:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/slixmpp-1.18.0.tar.gz
Source105:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/aiodns-4.0.4-py3-none-any.whl
Source106:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/pyasn1-0.6.5-py3-none-any.whl
Source107:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/pyasn1_modules-0.4.2-py3-none-any.whl
Source108:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/pycares-5.2.1-cp314-cp314-win_amd64.whl
Source109:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/cffi-2.1.1-cp314-cp314-win_amd64.whl
Source110:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/pycparser-3.12-py3-none-any.whl
Source111:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/WMI-1.5.1-py2.py3-none-any.whl
Source112:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/pycurl-7.49.1-cp314-cp314-win_amd64.whl
Source113:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/lxml-6.2.1-cp314-cp314-win_amd64.whl
Source114:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/pycryptodome-4.8.0-cp39-abi3-win_amd64.whl
Source115:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/croniter-7.0.0-py3-none-any.whl
Source116:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/python_dateutil-4.0.0-py3-none-any.whl
Source117:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/six-1.17.0-py2.py3-none-any.whl
Source118:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/psutil-7.2.2-cp37-abi3-win_amd64.whl
Source119:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/pyqt6-6.12.1-cp310-abi3-win_amd64.whl
Source120:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/pyqt6_sip-13.13.1-cp314-cp314-win_amd64.whl
Source121:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/pyqt6_qt6-6.12.1-py3-none-win_amd64.whl
Source122:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/sip-6.17.3-py3-none-any.whl
Source123:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/packaging-26.4-py3-none-any.whl
Source124:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/ply-3.11-py2.py3-none-any.whl
Source125:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/toml-0.10.2-py2.py3-none-any.whl
Source126:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/pyparsing-3.3.3-py3-none-any.whl
Source128:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/paramiko-5.1.0-py3-none-any.whl
Source129:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/pynacl-1.6.2-cp38-abi3-win_amd64.whl
Source130:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/bcrypt-5.1.0-cp39-abi3-win_amd64.whl
Source131:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/cryptography-51.0.1-cp311-abi3-win_amd64.whl
Source132:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/ecdsa-0.19.2-py2.py3-none-any.whl
Source134:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/requests-2.34.2-py3-none-any.whl
Source135:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/charset_normalizer-3.5.3-cp314-cp314-win_amd64.whl
Source136:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/certifi-2026.11.20-py3-none-any.whl
Source137:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/idna-3.22-py3-none-any.whl
Source138:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/urllib3-2.8.0-py3-none-any.whl
Source139:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/chardet-7.7.0-py3-none-any.whl
Source140:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/pathlib-1.0.1-py3-none-any.whl
Source152:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/pydantic_core-2.50.5-cp314-cp314-win_amd64.whl
Source153:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/pytz-2026.6-py2.py3-none-any.whl
Source155:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/typing_extensions-4.16.0-py3-none-any.whl
Source157:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/Routes-2.5.1-py2.py3-none-any.whl
Source158:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/repoze_lru-0.8-py3-none-any.whl
Source159:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/simplejson-4.3.0-py3-none-any.whl
Source160:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/webob-1.8.11-py2.py3-none-any.whl
Source161:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/pypiwin32-223-py3-none-any.whl
Source162:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/pyyaml-6.0.4-cp314-cp314-win_amd64.whl
Source163:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/netaddr-1.3.0-py3-none-any.whl
Source164:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/wheel-0.48.0-py3-none-any.whl
Source165:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/pillow-13.0.0-cp314-cp314-win_amd64.whl
Source166:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/lmdb-3.0.0-cp314-cp314-win_amd64.whl
Source167:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/websockets-17.4-cp314-cp314-win_amd64.whl
Source168:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/aiofiles-25.1.0-py3-none-any.whl
Source169:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/bcrypt-5.1.0-cp39-abi3-win_arm64.whl
Source170:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/cffi-2.1.1-cp314-cp314-win_arm64.whl
Source171:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/charset_normalizer-3.5.3-cp314-cp314-win_arm64.whl
Source172:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/cryptography-51.0.1-cp311-abi3-win_arm64.whl
Source173:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/lmdb-3.0.0-cp314-cp314-win_arm64.whl
Source174:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/lxml-6.2.1-cp314-cp314-win_arm64.whl
Source175:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/netifaces_plus-0.12.5-cp314-cp314-win_arm64.whl
Source176:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/pillow-13.0.0-cp314-cp314-win_arm64.whl
Source177:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/psutil-7.2.2-cp37-abi3-win_arm64.whl
Source178:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/pycares-5.2.1-cp314-cp314-win_arm64.whl
Source179:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/pycryptodome-4.8.0-cp39-abi3-win_arm64.whl
Source180:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/pycurl-7.49.1-cp314-cp314-win_arm64.whl
Source181:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/pynacl-1.6.2-cp38-abi3-win_arm64.whl
Source182:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/pyqt6-6.12.1-cp310-abi3-win_arm64.whl
Source183:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/pyqt6_qt6-6.12.1-py3-none-win_arm64.whl
Source184:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/pyqt6_sip-13.13.1-cp314-cp314-win_arm64.whl
Source185:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/pywin32-312-cp314-cp314-win_arm64.whl
Source186:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/pyyaml-6.0.4-cp314-cp314-win_arm64.whl
Source187:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/websockets-17.4-py3-none-any.whl
Source188:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/pydantic_core-2.50.5-cp314-cp314-win_arm64.whl
Source189:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/setuptools-84.2.1-py3-none-any.whl
Source191:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/invoke-3.0.3-py3-none-any.whl
Source192:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/setuptools_rust-1.14.0-py3-none-any.whl
Source193:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/setuptools_scm-10.3.4-py3-none-any.whl
Source194:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/semantic_version-2.10.0-py2.py3-none-any.whl
Source195:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/pydantic-2.14.4-py3-none-any.whl
Source196:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/annotated_types-0.8.0-py3-none-any.whl
Source197:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/typing_inspection-0.4.5-py3-none-any.whl
Source198:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/tzdata-2026.6-py2.py3-none-any.whl
Source199:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/vcs_versioning-2.6.0-py3-none-any.whl
Source200:  https://agents.medulla-tech.io/3.0/win/downloads/python_modules/legacy_cgi-2.6.4-py3-none-any.whl

Source210:	https://agents.medulla-tech.io/3.0/lin/downloads/UrBackup_Client_Linux_2.5.25.sh


Source311:  https://agents.medulla-tech.io/3.0/mac/downloads/python-3.14.10-macos11.pkg
Source312:  https://agents.medulla-tech.io/3.0/mac/downloads/GLPI-Agent-1.20_arm64.pkg
Source313:  https://agents.medulla-tech.io/3.0/mac/downloads/python_modules/plyvel-1.5.1.tar.gz
Source315:  https://agents.medulla-tech.io/3.0/mac/downloads/python_modules/slixmpp-1.18.0.tar.gz
Source316:  https://agents.medulla-tech.io/3.0/mac/downloads/python_modules/aiodns-4.0.4-py3-none-any.whl
Source318:  https://agents.medulla-tech.io/3.0/mac/downloads/python_modules/certifi-2026.11.20-py3-none-any.whl
Source319:  https://agents.medulla-tech.io/3.0/mac/downloads/python_modules/cffi-2.1.1-cp314-cp314-macosx_11_0_arm64.whl
Source320:  https://agents.medulla-tech.io/3.0/mac/downloads/python_modules/chardet-7.7.0-py3-none-any.whl
Source321:  https://agents.medulla-tech.io/3.0/mac/downloads/python_modules/charset_normalizer-3.5.3-cp314-cp314-macosx_10_15_universal2.whl
Source322:  https://agents.medulla-tech.io/3.0/mac/downloads/python_modules/configparser-7.3.0-py3-none-any.whl
Source323:  https://agents.medulla-tech.io/3.0/mac/downloads/python_modules/croniter-7.0.0-py3-none-any.whl
Source324:  https://agents.medulla-tech.io/3.0/mac/downloads/python_modules/cryptography-51.0.1-cp311-abi3-macosx_11_0_arm64.whl
Source326:  https://agents.medulla-tech.io/3.0/mac/downloads/python_modules/ecdsa-0.19.2-py2.py3-none-any.whl
Source327:  https://agents.medulla-tech.io/3.0/mac/downloads/python_modules/idna-3.22-py3-none-any.whl
Source328:  https://agents.medulla-tech.io/3.0/mac/downloads/python_modules/lmdb-3.0.0-cp314-cp314-macosx_11_0_arm64.whl
Source329:  https://agents.medulla-tech.io/3.0/mac/downloads/python_modules/lxml-6.2.1-cp314-cp314-macosx_10_15_universal2.whl
Source330:  https://agents.medulla-tech.io/3.0/mac/downloads/python_modules/netaddr-1.3.0-py3-none-any.whl
Source331:  https://agents.medulla-tech.io/3.0/mac/downloads/python_modules/netifaces_plus-0.12.5-cp314-cp314-macosx_11_0_arm64.whl
Source332:  https://agents.medulla-tech.io/3.0/mac/downloads/python_modules/packaging-26.4-py3-none-any.whl
Source333:  https://agents.medulla-tech.io/3.0/mac/downloads/python_modules/paramiko-5.1.0-py3-none-any.whl
Source334:  https://agents.medulla-tech.io/3.0/mac/downloads/python_modules/pathlib-1.0.1-py3-none-any.whl
Source335:  https://agents.medulla-tech.io/3.0/mac/downloads/python_modules/pillow-13.0.0-cp314-cp314-macosx_11_0_arm64.whl
Source336:  https://agents.medulla-tech.io/3.0/mac/downloads/python_modules/psutil-7.2.2-cp36-abi3-macosx_11_0_arm64.whl
Source337:  https://agents.medulla-tech.io/3.0/mac/downloads/python_modules/pyasn1-0.6.5-py3-none-any.whl
Source338:  https://agents.medulla-tech.io/3.0/mac/downloads/python_modules/pyasn1_modules-0.4.2-py3-none-any.whl
Source339:  https://agents.medulla-tech.io/3.0/mac/downloads/python_modules/pycares-5.2.1-cp314-cp314-macosx_11_0_arm64.whl
Source340:  https://agents.medulla-tech.io/3.0/mac/downloads/python_modules/pycparser-3.12-py3-none-any.whl
Source341:  https://agents.medulla-tech.io/3.0/mac/downloads/python_modules/pycryptodome-4.8.0-cp39-abi3-macosx_10_9_universal2.whl
Source342:  https://agents.medulla-tech.io/3.0/mac/downloads/python_modules/pycurl-7.49.1-cp314-cp314-macosx_11_0_arm64.whl
Source343:  https://agents.medulla-tech.io/3.0/mac/downloads/python_modules/pynacl-1.6.2-cp38-abi3-macosx_10_10_universal2.whl
Source344:  https://agents.medulla-tech.io/3.0/mac/downloads/python_modules/pyopenssl-26.5.1-py3-none-any.whl
Source345:  https://agents.medulla-tech.io/3.0/mac/downloads/python_modules/python_dateutil-4.0.0-py3-none-any.whl
Source346:  https://agents.medulla-tech.io/3.0/mac/downloads/python_modules/pyyaml-6.0.4-cp314-cp314-macosx_11_0_arm64.whl
Source347:  https://agents.medulla-tech.io/3.0/mac/downloads/python_modules/requests-2.34.2-py3-none-any.whl
Source348:  https://agents.medulla-tech.io/3.0/mac/downloads/python_modules/six-1.17.0-py2.py3-none-any.whl
Source349:  https://agents.medulla-tech.io/3.0/mac/downloads/python_modules/setuptools-84.2.1-py3-none-any.whl
Source351:  https://agents.medulla-tech.io/3.0/mac/downloads/python_modules/typing_extensions-4.16.0-py3-none-any.whl
Source352:  https://agents.medulla-tech.io/3.0/mac/downloads/python_modules/urllib3-2.8.0-py3-none-any.whl
Source354:  https://agents.medulla-tech.io/3.0/mac/downloads/python_modules/wheel-0.48.0-py3-none-any.whl
Source355:  https://agents.medulla-tech.io/3.0/mac/downloads/python_modules/bcrypt-5.1.0-cp39-abi3-macosx_11_0_arm64.whl
Source356:  https://agents.medulla-tech.io/3.0/mac/downloads/python_modules/invoke-3.0.3-py3-none-any.whl
Source357:  https://agents.medulla-tech.io/3.0/mac/downloads/python_modules/setuptools_rust-1.14.0-py3-none-any.whl
Source358:  https://agents.medulla-tech.io/3.0/mac/downloads/python_modules/setuptools_scm-10.3.4-py3-none-any.whl
Source359:  https://agents.medulla-tech.io/3.0/mac/downloads/python_modules/semantic_version-2.10.0-py2.py3-none-any.whl
Source360:  https://agents.medulla-tech.io/3.0/mac/downloads/python_modules/tzdata-2026.6-py2.py3-none-any.whl
Source361:  https://agents.medulla-tech.io/3.0/mac/downloads/python_modules/vcs_versioning-2.6.0-py3-none-any.whl

License:	MIT
Group:		Development/Java
Url:		http://www.siveo.org/
BuildArch:	noarch

%description
Dependancies needed for pulse windows agent

%package -n medulla-agent-deps
Summary:    Dependancies needed for pulse windows agent
Group:      System/Servers
Requires:   pulse2-common = %version-%release

Obsoletes:  pulse-kiosk-agent-deps < 3.0
Provides:   pulse-kiosk-agent-deps = %version-%release

%description -n medulla-agent-deps
Dependancies needed for pulse windows agent


%prep
%setup -q -c

%build

%install
mkdir -p %buildroot/var/lib/pulse2/clients/win/downloads/
cp %SOURCE1 %SOURCE2 %SOURCE3 %SOURCE4 %SOURCE5 %SOURCE6 %SOURCE7 %SOURCE19 %SOURCE20 %SOURCE22 %SOURCE23 %SOURCE24 %SOURCE25 %SOURCE26 %buildroot/var/lib/pulse2/clients/win/downloads/

mkdir -p %buildroot/var/lib/pulse2/clients/win/downloads/python_modules/
cp %SOURCE100 %SOURCE101 %SOURCE102 %SOURCE103 %SOURCE104 %SOURCE105 %SOURCE106 %SOURCE107 %SOURCE108 %SOURCE109 %SOURCE110 %SOURCE111 %SOURCE112 %SOURCE113 %SOURCE114 %SOURCE115 %SOURCE116 %SOURCE117 %SOURCE118 %SOURCE119 %SOURCE120 %SOURCE121 %SOURCE122 %SOURCE123 %SOURCE124 %SOURCE125 %SOURCE126 %SOURCE128 %SOURCE129 %SOURCE130 %SOURCE131 %SOURCE132 %SOURCE134 %SOURCE135 %SOURCE136 %SOURCE137 %SOURCE138 %SOURCE139 %SOURCE140 %SOURCE152 %SOURCE153 %SOURCE155 %SOURCE157 %SOURCE158 %SOURCE159 %SOURCE160 %SOURCE161 %SOURCE162 %SOURCE163 %SOURCE164 %SOURCE165 %SOURCE166 %SOURCE167 %SOURCE168 %SOURCE169 %SOURCE170 %SOURCE171 %SOURCE172 %SOURCE173 %SOURCE174 %SOURCE175 %SOURCE176 %SOURCE177 %SOURCE178 %SOURCE179 %SOURCE180 %SOURCE181 %SOURCE182 %SOURCE183 %SOURCE184 %SOURCE185 %SOURCE186 %SOURCE187 %SOURCE188 %SOURCE189 %SOURCE191 %SOURCE192 %SOURCE193 %SOURCE194 %SOURCE195 %SOURCE196 %SOURCE197 %SOURCE198 %SOURCE199 %SOURCE200 %buildroot/var/lib/pulse2/clients/win/downloads/python_modules/

mkdir -p %buildroot/var/lib/pulse2/clients/linux/downloads/
cp %SOURCE210 %buildroot/var/lib/pulse2/clients/linux/downloads/
mkdir -p %buildroot/var/lib/pulse2/clients/linux/downloads/python_modules/

mkdir -p %buildroot/var/lib/pulse2/clients/mac/downloads/
cp %SOURCE311 %SOURCE312 %buildroot/var/lib/pulse2/clients/mac/downloads/
mkdir -p %buildroot/var/lib/pulse2/clients/mac/downloads/python_modules/
cp %SOURCE313 %SOURCE315 %SOURCE316 %SOURCE318 %SOURCE319 %SOURCE320 %SOURCE321 %SOURCE322 %SOURCE323 %SOURCE324 %SOURCE326 %SOURCE327 %SOURCE328 %SOURCE329 %SOURCE330 %SOURCE331 %SOURCE332 %SOURCE333 %SOURCE334 %SOURCE335 %SOURCE336 %SOURCE337 %SOURCE338 %SOURCE339 %SOURCE340 %SOURCE341 %SOURCE342 %SOURCE343 %SOURCE344 %SOURCE345 %SOURCE346 %SOURCE347 %SOURCE348 %SOURCE349 %SOURCE351 %SOURCE352 %SOURCE354 %SOURCE355 %SOURCE356 %SOURCE357 %SOURCE358 %SOURCE359 %SOURCE360 %SOURCE361 %buildroot/var/lib/pulse2/clients/mac/downloads/python_modules/


%files
/var/lib/pulse2/clients/linux/downloads/
/var/lib/pulse2/clients/mac/downloads/
/var/lib/pulse2/clients/win/downloads/
