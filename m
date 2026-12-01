Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.9.19.185
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130337;
	b=moAvbwhehWCNF0e1mm4+nUDc3rOSWtkNKyQLiQoLnmJdj8hhYxgM4GOHJOiOgx8ksTL0
	 jlAN1q0YuEtLKlX49w7NObJiFZ8LSqZ9k1L1amKWmcTNn1MkpzL0lTQDzkzrI+xxBjKEL
	 9wMc0y9Xx7DaZ31QFy6OwcF8Furje9/qv27RDNtdBI5QFRgglCFoORsCs35RNxt6LxROD
	 m47yaUJv+qp0uJqoGE+C9QPM0KmjJqWmZZq5QGj3maijB/JMUg+sFS8Tu3XKnObdfWCbT
	 UN+qijAhJLNTzh6m+62Bdj1QKeoSpi3GcK1q1oS/p1mGcYjHvu0oEpUQAz3uRcOadUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130337;
	h=DMARC-Filter:DKIM-Signature:Received:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Content-Language:To:
	 Cc:From:Subject:Content-Type;
	bh=CGNvAxCDM0UUmph2EHKSJG9vgGHeu7Mrv+btAb8UW9A=;
	b=Jg8iccua0AAm2AAvcCzJrMpIBOuSFC5wCwfMT/gUug8Y+4U+TlOT+OZShURnoH+Z9mrz
	 ggfsaNSytL7eHfwzvVF7MXLiY9GF8KJq8pj4X0luxQPEdERWL2aacVJ55sKSGsGQOtYcS
	 PNERk73WGc1VP0/cJsSLFlO6loOhqDhBhZnlZ8gp8rNAu8peMdijQor3D0uHvd+HgHM1U
	 tUcikbR1eeKpDDk8cKacW3j2/XJKufx2AJ3w+Crc69M5pNqpZHJnCgtWYdn+4TKEZjFbA
	 P/dz00PkRoh6FV0Oih9Q5xEUyrb6UcYyCQj49Hb/GQ6irui3ZJTD491R+GqZnKeicIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atsec.com;
	spf=pass smtp.mailfrom=atsec.com;
	dkim=pass header.d=atsec.com header.i=@atsec.com header.a=rsa-sha256 header.s=mx header.b=eAZmG2AH;
	arc=none smtp.remote-ip=5.9.19.185
Received: from mx.atsec.com (mx.atsec.com [5.9.19.185])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 126EB606A320;
	Tue,  1 Dec 2026 13:05:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 126EB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=atsec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atsec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=atsec.com header.i=@atsec.com header.a=rsa-sha256 header.s=mx header.b=eAZmG2AH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=atsec.com; s=mx;
	t=1796130329; bh=CGNvAxCDM0UUmph2EHKSJG9vgGHeu7Mrv+btAb8UW9A=;
	h=Date:To:Cc:From:Subject:From;
	b=eAZmG2AHdvoqHnu/mBQSx9AwUDSvjCOUqW17vWNATQZc2LAdqc+YpLuAb1nkgtZmw
	 Fg/7Dz8nsIwn3+3SlEha/sG8bOdqmgvEDwLjZ/mL0vcJ3iGOM3QAzMLVdLZGaNn7Uw
	 mnd76cYssdscZvBCOWW3awdXMEcN4ILmDXBZfkUHCZWs/1RIHL39bZ0aazZ2a6zrAl
	 d36sEYa4nNe2pzG+gdbhu3tZdn2+LPfvTu2Ez2CoYfIXcoj80jVzwAz2JIvFXI7JjR
	 Si0MndxZLVj5RlOhRWvjXHeDL0nBKwa02WFEgv7TsHdE+F7Ho+7+I1atcp2bfMsNG/
	 ZnX0dZgg2ekbA==
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mx.atsec.com (Postfix) with ESMTP id 9FED6BBEEC9;
	Tue,  1 Dec 2026 14:05:29 +0100 (CET)
