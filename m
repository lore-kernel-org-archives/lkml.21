Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.127
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636013;
	b=rbe1MXLt76qn57KOd98F8iAmYJYF21RoPVhi4doSs4FigUO+p5OCZ8mg8Z9tjDqMpe8y
	 iOHStKYpiuGUhbVvMxK7xzFQarOORT/AO2/wQdf5JHY0A93zAECvUD4u3s5chEF/cEfy6
	 TAyUS2gvma15R7a97SQYqtPfvwdvrx+SiiLATf8bluNONx8pp2I7hwoE0CLWECRmWP9sQ
	 qqABiMgAaLY82VkYXchMig/UJ7HmmWb8lGELmx0lDGGRbjHe0rm09sOMdRkdd3igrG4v/
	 9ejblxFdDKPaDmJY21dPOSqvvFOEoztnmLPuIYYV+8CU8lsNpRYIz4JMSnrScgauvVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636013;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=7AQbltCDD7Nu2xPJH+R9I5n90Vn7vJ8VjzVZwYhB/JY=;
	b=r8WqZ+wL3Z37giQlrELV/mxKXJsohbYNFK5g0DFAex3CMRwKzx64Zjnlc8YhGvBDK5ht
	 miaALpKZKBBTri0Q+dyt9PrNh+Xn6Hu+WVeIymJf4cRR6PmWgyfpNisy9g4ZITaRiqKif
	 5kgGBqeivLZ5vNVXIhu0rVwqCKEj4aJ/Gs64ZZi6ce4tm0demcOoj2gt3rIpY5wfI2SKk
	 uYlMUO+Zr/yWENKJBoAwaBLHCKO8axsbUs/jmUWwDqtU0t7tfjTol3xLRz0TZ51y/KPXf
	 17u8PH2eoaT/34vxpblL+disISKbTV2Md9B790jEzvYXJH9Z1+kyk79JCqlrsCyvRvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=r2B61Mr1;
	arc=none smtp.remote-ip=95.215.58.127
Received: from mta1.migadu.com (out-127.mta1.migadu.com [95.215.58.127])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2053606A336
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 09:33:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2053606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=r2B61Mr1
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7P8eJryKLl3CCXnT7BAFFPF5ErR33KX+RzuXdhGYG+I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796636011; v=1; x=1797240811;
 b=r2B61Mr1FUoaVOJIeb25wsJ7V87XT3IAgj6P8Me/DyXUX2NZ1dqoujVxhfon9/h76vlpegOF
 vdsEB8cKAPsJtJnXC0rwAEHZnXoiyfD0MJhmuCfutbORoZUVWq6hc0thf3MyF2kMhopchAulXzz
 itVL2Ya346OIQKSXzoCiNOpU=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id ee6ef2d153b0ada4;
	Mon, 07 Dec 2026 09:33:31 +0000
X-Mizu-Trace-ID: ee6ef2d153b0ada4
X-Migadu-Flow: FLOW_OUT
Date: Mon, 7 Dec 2026 11:33:27 +0200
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
	Kim Seer Paller <kimseer.paller@analog.com>,
	Ariana Lazar <ariana.lazar@microchip.com>,
	Rodrigo Alencar <rodrigo.alencar@analog.com>,
	Joshua Crofts <joshua.crofts1@gmail.com>,
	Janani Sunil <janani.sunil@analog.com>,
	Alexis Czezar Torreno <alexisczezar.torreno@analog.com>,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/4] dt-bindings: iio: bd79703: Fix VFS explanation
Message-ID: <f78d979cd7ec6df009da2439468003c272d1de6a.1796635514.git.mazziesaccount@gmail.com>
Reply-To: Matti Vaittinen <mazziesaccount@gmail.com>
References: <cover.1796635514.git.mazziesaccount@gmail.com>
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
	protocol="application/pgp-signature"; boundary="75bLOz5yR1ZrxmMi"
Content-Disposition: inline
In-Reply-To: <cover.1796635514.git.mazziesaccount@gmail.com>

--75bLOz5yR1ZrxmMi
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
Revision history:
 v1 =3D> :
 - No changes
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


--75bLOz5yR1ZrxmMi
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQEzBAEBCgAdFiEEIx+f8wZb28fLKEhTeFA3/03aocUFAmsWfWcACgkQeFA3/03a
ocVogwgA0FVcpoxJunbqBCfwzyKZ0dDeeYGGUgaX2H0arEQb02WJLRQsq3dxcThH
Jin6GU7Qi4QgJ6ZLU46//Ix5b8R7WgwKqNkL25+tvPtNsRL4tQ24mnr5Ctfs/sEi
mBiVTWMt4ZTR/zcgO7SgN2ZraPOpKQbQElUrNFHfVixIMp8t273V4cEkogooBeUh
q3TIgkVpGh8mm5OPG8sbMifCW2442VNOYaGUeS33KvSfgFOKjlIGnCMvKLKswaPj
HZk9H6NuqriAvARjcehjyqU+wcS09xkcLnH/7LvEnEoOOi+RDmMxf1tdPmGxvMKK
NKlQJZPsXIk8xtmpFUtRde7SOQVdrQ==
=MGQW
-----END PGP SIGNATURE-----

--75bLOz5yR1ZrxmMi--
