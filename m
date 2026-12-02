Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.250
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796218724;
	b=XwqdHqdtNGAteEwxf5jTXxnx0Az8gwkSM7orno8tgfNRfegNXUNQ2eQjKmXyPgVGVK3y
	 seJjszZBphqTAJh4CD/1rWCxJ4S1TH0r2Qa21IHOCo1bgeiNepnL/Diw8It47G9rqGNEj
	 JVP1N3HMVPG9ZUQkrtOBcyOQ/PxpTjf8YIZLxZAlQObumZg6TBfnvTwH+/eMbCLAwQXEa
	 84P46GApkCVWrmYCa7i/meIfODhlla/ajJp9Lkd9eQ3/6J8n/c8smE1u6ZhflMPPeG08X
	 MyZwaRTQPkkrnZcCjY072Is419nW6n8d2v+JNtNazSs/nagkJ544OWT3x4RZM31pPGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796218724;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=Z6KXEwJoZOx5TSeX4E/6h89WoizXPZyJvirDZerriAE=;
	b=qh1XfS/eETaEwzeGEwwBEz9yjROJU7+4xualvxT3AGItQ4YGxrQvTC4L8/KUVtt75Q3l
	 Xz56ljo2BuGQE6C8sQgwAgQ9FTzRlf89qH7CR17rjtjEp3c9+dyeVGxsdn147xQs+Xypf
	 rPgc9Ca9jqhK+ccH88FDqP3YA5q64f29mFbpQ2vun/N2qrDIJGyU6qmq4pEgrC6XLm0Jr
	 Z5IzN+PEIBsbzspryCFkhS6bqCUIvmyTyv88hQ13ApJzZFyOF/2oDHSmca4RJ1AK1PD0y
	 3KRbrzcxtCKKCxuRjW6tVFyoYOYNANVxq1wE+urwzgTm2NtIcttAy2bGYdeJ0QPxiNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RMpkrX6W;
	arc=none smtp.remote-ip=95.215.58.250
Received: from mta1.migadu.com (out-250.mta1.migadu.com [95.215.58.250])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34CC0606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 13:38:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34CC0606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RMpkrX6W
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=v04MM1a55qtRWiHGqqnLUhDaBanZDcERt7hCldcP2yo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796218722; v=1; x=1796823522;
 b=RMpkrX6Wrf5h5L9Xqa2HUkI6in91l2HcnswAH8p7cCHHU4RnTpGtlxdcMwXmXmnreSXYDfph
 Yn1uCp71Br7/xk1KR2AGn+36Ghjz9xEezSwO4OzUrJOqO6Es24gJrYNyNxZNSldHJvpfI4IOk3V
 cAHh7BHGBatuQ6fyoH3nnnBE=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 2864c72e3dff3f3d;
	Wed, 02 Dec 2026 13:38:41 +0000
X-Mizu-Trace-ID: 2864c72e3dff3f3d
X-Migadu-Flow: FLOW_OUT
Date: Wed, 2 Dec 2026 15:38:33 +0200
From: Matti Vaittinen <matti.vaittinen@linux.dev>
To: Matti Vaittinen <mazziesaccount@gmail.com>,
	Matti Vaittinen <matti.vaittinen@fi.rohmeurope.com>,
	Matti Vaittinen <matti.vaittinen@linux.dev>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/4] dt-bindings: iio: bd79703: Fix VFS explanation
Message-ID: <97457a50360b51ec9194185a9988ad4ce9b9b093.1796049052.git.mazziesaccount@gmail.com>
Reply-To: Matti Vaittinen <mazziesaccount@gmail.com>
References: <cover.1796049052.git.mazziesaccount@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="WLIoxRK3zX40VfDd"
Content-Disposition: inline
In-Reply-To: <cover.1796049052.git.mazziesaccount@gmail.com>

--WLIoxRK3zX40VfDd
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

=46rom: Matti Vaittinen <mazziesaccount@gmail.com>

The BD79702 and BD79703 have a VFS-pin, which is used as a full-scale
voltage for part of the outputs. The binding document claims that this
voltage is used as full-scale voltage for all of the outputs.

Fix the binding document by listing the exact outputs and what is used
for full-scale voltage.

Fixes: f6ed0ca1d9c3 ("dt-bindings: Add ROHM BD79703")
Signed-off-by: Matti Vaittinen <mazziesaccount@gmail.com>
---
 .../devicetree/bindings/iio/dac/rohm,bd79703.yaml         | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml b/=
Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml
index c00fa50e42e8..1ec44e62f50b 100644
--- a/Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml
+++ b/Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml
@@ -34,13 +34,15 @@ properties:
=20
   vfs-supply:
     description:
-      The regulator to use as a full scale voltage. The voltage should be
-      between 2.7V .. VCC. Not present on BD79700 and BD79701.
+      The regulator to use as a full scale voltage for outputs AO1 and AO2
+      on BD79702, and for AO1, AO2, and AO3 on the BD79703. The voltage
+      should be between 2.7V .. VCC. Not present on BD79700 and BD79701.
=20
   vcc-supply:
     description:
       The regulator supplying the operating voltage. Should be between
-      2.7V ... 5.5V. Is used also as a Vfs on BD79700 and BD79701.
+      2.7V ... 5.5V. Is used also as a Vfs for all outputs on BD79700 and
+      BD79701, for AO3 and AO4 on BD79702, and AO4, AO5, and AO6 on BD7970=
3.
=20
 required:
   - compatible
--=20
2.56.1


--WLIoxRK3zX40VfDd
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQEzBAEBCgAdFiEEIx+f8wZb28fLKEhTeFA3/03aocUFAmsQH1kACgkQeFA3/03a
ocXvywf9EXzmY/ALihqbYOQVqHEwdtcFMPpPtVT88jNZlJFpsWW4eYMaLVYb7OB4
m5qDuaHfpnd14Q5zFzvSd+LiMhZwR/2wW+od+/87hmCguPBzBd260+ajfWc9qLiu
w+LUpLUHV8shh8tFIx2QrjA16roDImPOyEZlRCukTJQKE5AXxKs+y28a7sWp98Ps
04ypeCfVPQ/cO6W8LE5QRVm1FmGCLEe28uO03S3Z7JQeCe3guiHsEZ4LO5TW5LAU
aSPG0ZOQN5kdHdLJynQ5Ddk5zqQ3nsVvFD0QMp94FwrCUpPcI7SFMimmT3aUXuM/
KxHqxNmUwMOTkQeSrRw62yINNIyZZQ==
=qEX6
-----END PGP SIGNATURE-----

--WLIoxRK3zX40VfDd--