X-Virus-Scanned: Debian amavis at atsec.com
Received: from mx.atsec.com ([127.0.0.1])
 by localhost (mx.atsec.com [127.0.0.1]) (amavis, port 10026) with ESMTP
 id Vqc9gCdqJjvv; Tue,  1 Dec 2026 14:05:29 +0100 (CET)
Received: from [10.254.2.3] (hades.atsec.com [82.135.111.36])
	by mx.atsec.com (Postfix) with ESMTPSA id 6993DBBD1B4;
	Tue,  1 Dec 2026 14:05:29 +0100 (CET)
Message-ID: <e5bf3143-20f3-4eff-80de-bff8d40ffd93@atsec.com>
Date: Tue, 1 Dec 2026 14:05:28 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US, de-DE
To: Alejandro Colomar <alx+linux-man@kernel.org>
Cc: linux-man@vger.kernel.org, linux-kernel@vger.kernel.org
From: Raphael Bauer <raphael.bauer@atsec.com>
Subject: sigwaitinfo.2: sigtimedwait() fails with EINTR, without a signal
 handler, when another thread accepts a process-directed signal
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------kb0f2B2OPpVLxfFNPDyaHy0Q"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------kb0f2B2OPpVLxfFNPDyaHy0Q
Content-Type: multipart/mixed; boundary="------------t4J5RI184xvGNvyIfz2GxaZm";
 protected-headers="v1"; hp="clear"
Message-ID: <e5bf3143-20f3-4eff-80de-bff8d40ffd93@atsec.com>
Date: Tue, 1 Dec 2026 14:05:28 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US, de-DE
To: Alejandro Colomar <alx+linux-man@kernel.org>
Cc: linux-man@vger.kernel.org, linux-kernel@vger.kernel.org
From: Raphael Bauer <raphael.bauer@atsec.com>
Subject: sigwaitinfo.2: sigtimedwait() fails with EINTR, without a signal
 handler, when another thread accepts a process-directed signal

--------------t4J5RI184xvGNvyIfz2GxaZm
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

