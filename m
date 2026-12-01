Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139349;
	b=KapP/BJJvrQOSdzxZwUu4xy7wEiBxtB8OUf9I3aNYJseACt/RdMhvzbI9P6KWc2WBvs+
	 oKdREB1O1GYw2qFcx3zl7sifDozzmDeS0WDdor1tr4DG5M7I6PlAyB26JaxL0Y6kH3AVr
	 kdJlaNuW07CB+kWe6HGaZjqQcHyGU36uUF8zmkWwwzAoCRNaFVmsDaRaCptK5jyR+MUHR
	 RVvbr3M53UT1w8zLQPigxVfNvXigGVif9gi/7CdZcmooL+uNJsxkaXEnePwwQ5XRriLGd
	 LMzMd4qR/G5ZEpUry3HqoATZHX54bG2zYEOpd6kY1G2CGcYKyLM0fsATHiy0u8gLG2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139349;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=3SFCrIWGmC5+o1rBXmfFD+JrkeVZlC0ZEkswKyGehpo=;
	b=SKMYJy1x7OikXXYkDab2xN5C91bqLFpj7hXhWvzXMhOOuD9afTRW4N36V1axElBZHhEw
	 4eN+NLwupe4WIlQVt0ZqG++yPAWBE2b6Li/huBnVydhedyE5U8vmAwbs2/rn3drTrtt0v
	 hZLNO+41grn9nyQQscY5101qTH49m6eZ7Sreca3Burud3jSx/W/g55NjTIiYzLYmMrjOs
	 BsY36IXFKMeGU7SiqNnf55WH94aQ+BzoEQnnVXEdu7DU6cJSw6ZGywyR5sSgrmQGbHkAc
	 Cu7jZCVU0XW0Mh4EuHmJYZ4u3q1XKBaZReeeYY2rO9RUL0+STjhqs4pGm/1w5EVuSpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="a5nB/bGB";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B8EF606A31A;
	Tue,  1 Dec 2026 15:35:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a5nB/bGB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDDC21F00897;
	Tue,  1 Dec 2026 15:35:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796139349;
	bh=3SFCrIWGmC5+o1rBXmfFD+JrkeVZlC0ZEkswKyGehpo=;
	h=Date:From:To:Cc:Subject;
	b=a5nB/bGBWd9aUG6usoGUHTIZDOYaNlyM7pdGrkZsMGqtHCl3QXEVn/OW13hobiNzq
	 ZRED0oCXc55YDFmqazWq4OI5EpaW9DYQGjr8fPiHyQwAPgZjUWd1C6Th8SPOV6Zsu3
	 OOqkdtJX3t26lNpReejlNuBJp/PMawOFZQ4jwMe3uht5VHlwRA8LSvd2kY4/WGPNz/
	 hBcmeGXKY/jMHLQYSvKhm64pngDbI6d+RRD46oVtgJmkaFMyHTr+pAU3BgVqLZkKyE
	 keSmdJnzFYljVNLTZfT8XwPwcWo64Mrkzu8vjh+naSw39otQOARuSFaZX0Yhth0arZ
	 O8NGjNnM7O2bA==
Date: Tue, 1 Dec 2026 15:35:44 +0000
From: Mark Brown <broonie@kernel.org>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Brian Masney <bmasney@redhat.com>,
	Changhuang Liang <changhuang.liang@starfivetech.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Matthew Laux <matthew.laux@gmail.com>,
	Stephen Boyd <sboyd@kernel.org>,
	William Qiu <william.qiu@starfivetech.com>
Subject: linux-next: manual merge of the v4l-dvb tree with the hwmon-staging,
 clk trees
Message-ID: <aw7pUESAl0laLa1J@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="cVhiZIBZAPgesklr"
Content-Disposition: inline


--cVhiZIBZAPgesklr
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the v4l-dvb tree got a conflict in:

  MAINTAINERS

between commits:

  cab350c3d7eab ("hwmon: (starfive-pwm-fan) Add PWM fan driver for StarFive=
 JHB100")
  d856a10191b8d ("reset: starfive: Add StarFive JHB100 System-0 reset drive=
r")

=66rom the hwmon-staging, clk trees and commit:

  95c189b26efb0 ("media: add driver for StarTech USB3HDCAP")

=66rom the v4l-dvb tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc MAINTAINERS
index b70109a186585,926c9beb308a8..0000000000000
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@@ -26950,20 -26881,12 +26980,26 @@@ S:	Maintaine
  F:	Documentation/devicetree/bindings/pinctrl/starfive,jhb1*.yaml
  F:	drivers/pinctrl/starfive/pinctrl-starfive-jhb1*
 =20
 +STARFIVE JHB100 PWM FAN DRIVER
 +M:	Changhuang Liang <changhuang.liang@starfivetech.com>
 +L:	linux-hwmon@vger.kernel.org
 +S:	Supported
 +F:	Documentation/devicetree/bindings/hwmon/starfive,jhb100-pwm-fan.yaml
 +F:	Documentation/hwmon/starfive-pwm-fan.rst
 +F:	drivers/hwmon/starfive-pwm-fan.c
 +
 +STARFIVE JHB100 RESET CONTROLLER DRIVERS
 +M:	Changhuang Liang <changhuang.liang@starfivetech.com>
 +S:	Supported
 +F:	drivers/reset/starfive/reset-starfive-jhb1*
 +F:	include/dt-bindings/reset/starfive,jhb1*.h
 +
+ STARTECH USB3HDCAP VIDEO CAPTURE DRIVER
+ M:	Matthew Laux <matthew.laux@gmail.com>
+ L:	linux-media@vger.kernel.org
+ S:	Maintained
+ F:	drivers/media/usb/usb3hdcap/
+=20
  STATIC BRANCH/CALL
  M:	Peter Zijlstra <peterz@infradead.org>
  M:	Josh Poimboeuf <jpoimboe@kernel.org>

--cVhiZIBZAPgesklr
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsO6U8ACgkQJNaLcl1U
h9Al3Af7BgsATTbw4I8eg6BU+VhHdlxELv/EqbJMu8vXJXN/rxcOAgG/WTFxe5Dj
RwniybsWDu+0YKTG2y6SrF0BHpdV2ukv+HEOiTbWUcWS0m20N+6sMwC9WsFvZ3wz
U5f0jcZqYbj3MU3Oq2qzzaibzTAub5ThTo+T+UOEnfaLf9wyf/6LDXN3zIktodk/
11aBocVEEgeUYsSbNgj224of9yW/nxcvs3iTCgCwJvcRlW71EVufRQnnaQh1N7A0
MiAN3Cyn5tF+Opq8toxI8JSG9Qp9Shp2iyOqX46wng54KGJiDIg5IqQPylAS4dM/
73Xs/ZZrvk5an2C40ZQg/vJkH0myeA==
=Dp4w
-----END PGP SIGNATURE-----

--cVhiZIBZAPgesklr--
