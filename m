Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743335;
	b=lDL4MMnPKAmLs3S3DoxYHhxOTAXmyGOnSNnPEmvjtIyFqaF0f50rDIZBORtOoYn5OipL
	 q5sOfbG+CyO8c6XCI6J239p+RZjVqRnw6OzkARO8yXuAa5udHgiT40dQAsEtZzDqbGDM1
	 fkM7MwydVJrqXBPFlvbbNoF1BIfwXpupWmV4IOxeNY4CQTxq0bcX0hY1IENePfgyyjUpz
	 Yae2taPkrLnojzmxFYKJndgP+f9uxF8bN4Pv+RzhFTAl4DxTniN6CYPXTMa+b0V5NensZ
	 elUQc/7wJhQ2oJx65v7LMVMW42wieZFFBC4Hv3TJrmmVBT7ifX5tx75CSLJ7SxwE6Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743335;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=iwLjxrOzpXOKhiWU6YCpF6IxtM2THZ2XTrVvNXS+Vmw=;
	b=4/2aT+nD8Hmbc5cX0pPk8Ou+91/1IuYitVbWWPDa+jJVOOLn8qxwmmN4k6nhbEY7i7oN
	 VPuf/LoucKsRM9385QWdOQeTSrcX193uGQ/vBHuF32L20hO6vu0srFIkDRBsh41ZQ0NZD
	 iJOKO2qLyWhyEmI2xJSwd8QCYrsvhB9aF+/R/UKqSh+wPIqoOKHcypj+1zrm71FRR4h0A
	 1WqMiiuYFKkfcpoJXUeZqMvrlKDR0FMtSVm/2J2fLNdTI/+H9eZOq1TzLa1ddKowGaxl6
	 WtFFyjBKNlOZr8JZYoIy0wsLQsXe3AFRMg4ZqeYTOHu7Qnp9ZXcpeU1oFwJLGivQtdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F8oyF8Am;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1019F606A31D;
	Tue,  8 Dec 2026 15:22:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F8oyF8Am
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CF0D1F0092B;
	Tue,  8 Dec 2026 15:22:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743334;
	bh=iwLjxrOzpXOKhiWU6YCpF6IxtM2THZ2XTrVvNXS+Vmw=;
	h=Date:From:To:Cc:Subject;
	b=F8oyF8AmZsEJXq5NYkohKPqnLrY5BhxdW0osHM9CewIrvE1GqXtSNm6coDaWLX61M
	 LuFm/O/N8jmsCboZa2AVSqhg0tYKJWPzqWrzhMrLKDTZSct0L1s6ezj1KrIj/oBq9R
	 ayWWGikGQMXgIjhtBSH8I0t8ooIzcTuL6fQ3lnOznOZ8ZsGYPE0Pwc4RqmZu6lv1m4
	 D6Vhs42kzsE0ye65qF5GLX8g1rl47Mh/nO9TtaHDCh0Uo0TeVENAZbkOerIjiZJ180
	 kpZUmuZCH6R7HRk9z6tJCaApvDs5jPhB+x3aMQ9EWuuF3vOxoX/ZmT0CAt3z0RSnWM
	 BFlDZKYyNaf2g==
Date: Tue, 8 Dec 2026 15:22:11 +0000
From: Mark Brown <broonie@kernel.org>
To: Matthew Wilcox <willy@infradead.org>,
	John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: linux-next: build failure after merge of the pagemap-headers tree
Message-ID: <axggo5HRgDjcvrZ8@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="Db3wGcvYL+z5ovjc"
Content-Disposition: inline


--Db3wGcvYL+z5ovjc
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

After merging the pagemap-headers tree, today's linux-next build (x86_64
allmodconfig) failed like this:

/tmp/next/build/drivers/iio/temperature/max30210.c:231:8: error: unknown ty=
pe name 'irqreturn_t'
  231 | static irqreturn_t max30210_irq_handler(int irq, void *dev_id)
      |        ^
/tmp/next/build/drivers/iio/temperature/max30210.c:241:10: error: use of un=
declared identifier 'IRQ_NONE'; did you mean 'TT_NONE'?
  241 |                 return IRQ_NONE;
      |                        ^~~~~~~~
      |                        TT_NONE
/tmp/next/build/include/linux/restart_block.h:18:2: note: 'TT_NONE' declare=
d here
   18 |         TT_NONE         =3D 0,
      |         ^
/tmp/next/build/drivers/iio/temperature/max30210.c:248:10: error: use of un=
declared identifier 'IRQ_NONE'; did you mean 'TT_NONE'?
  248 |                 return IRQ_NONE;
      |                        ^~~~~~~~
      |                        TT_NONE
/tmp/next/build/include/linux/restart_block.h:18:2: note: 'TT_NONE' declare=
d here
   18 |         TT_NONE         =3D 0,
      |         ^
/tmp/next/build/drivers/iio/temperature/max30210.c:255:10: error: use of un=
declared identifier 'IRQ_NONE'; did you mean 'TT_NONE'?
  255 |                 return IRQ_NONE;
      |                        ^~~~~~~~
      |                        TT_NONE
/tmp/next/build/include/linux/restart_block.h:18:2: note: 'TT_NONE' declare=
d here
   18 |         TT_NONE         =3D 0,
      |         ^
/tmp/next/build/drivers/iio/temperature/max30210.c:274:9: error: use of und=
eclared identifier 'IRQ_HANDLED'
  274 |         return IRQ_HANDLED;
      |                ^
/tmp/next/build/drivers/iio/temperature/max30210.c:645:2: error: call to un=
declared function 'synchronize_irq'; ISO C99 and later do not support impli=
cit function declarations [-Wimplicit-function-declaration]
  645 |         synchronize_irq(st->irq);
      |         ^
