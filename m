Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052520;
	b=zGJQLw57I9QRYGQ2cA4Xvsx13k2ErK+bixl3bxXpPcGFVFxOz08OOiDp1WK9cuvQY/sX
	 Yg7KKdMFEJpteVUfjesudvR6PFTPX/xRDAVzDnwOpoaT6BV6aeerPVyvV1DgtsAdNoTIX
	 chZsw6tetMBEp4zvEh47FwFAI0evhoWK7o2z7qIULWJyPpBiJOY8qX3bNXQiHTDwJR2+i
	 LaWHFDhixm1XzDJS3STrrcuFAQEsYE+OjvHzVAwj85GYtfDMEVrxuD7Gbw+ju4AkHbP9M
	 QdZrYNEB5+Aoo9pZ7K47jCmxBWG3u/ZhNusKx/VZl7Eku3R3Cqlds8zRBpaTrcx20NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052520;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=jW6PQr0dq0J0TvSTA95Pm++TXma4YOOwc31USpEpXik=;
	b=Sl/QbXRrsANFeDUvlY+n/KLqLL44VyzcdfACucLDKVMdmWo8Lmv+MEPw1betKTsSejRG
	 u0rDSexcwV72iNkjuwOqZOw0KRPnvR4+J5zornUkU0AN5lKx3qsvnJAR99XzlA05JAFPT
	 LXlKOYt47NS7ONBG4zlO0ktrDO6TBhleITfmwCGd4H3PTsNZq8OTO98q2KEIDJmDMfTT1
	 17YLU89bJDcZevj9bbWU2vv+rYEzfRKgHF9NlrvcOJBPOFrBvvMIB8Zc5X9XD8LOafl5f
	 eWm6GkCevWga2J45yQ4t9VAMKmG14ljpN7qoQd4hFCgGenvgT6gfVxdWmdqW5qaGlog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BOmHSVGM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AE48606A325;
	Mon, 30 Nov 2026 15:28:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BOmHSVGM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EB711F00936;
	Mon, 30 Nov 2026 15:28:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796052520;
	bh=jW6PQr0dq0J0TvSTA95Pm++TXma4YOOwc31USpEpXik=;
	h=Date:From:To:Cc:Subject;
	b=BOmHSVGMbiodZl+w2ZY5iEXBSj8pLpxTr8fBaV+AwP/4Op1FGJ6ua2AmOkg6EeHFs
	 9/Fk7+h/IMm1zLonXhdXV9hGzjQFmaF4nXZEb9luAm1f8Hp9e0FPibZItVWzKcRm74
	 Mz11kw5Z06WPWaTYTOpjYDmLflgq6Uq1/kuCobxf8VhJCqjkvQ9G04gCdZ/TbST3Es
	 Z4HxA9H1QJZyaJgszgiOKDm8zP34mdLqwGEyCBSSW3jDqUpZICFYOgWgdYYdBxdToj
	 +HmqqnxyRQNk2A+EWH3smQZQOeyl4vFYQmUbodJvDmbe5XCuMRZtzK3CHcVimlVxVS
	 BhgFLNCLII1JQ==
Date: Mon, 30 Nov 2026 15:28:35 +0000
From: Mark Brown <broonie@kernel.org>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Brian Masney <bmasney@redhat.com>,
	Changhuang Liang <changhuang.liang@starfivetech.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	William Qiu <william.qiu@starfivetech.com>
Subject: linux-next: manual merge of the hwmon-staging tree with the clk tree
Message-ID: <aw2WI5FF5UDvKTjL@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="WMvfZ3jKc5YHK7vj"
Content-Disposition: inline


--WMvfZ3jKc5YHK7vj
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the hwmon-staging tree got a conflict in:

  MAINTAINERS

between commit:

  d856a10191b8d ("reset: starfive: Add StarFive JHB100 System-0 reset drive=
r")

=66rom the clk tree and commit:

  cab350c3d7eab ("hwmon: (starfive-pwm-fan) Add PWM fan driver for StarFive=
 JHB100")

=66rom the hwmon-staging tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc MAINTAINERS
index 9732a928ff25f,4dfc57b944e43..0000000000000
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@@ -26910,12 -26912,14 +26933,20 @@@ S:	Maintaine
  F:	Documentation/devicetree/bindings/pinctrl/starfive,jhb1*.yaml
  F:	drivers/pinctrl/starfive/pinctrl-starfive-jhb1*
 =20
+ STARFIVE JHB100 PWM FAN DRIVER
+ M:	Changhuang Liang <changhuang.liang@starfivetech.com>
+ L:	linux-hwmon@vger.kernel.org
+ S:	Supported
+ F:	Documentation/devicetree/bindings/hwmon/starfive,jhb100-pwm-fan.yaml
+ F:	Documentation/hwmon/starfive-pwm-fan.rst
+ F:	drivers/hwmon/starfive-pwm-fan.c
+=20
 +STARFIVE JHB100 RESET CONTROLLER DRIVERS
 +M:	Changhuang Liang <changhuang.liang@starfivetech.com>
 +S:	Supported
 +F:	drivers/reset/starfive/reset-starfive-jhb1*
 +F:	include/dt-bindings/reset/starfive,jhb1*.h
 +
  STATIC BRANCH/CALL
  M:	Peter Zijlstra <peterz@infradead.org>
  M:	Josh Poimboeuf <jpoimboe@kernel.org>

--WMvfZ3jKc5YHK7vj
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsNliIACgkQJNaLcl1U
h9B1Vwf/fvtpnD+qCvVrndUpnyVBk4DGD0i3TKVqlH+l7wfDNvwJKpEcA7wzFKVw
z9XvLave0Nk4gcJITN0pqkEj+IjeLs48u6FL8+b25OfXcOieFygZUfIwoJnKOHR5
Zz1i0KdtLnAx66jYikdlnZuUSrnUgJKu31MBRJuPaL3pc6qole65KLcrUt2os7u1
kE5X9eGmd0f7evaW7qctc9dtHAmfujtenfbPp7E2nCcTYDxI2sHmB5uo84LoGqGf
lDbQuLH3WOKiBLDryUADEnecvKRHz3In85Jbdb+reJpfsTFPiR4pU1YtHUnjB0Ha
mtnRqblJAm1DG6JRBEfdrHpNp0a1GA==
=DwC3
-----END PGP SIGNATURE-----

--WMvfZ3jKc5YHK7vj--