SGkgQWxlamFuZHJvLA0KDQpXaGVuIHR3byB0aHJlYWRzIG9mIGEgcHJvY2VzcyB3YWl0IGlu
IHNpZ3RpbWVkd2FpdCgpIGZvciB0aGUgc2FtZSBzaWduYWwgDQphbmQgdGhhdCBzaWduYWwg
aXMgc2VudCB0byB0aGUgcHJvY2VzcyAoaGVyZSBieSBhbGFybSgpKSwgb25lIHRocmVhZCAN
CmFjY2VwdHMgaXQsIGFuZCB0aGUgb3RoZXIgZmFpbHMgd2l0aCBFSU5UUiBhdCB0aGF0IHNh
bWUgbW9tZW50IGluc3RlYWQgDQpvZiBmYWlsaW5nIHdpdGggRUFHQUlOIGF0IGl0cyB0aW1l
b3V0LiBObyBzaWduYWwgaGFuZGxlciBpcyBpbnN0YWxsZWQuIA0KVGhlIEVJTlRSIGVudHJ5
IGluIHNpZ3dhaXRpbmZvLjIgKHRoZSBwYWdlIGZvciBzaWd0aW1lZHdhaXQoMikpIG5hbWVz
IA0Kb25seSBhIHNpZ25hbCBoYW5kbGVyIGFzIHRoZSBjYXVzZSwgYW5kIEkgZm91bmQgbm90
aGluZyBlbHNlIGluIHRoYXQgDQpwYWdlIG9yIGluIHNpZ25hbCg3KSB0aGF0IGNvdmVycyB0
aGlzIGNhc2UuIEkgcmVhZCB0aGlzIGluIG1hbi1wYWdlcyANCjYuMTMgYXMgaW5zdGFsbGVk
OyB0aGUgY3VycmVudCBwYWdlIGluIG1hbi1wYWdlcy5naXQgaGFzIHRoZSBzYW1lIHdvcmRp
bmcuDQoNCkkgY2FuJ3QgdGVsbCB3aGV0aGVyIHRoZSBwYWdlIG9yIHRoZSBrZXJuZWwgc2hv
dWxkIGNoYW5nZSwgc28gSSdtIA0KY29weWluZyBMS01MLiBDb3VsZCB5b3UsIG9yIHNvbWVv
bmUgb24gTEtNTCwgc2F5IHdoaWNoIGl0IGlzPw0KDQpSZXByb2R1Y2VyOiBib3RoIHRocmVh
ZHMgYmxvY2sgU0lHQUxSTSBhbmQgd2FpdCBmb3IgaXQgd2l0aCBhIHRpbWVvdXQgb2YgDQoy
LjUgczsgbWFpbiBjYWxscyBhbGFybSgxKS4NCg0KI2RlZmluZSBfR05VX1NPVVJDRQ0KI2lu
Y2x1ZGUgPGVycm5vLmg+DQojaW5jbHVkZSA8cHRocmVhZC5oPg0KI2luY2x1ZGUgPHNpZ25h
bC5oPg0KI2luY2x1ZGUgPHN0ZGlvLmg+DQojaW5jbHVkZSA8c3RyaW5nLmg+DQojaW5jbHVk
ZSA8dGltZS5oPg0KI2luY2x1ZGUgPHVuaXN0ZC5oPg0KDQpzdGF0aWMgcHRocmVhZF9iYXJy
aWVyX3QgYmFycmllcjsNCg0Kc3RhdGljIHZvaWQgKndhaXRlcih2b2lkICpuYW1lKQ0Kew0K
ICAgICAgICAgc2lnc2V0X3Qgc2V0Ow0KICAgICAgICAgc3RydWN0IHRpbWVzcGVjIHRpbWVv
dXQgPSB7IDIsIDUwMDAwMDAwMCB9OyAgICAgLyogMi41IHMgKi8NCiAgICAgICAgIGludCBz
aWc7DQoNCiAgICAgICAgIHNpZ2VtcHR5c2V0KCZzZXQpOw0KICAgICAgICAgc2lnYWRkc2V0
KCZzZXQsIFNJR0FMUk0pOw0KICAgICAgICAgcHRocmVhZF9iYXJyaWVyX3dhaXQoJmJhcnJp
ZXIpOw0KICAgICAgICAgc2lnID0gc2lndGltZWR3YWl0KCZzZXQsIE5VTEwsICZ0aW1lb3V0
KTsNCiAgICAgICAgIHByaW50ZigiJS02czogc2lndGltZWR3YWl0KCkgPSAlZCVzJXNcbiIs
IChjaGFyICopIG5hbWUsIHNpZywNCiAgICAgICAgICAgICAgICBzaWcgPT0gLTEgPyAiLCBl
cnJubyAiIDogIiIsIHNpZyA9PSAtMSA/IA0Kc3RyZXJyb3JuYW1lX25wKGVycm5vKSA6ICIi
KTsNCiAgICAgICAgIHJldHVybiBOVUxMOw0KfQ0KDQppbnQgbWFpbih2b2lkKQ0Kew0KICAg
ICAgICAgc2lnc2V0X3Qgc2V0Ow0KICAgICAgICAgcHRocmVhZF90IHRocmVhZDsNCg0KICAg
ICAgICAgc2lnZW1wdHlzZXQoJnNldCk7DQogICAgICAgICBzaWdhZGRzZXQoJnNldCwgU0lH
QUxSTSk7DQogICAgICAgICBzaWdwcm9jbWFzayhTSUdfQkxPQ0ssICZzZXQsIE5VTEwpOyAg
ICAgLyogaW5oZXJpdGVkIGJ5IHRoZSANCnRocmVhZCAqLw0KDQogICAgICAgICBwdGhyZWFk
X2JhcnJpZXJfaW5pdCgmYmFycmllciwgTlVMTCwgMik7DQogICAgICAgICBwdGhyZWFkX2Ny
ZWF0ZSgmdGhyZWFkLCBOVUxMLCB3YWl0ZXIsICJ0aHJlYWQiKTsNCiAgICAgICAgIGFsYXJt
KDEpOw0KICAgICAgICAgd2FpdGVyKCJtYWluIik7DQogICAgICAgICBwdGhyZWFkX2pvaW4o
dGhyZWFkLCBOVUxMKTsNCiAgICAgICAgIHJldHVybiAwOw0KfQ0KDQpPdXRwdXQgb24gU1VT
RSBMaW51eCBFbnRlcnByaXNlIFNlcnZlciAxNi4wIChrZXJuZWwgDQo2LjEyLjAtMTYwMDAw
LjUtZGVmYXVsdCksIHRoZSBzYW1lIGluIGVhY2ggb2YgMTAgcnVuczsgYm90aCBsaW5lcyBh
cHBlYXIgDQphZnRlciAxLjAgcywgYW5kIDE0IGlzIFNJR0FMUk06DQoNCm1haW4gIDogc2ln
dGltZWR3YWl0KCkgPSAxNA0KdGhyZWFkOiBzaWd0aW1lZHdhaXQoKSA9IC0xLCBlcnJubyBF
SU5UUg0KDQpXaXRob3V0IHRoZSBhbGFybSgxKSwgYm90aCB0aHJlYWRzIGZhaWwgd2l0aCBF
QUdBSU4gYWZ0ZXIgMi41IHMuIEkgaGF2ZSANCm5vdCB0cmllZCBvdGhlciBrZXJuZWxzLg0K
DQpUaGFua3MsDQpSYXBoYWVsIEJhdWVyDQo=