/tmp/next/build/drivers/iio/temperature/max30210.c:825:9: error: call to un=
declared function 'devm_request_threaded_irq'; ISO C99 and later do not sup=
port implicit function declarations [-Wimplicit-function-declaration]
  825 |                 ret =3D devm_request_threaded_irq(dev, client->irq,=
 NULL,
      |                       ^
/tmp/next/build/drivers/iio/temperature/max30210.c:826:29: error: use of un=
declared identifier 'IRQF_ONESHOT'
  826 |                                                 max30210_irq_handle=
r, IRQF_ONESHOT,
      |                                                                    =
   ^

Caused by commit

   748813403868b (iio: temperature: add support for Analog Devices MAX30210)

interacting with the pagemap-headers tree.  I have applied the fixup
below which I can carry as needed.

=46rom f6fe43d2985289a7076c7bd7a365352a93c9011c Mon Sep 17 00:00:00 2001
=46rom: Mark Brown <broonie@kernel.org>
Date: Tue, 8 Dec 2026 15:05:48 +0000
Subject: [PATCH] iio: max320210 Fix missing header in max30210

The new driver implicitly relies on linux/interrupt.h:

/tmp/next/build/drivers/iio/temperature/max30210.c:231:8: error: unknown ty=
pe name 'irqreturn_t'
  231 | static irqreturn_t max30210_irq_handler(int irq, void *dev_id)
      |        ^
/tmp/next/build/drivers/iio/temperature/max30210.c:241:10: error: use of un=
declared identifier 'IRQ_NONE'; did you mean 'TT_NONE'?
  241 |                 return IRQ_NONE;
      |                        ^~~~~~~~
      |                        TT_NONE
/tmp/next/build/include/linux/restart_block.h:18:2: note: 'TT_NONE' declare=
d here
   18 |         TT_NONE         =3D 0,
      |         ^
/tmp/next/build/drivers/iio/temperature/max30210.c:248:10: error: use of un=
declared identifier 'IRQ_NONE'; did you mean 'TT_NONE'?
  248 |                 return IRQ_NONE;
      |                        ^~~~~~~~
      |                        TT_NONE
/tmp/next/build/include/linux/restart_block.h:18:2: note: 'TT_NONE' declare=
d here
   18 |         TT_NONE         =3D 0,
      |         ^
/tmp/next/build/drivers/iio/temperature/max30210.c:255:10: error: use of un=
declared identifier 'IRQ_NONE'; did you mean 'TT_NONE'?
  255 |                 return IRQ_NONE;
      |                        ^~~~~~~~
      |                        TT_NONE
/tmp/next/build/include/linux/restart_block.h:18:2: note: 'TT_NONE' declare=
d here
   18 |         TT_NONE         =3D 0,
      |         ^
/tmp/next/build/drivers/iio/temperature/max30210.c:274:9: error: use of und=
eclared identifier 'IRQ_HANDLED'
  274 |         return IRQ_HANDLED;
      |                ^
/tmp/next/build/drivers/iio/temperature/max30210.c:645:2: error: call to un=
declared function 'synchronize_irq'; ISO C99 and later do not support impli=
cit function declarations [-Wimplicit-function-declaration]
  645 |         synchronize_irq(st->irq);
      |         ^
/tmp/next/build/drivers/iio/temperature/max30210.c:825:9: error: call to un=
declared function 'devm_request_threaded_irq'; ISO C99 and later do not sup=
port implicit function declarations [-Wimplicit-function-declaration]
  825 |                 ret =3D devm_request_threaded_irq(dev, client->irq,=
 NULL,
      |                       ^
/tmp/next/build/drivers/iio/temperature/max30210.c:826:29: error: use of un=
declared identifier 'IRQF_ONESHOT'
  826 |                                                 max30210_irq_handle=
r, IRQF_ONESHOT,
      |                                                                    =
   ^

Signed-off-by: Mark Brown <broonie@kernel.org>
---
 drivers/iio/temperature/max30210.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/iio/temperature/max30210.c b/drivers/iio/temperature/m=
ax30210.c
index 5f704bf9a8480..d9b5e56998959 100644
--- a/drivers/iio/temperature/max30210.c
+++ b/drivers/iio/temperature/max30210.c
@@ -14,6 +14,7 @@
 #include <linux/delay.h>
 #include <linux/gpio/consumer.h>
 #include <linux/i2c.h>
+#include <linux/interrupt.h>
 #include <linux/lockdep.h>
 #include <linux/mutex.h>
 #include <linux/regmap.h>
--=20
2.47.3


--Db3wGcvYL+z5ovjc
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsYIKIACgkQJNaLcl1U
h9Bg8gf/fuLo7k1pQ4arqW8hsfxzFQdnIiHIN+FTmToE8c6t/Wzci1u8au4iM553
bJPCBqYQQyih6W7mg64qoX+IMJSpjN6GOJ5vLl9WkguCfBSBkbAqWJgwPF+MB6r0
Cczgr2WiBW7XZeF5Kkn64oOUwRVfbhbEMrb5M+pInFn06E7FwQYiL0QZVHfk4bq0
T1usmZbE4cRnKlU1Be0f/IvUMxoa3ExRD8CpxF1R4QhX9/4MgJi97a9fMPhnsifF
u97jf1boMsclgHGxJHNxRsO8Iw4aq6RDpoHiZrDRnT+Y2ykfhjjAs7fBSc9xLuDh
GR/MKzCE2KJ5u0MTLXut3jIHc3aubQ==
=Sa6y
-----END PGP SIGNATURE-----

--Db3wGcvYL+z5ovjc--
