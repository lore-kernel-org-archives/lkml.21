Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663229;
	b=sl6qfjBzUcJsvVWz1ILa0PjMnMGPKieOMrdqx8TScnS8Yy/bFWLNLU9NWl/wV8ZfFxN9
	 jEYGgreYPOlPd0SKjSb05Eswl9R/r0QSQbL4U8fWxYfkb8WSvoa1rN+3w0jOfa8IJnTnd
	 iD7IlIrGucyZHfMyRNuU/8I+WA81jgf0pqMyvWhrZ8dD49m+Z7WXbZ/q7vDqLIuUukAgi
	 D6L0/c0cwK/cXSMP56OOAJEz15Vkubf8b1Q/u90r6+QZVOwPeVRgZ+9MybwDFPsiruJgv
	 aQjZDfcjgce6qHdBdmOcTGlAAXIw5m7kXtpsVHbhAjUAsd2GpCDmzUHZxMPxkcs3XSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663229;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=EGRQ1OYLydIaAvGKd+LCrK6awGmbfAlQmvBHjcY1yeA=;
	b=xLUemdqAqPgkzEtyRrWUPpIfFz+47BJKHtXHYN5MHN0CJF3x4dK8bEnp2XYaYN8kfRu2
	 ibK4URvGTVAgPRYrM20bj2kX8QQecS+SzREsp0iT3Q3ismWYPbHGbntBwBlMrpiRpjBtV
	 laOUQZu/17bLe/nzlOi6gOMPdo0u71MIGNe9udvhwHSbJPKW200BWkZNoTMnn1u+fa6Tv
	 LWln2K9XTs1Q+NcVgKXMeyANnHzprRuUDrssikfCZPKThf/pu1nXdp02cARgq0X+OGh1D
	 pKiL1S90ozlglOLBV/28oHo6gwNRw1M1WZhbJPTifBHoU+7t3iO8Gp2RO7Z0W871z8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pf4tw6LH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01D26606A32D;
	Mon,  7 Dec 2026 17:07:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pf4tw6LH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95FA71F00A10;
	Mon,  7 Dec 2026 17:07:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796663228;
	bh=EGRQ1OYLydIaAvGKd+LCrK6awGmbfAlQmvBHjcY1yeA=;
	h=Date:From:To:Cc:Subject;
	b=Pf4tw6LHQpQGaQJ9Mq/hIi6rt60wMAlc+ajht0tOhG0XJethO6aYEvKmWehNfV1YE
	 c3t9OMOxHGmj1g/ci4HZcfYo9XU2+k6kSCuBLcp9vJ7mAWEBCXEHOoZ9hr4vCGtqWn
	 A+rwAD9niKDWp7xzK6k8wFBdkPUca0F+wsfraMJH7Dqc2+oLgqnc0DnsuoV4g2dUKg
	 GN0r/I7mlmLiPI6mH+lR6QxQg7TBavlYYRfoN2HAsvQG7KVI6LSph6eQuh0Wbjcbsl
	 TdMsORUucBdlP9x6DGx2Et3bJT7WHhzQlWvZAWbSRON5xfpMlDwnMG42q4htDiV7Cv
	 /gP7uRozVZ55w==
Date: Mon, 7 Dec 2026 17:07:05 +0000
From: Mark Brown <broonie@kernel.org>
To: ChunAn Wu <an.wu@canonical.com>, Greg KH <greg@kroah.com>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: linux-next: build failure after merge of the tty tree
Message-ID: <axbnubwZEwq3UnyG@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="0ny84t2tlaBsrEcy"
Content-Disposition: inline


--0ny84t2tlaBsrEcy
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi all,

After merging the tty tree, today's linux-next build
(arm64 allnoconfig) failed like this:

/tmp/next/build/scripts/mod/devicetable-offsets.c: In function 'main':
/tmp/next/build/scripts/mod/devicetable-offsets.c:63:50: error: invalid application of 'sizeof' to incomplete type 'struct serdev_device_id'
   63 | #define DEVID(devid) DEFINE(SIZE_##devid, sizeof(struct devid))
      |                                                  ^~~~~~
/tmp/next/build/include/linux/kbuild.h:6:69: note: in definition of macro 'DEFINE'
    6 |         asm volatile("\n.ascii \"->" #sym " %0 " #val "\"" : : "i" (val))
      |                                                                     ^~~
/tmp/next/build/scripts/mod/devicetable-offsets.c:222:9: note: in expansion of macro 'DEVID'
  222 |         DEVID(serdev_device_id);
      |         ^~~~~
/tmp/next/build/include/linux/stddef.h:16:33: error: invalid use of undefined type 'struct serdev_device_id'
   16 | #define offsetof(TYPE, MEMBER)  __builtin_offsetof(TYPE, MEMBER)
      |                                 ^~~~~~~~~~~~~~~~~~
/tmp/next/build/include/linux/kbuild.h:6:69: note: in definition of macro 'DEFINE'
    6 |         asm volatile("\n.ascii \"->" #sym " %0 " #val "\"" : : "i" (val))
      |                                                                     ^~~
/tmp/next/build/scripts/mod/devicetable-offsets.c:65:39: note: in expansion of macro 'offsetof'
   65 |         DEFINE(OFF_##devid##_##field, offsetof(struct devid, field))
      |                                       ^~~~~~~~
/tmp/next/build/scripts/mod/devicetable-offsets.c:223:9: note: in expansion of macro 'DEVID_FIELD'
  223 |         DEVID_FIELD(serdev_device_id, name);
      |         ^~~~~~~~~~~

Caused by commit

   d3b245616fff4 (serdev: handle devices without an ACPI or device tree node)

I have used the tree from next-20261204 instead.

--0ny84t2tlaBsrEcy
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsW57gACgkQJNaLcl1U
h9B5dAf9EvqXldfuvmJDfph4S5IIWpV5IVvgPraC3z9kbPDYhJgGsvpdaiB2IREK
sWiacHE2+tdmezfwWtzJSUDtqZWhzMY7qE0vIwKLdj5upivz8oo3cp9Tr8XpnoMm
Z85zK3ah8p24LK8/jVJDV5ORcEd5vE+wO1PRmWGj8hOmXELSNE7MZmlUGBgSdo2P
vOVYWBKVZjjaCBgRmzVFWE1C8l+w1TdnQHexQvkod/zZVeAGeSGfhd8K0+eZop9P
q7KUtw5eBBF81cp6fZNaOM9FaG1APQtcq/SUO8SIiXjhueyjXUsgP1TKxnfg4jaw
cfwcM1sdjohRoO6roi4jJmYe2BUSrQ==
=ZA3m
-----END PGP SIGNATURE-----

--0ny84t2tlaBsrEcy--
