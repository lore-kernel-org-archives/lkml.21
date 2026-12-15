Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318684;
	b=sFhFN9rNs6F9gntc50FbPkPyc6lNIHB2QzeyM+jUYbYpoiCuFvjWUA1vkSUpSjUe1qLd
	 gwvaMXh7egk0HPrftxIJH18zaAV+wOB/0s2RixklEAlcF/lulXPVoeI06dlnw8zQXUJE9
	 axvYPculd5aiDIdtiUIxGFaqajKX0GbcvK2J8U7skPHAGYBRSw/lCYvK+AxXhrJidtMn0
	 BgqcpPdBJhmXvD30qXX3Q8BswqLRyhG0UwrQboY7r6MuLg3IEJTp0UAG2//HUW4schJxx
	 mFQsBwl9lZxKcRFvZlu/Z77XvUC3zauP7x8/dLmmjwtXg2bwECPcgZr1n7aLJoqU10w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318684;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:MIME-Version:Content-Type:Content-Disposition;
	bh=YPYKpNzezIuewOko4dJGOqPw2FZFx6XTQwzoZTx7Er4=;
	b=EVlAT4cireI9YWmVX1uYl1DseVfYc4FtdCzVAkTyMMxIuPtHC9HCjr6EgE67/EYLR6++
	 2WbJ2XB0dK9T2rO9Dy23B7fe5FmtRO0DfgdNvfj5BiEjO3Di+CLy5qbirtf6ySi60Nv8f
	 oGw49BQ3yNZPByjSD2rdw/BIqKqcxexi7RD5eFJvYLW/SdPFSiyN411hvaAVGBxKOwnY/
	 a1L/hkBOKJGDV22l/uPWRgYCCaLrjpqql1Clc16xDnxf+qyG77yeBt1Olpq6yRcQQv4na
	 W4bu3bRDuKV2CaWe/ITS2Nye5o1JE6+5AnerTt6ppCt+K/7Bs1ndM2JQQoBAaZgqsog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BSXGbQU6;
	arc=none smtp.remote-ip=95.215.58.163
Received: from mta1.migadu.com (out-163.mta1.migadu.com [95.215.58.163])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 001DA606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:11:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 001DA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BSXGbQU6
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ZtfBSjOvVi2ki0fUDvRsw9jkrhVimly0/cqek/FwhSg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797318681; v=1; x=1797923481;
 b=BSXGbQU6j2vSLY6x6qa6K4psdq0Rq6rfqDXh0qd9B5sCm7cACWmBzVWs10VjUBznPzporZvL
 dOivqZF+LPpSEQKlDJ8Q3vX0rxd6kdPs9YagTfqobJ9be5IH83Ahay5oWrIUmVq16y0dOZJ6ACD
 tUjQOX3dP1QjPaFVeW3b7Syo=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 09f5559106c4e289;
	Tue, 15 Dec 2026 07:11:20 +0000
X-Mizu-Trace-ID: 09f5559106c4e289
X-Migadu-Flow: FLOW_OUT
Date: Tue, 15 Dec 2026 09:11:08 +0200
From: Matti Vaittinen <matti.vaittinen@linux.dev>
To: Matti Vaittinen <mazziesaccount@gmail.com>,
	Matti Vaittinen <matti.vaittinen@fi.rohmeurope.com>,
	Matti Vaittinen <matti.vaittinen@linux.dev>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] documentation: iio: Add temperature scale
Message-ID: <ec8e39723be806468f66b0b9c5ce2adb97d90715.1797318584.git.mazziesaccount@gmail.com>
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
	protocol="application/pgp-signature"; boundary="tdQKM61/MMTbZ4UL"
Content-Disposition: inline

--tdQKM61/MMTbZ4UL
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

=46rom: Matti Vaittinen <mazziesaccount@gmail.com>

While drafting some IIO guide, I noticed the scaling file for raw
temperature values is not listed. This was a bit confusing and for a
second I was thinking that I may have misunderstood something. It is
reasonable to assume, that while I am unique, there may be others who
are somewhat similar, and can thus end up having that second of
confusion as well.

Prevent accumulating more confusing seconds and add the missing
temperature scale file to the list of documented files.

Ps.
I still have a nagging feeling that maybe there is a reason for omitting
this file, and maybe I missed something. So second of confusion has
already become a good minute of feeling unsure!

Signed-off-by: Matti Vaittinen <mazziesaccount@gmail.com>

---
I didn't add a Fixes tag as I am not sure if this is really a bug.
Furthermore, I did no checking to see which kernel version has brought
the temperature scale file - I just added it to the list where all the
other scales seem to be. The explanation for this list of files says
kernel version 2.6.35.
---
 Documentation/ABI/testing/sysfs-bus-iio | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/ABI/testing/sysfs-bus-iio b/Documentation/ABI/te=
sting/sysfs-bus-iio
index 2b6f57041763..35ae56b5741a 100644
--- a/Documentation/ABI/testing/sysfs-bus-iio
+++ b/Documentation/ABI/testing/sysfs-bus-iio
@@ -514,6 +514,7 @@ What:		/sys/bus/iio/devices/iio:deviceX/in_rot_from_nor=
th_magnetic_tilt_comp_sca
 What:		/sys/bus/iio/devices/iio:deviceX/in_rot_from_north_true_tilt_comp_s=
cale
 What:		/sys/bus/iio/devices/iio:deviceX/in_pressureY_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_pressure_scale
+What:		/sys/bus/iio/devices/iio:deviceX/in_temp_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_humidityrelative_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_velocity_sqrt(x^2+y^2+z^2)_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_illuminance_scale

base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
--=20
2.56.1


--tdQKM61/MMTbZ4UL
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQEzBAEBCgAdFiEEIx+f8wZb28fLKEhTeFA3/03aocUFAmsg6AgACgkQeFA3/03a
ocU1LggAyU95RcTFmqsjTCYjY2tL+HGLszbYxw/mzTDTtc6HFlauZ91XPdElOo2e
WPBjifzuvdaRsCMbO8/qQN2TCh0GqgCzR/CijgUQe2W4HrAWUX3HNC8fduIFp+5v
FfTOxv9LrpvCMwXOtAir+A18EM2C669YB0FpfbXqbv2BY/p8Z0Z+BONYh8oBi+7n
JdS8mgxK6qRnm+411F+QAMvsol/ZxJX9Vgse36UPTREfuySDzLC4iptdlN2P/twS
/W75zAhYhyMJkNekTRMgyMZ4wDXUO1R60cvoIQw/XluxoOHaJeZIxxxzS8S8+XYQ
3Sw0+qXPWa//jhYnce4+799BRjSBOg==
=iJST
-----END PGP SIGNATURE-----

--tdQKM61/MMTbZ4UL--
