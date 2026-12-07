Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635981;
	b=w0PB5sWFMiKCS5xhlxYrPnLz8DFjbvO8AdVDmbQJjM0t/JspsDAYca0/eib3G30HP4q/
	 niEoA2haNxcEQhdxoKYSuoy81AYn4to8O/Ld5+aVd3R09qCkI9Ox908FVnNmjO6LkFjxl
	 2FSauYD9oPzhBphgtvKOycxlw2176AOZEHq3ji7MDePSiwZnZxUdN2ej7cyDMGBaSzXG/
	 Y/tKsYgqmvLzRlMDwN6yXy3FVI2ZV8WcJPramvnZNfnHHUoTbCPzvkT22KwOuJA0wqUke
	 S4tRCaTpEbb7zuk5oAa010Db6X7qmPwYpF4kpg9q54Oy1/PuzskR0MlGUFA4PPNOikA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635981;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:MIME-Version:Content-Type:Content-Disposition;
	bh=ECICdr9a3dvMaMkSGoAKdnetrRi2EeupbN/DjzT6DXo=;
	b=LPNleYVz3Mnd2exyeG4T7MAhSUEPq5X7LYvJnMyFW2VXh86SoE/oGC6lkGx0EO19apHV
	 dBgPQJVsefE1p+Yf8EAH0lvF6n0PEQdsOz4ADgOZWvkpfxuJrWaPxOM0GrSKFTzvFU0ac
	 V2JjHIHBtnvLsJWWoilnHuz3g338GuVqYFuamzJ+oZtjd60ULycZh84+N1pDL9zNQefty
	 6mWCoW0lQZqZqa4Z44XG0z7yrF3uouKerhuiMSSD9UwqMjyxhVtBdrQXwn/oaXB6jPxNK
	 kh4Xwyrce+dY5ezHG3SsdkB8W1EbIPPpIXL43ryGwAKkyzDJ7q660FFAyWZfm9UaEGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=R23vE2uP;
	arc=none smtp.remote-ip=95.215.58.110
Received: from mta1.migadu.com (out-110.mta1.migadu.com [95.215.58.110])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD14B606A33F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 09:33:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD14B606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=R23vE2uP
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=gDTn+KaxcZBDC0Fg3WX+YCiZcVB3yXIweRSAgh8t1m0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796635978; v=1; x=1797240778;
 b=R23vE2uPy1e8H3MspTGePZXgZTJ9LjxSGZWqNbbY3znylpZU2waOM0FSFOtpT9tNaH7zK7ji
 zNWxur/d4PtCijhxZoRQrWgzf7ADByjUo2p59PkXjIjdezMUFqKLhOPiN30RYb4xM1nVKDYUXhN
 YQXlCgl3ajGiS8hF24bWqQsQ=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 7e1888c9350458ff;
	Mon, 07 Dec 2026 09:32:58 +0000
X-Mizu-Trace-ID: 7e1888c9350458ff
X-Migadu-Flow: FLOW_OUT
Date: Mon, 7 Dec 2026 11:32:51 +0200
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
Subject: [PATCH v2 0/4] Support ROHM BD7971x family of DACs
Message-ID: <cover.1796635514.git.mazziesaccount@gmail.com>
Reply-To: Matti Vaittinen <mazziesaccount@gmail.com>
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
	protocol="application/pgp-signature"; boundary="z3nJRLbdOU+o/KYQ"
Content-Disposition: inline

--z3nJRLbdOU+o/KYQ
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Support ROHM BD7971x family of DACs (and fix existing binding doc)

The ROHM BD7971[0-3] are 10-bit DACs which have similar SPI command
logic, channel numbering, and VCC / VFS pin logic with the 8-bit ROHM
BD7970[0-3] family DACs.

Both families use 16-bit SPI transactions where the channel which DAC
word is being set, can be specified by the SPI command. The SPI command
resides in the first half of the transaction, and DAC word to be set
follows. The position of the SPI command and the DAC word differ, (as
does the length of the DAC word).

While adding the support for the new family of DACs, I noticed I had
misread the existing BD7970x family of DACs data-sheet. As a result, the
information about VFS pin usage on BD79702 and BD79703 is incorrect.
First patch in the series is a fix to the binding documentation.

Rest of the patches add support to the BD7971x family of the DACs to the
existing BD7970x driver. The series is based on the v7.4-rc1 + driver
VFS fix, which is identical to the one in the IIO tree's 'fixes-togreg'
-branch:
7b9c4d1c895f ("iio: dac: rohm-bd79703: Fix full-scale voltages")

The driver-fix patch shouldn't be needed for the binding part as I
forgot to fix the bindings at the same time, hence missing it from the
base shouldn't conflict (what comes to the code).

I can do rebasing / split the series as (if) needed.

Revision history:
 - v1 =3D> v2:
   dt-bindings:
   - Improve commit message to explain why there is no fallback
     compatibles.
   driver:
   - Improve comments as suggested by Andy and Jonathan
   - Fix the subject line for patch 4 (add missing prefixes)

Matti Vaittinen (4):
  dt-bindings: iio: bd79703: Fix VFS explanation
  dt-bindings: iio: dac: Add ROHM BD7971x
  iio: dac: rohm-bd79703: Avoid copying chip-data
  iio: dac: bd79703: Support ROHM BD7971x DACs

 .../bindings/iio/dac/rohm,bd79703.yaml        |  34 +++--
 drivers/iio/dac/Kconfig                       |  12 +-
 drivers/iio/dac/rohm-bd79703.c                | 120 ++++++++++++++++--
 3 files changed, 139 insertions(+), 27 deletions(-)


base-commit: 0723d51fa973f0204e1c436c08a784b7b1cca795
--=20
2.56.1


--z3nJRLbdOU+o/KYQ
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQEzBAEBCgAdFiEEIx+f8wZb28fLKEhTeFA3/03aocUFAmsWfUAACgkQeFA3/03a
ocXScgf/dMb1RCwBAtQxQsfcFK5KprfyOlxJeOTLTTgpkz2ZIQJU9VK/ablVWRI/
O4/EgjXacn6NnTViSjkYsDRZsmtUjYnLRgRtslVPatwVjROOIP4m4DY1KqY7EUbg
oAOM7IULPCUAgBWVYlaWMR4J3t8dl1LtB2UcmKQ4PnFLEL9EJmLbRk7jjEBYxZ7b
4/SUnFW/N2zp+OUeOMvjB2eOrC1VZrpVlP/lGF9yig5GyGCjSdE4FOE1reMz+EaT
2LV4zvzvgNjB27T9ChlXbrdPBiqR+7fPxo06fXsQUy4djWyAq0BMGgDlPJYtOKD2
PVI6mwkw5xYF8WICx5IMcQ6ibX/k8A==
=QiWC
-----END PGP SIGNATURE-----

--z3nJRLbdOU+o/KYQ--