--------------t4J5RI184xvGNvyIfz2GxaZm--

--------------kb0f2B2OPpVLxfFNPDyaHy0Q
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEEeaInl3ge6z/oR4HyoaNQmSAV7DAFAmsOxhgFAwAAAAAACgkQoaNQmSAV7DB1
XQ//URyw/062JJ6Dk24E16nPGzj1zEIsIoeSv1KSotzjUkT+hoX4V/nROhUcvs+DCuaSCz/f+SPF
l8WQhbwy3rZRj7PLcrjdVbd+07NyLhX1B4tupUKrNVYgLTCRqJNQDD86hmNeCsOPLDJ5XUTwamdr
J2oiOjuJ+fDe4egGztCe0i14iB6gzBh/dhLPEJWiyITDclfbXd0uJbnDWjr0f2rlJt32NyuxU4YR
dooJHhyZmkhnbMOIORwkr5DIBD6YSfrFO6voDXmCTwq/Zk3gU9d1Os/LiTwfM+RHQDSHX+nLXBwC
lgFKFnNwY/AS1JgjfQvYHHMNIJt10x27l2rqjdca1wo/JmqR74P+JJxlN7Utrq43NB5MPlnHfY07
nKZx2ZFbN1/vJ65jCPx6Je9+HUFjRAQ1EN+z/W/R4ugO1mrnElMN7oXZsV/8UmoBUc/B8pqcjHnN
C+ZU7TnR6wsvPsVIH5Tbyoi0BsEDQ1n50mnUq5sMsfsKFXR4FAzBjF7SW6DxbbluL7kt1zmW4rUl
3rd2neZ25eEWJs0Oq4o7RJ2XELEbels3pSDMkt8vY+TsGugm+q5mZZc1pLbYWVaQAVAVWjrccrtd
TwQTJy0qkHr5/0/6XQOc01eN/Nb7CPQsaIkUtuuLKusxkXbeHAfIWkxl0tOJx/qb9+mc0WtFsZe/
dl0=
=2ym3
-----END PGP SIGNATURE-----

--------------kb0f2B2OPpVLxfFNPDyaHy0Q--
