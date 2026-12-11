Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001224;
	b=YMy33FeQre+z7DAOwWI/1Pbpjq4plZDbM8bwwBqR7+Wev3vRQe+KW8bDVNvlEGtEteyg
	 GSQXz6OpOkAVxxdQL4sPVSLA6lezJCp86br2aLu536uS+0IcFzFyyNmdo5gdIWeAVQ0Mk
	 lLYjvVkxq+vWjOBDeJEZ559gwcz8Wa+DS8iR1aA6SSLk7x2lEtwuqaBzP+sFvYWu9bH6z
	 NsUc/cyXFxm96H2WKnQgQb1Z1CrowT9rc1tRyuGK3iK/DhYLfGVEyF/Fyh8n+eMrBbd50
	 rSjCNTTs7TCdXc+LxpvSo+3LobGFenedAn5nC5VqJDJXEfjmEa6L6MCoU8F38EuCTCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001224;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=m3BxHaiNmalnwhfZc7tOsYT6WdKxRRJ4jIIcnuHJZDQ=;
	b=4E5MlMDwiiQBE4m2C7JWUfh8x5W58O/RblYLgBDWNaoNfAzQmQXdUjMJ8wwDx/KRTqPY
	 eylQR9kDekC65xJgWAb9eaxBmFd8jDrIEWPan644+mN5+0QA5nmFZJByYShUCS51s4e5v
	 OrK2wmgD+FATcVcp2TzhhGdAqNyfnDav7SoMYU5RrXH46ss3hS9Wwt/tPzi/79tMiR/AJ
	 oHw2yodNF2/hdfSePPqe6DsdRrHxvXho9TbnnyOaewFcpBQDQ54SCqxo9/EpFdZWROG2G
	 wNrw6eTUE+t0VQ9qefzsA349jQqs+UA8GWxgsIKLkHA+a0x6LcwBqaEV+eHRRj/Te3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nfVyOqQv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDAFF606A329;
	Fri, 11 Dec 2026 15:00:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nfVyOqQv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D61B1F01562;
	Fri, 11 Dec 2026 15:00:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797001224;
	bh=m3BxHaiNmalnwhfZc7tOsYT6WdKxRRJ4jIIcnuHJZDQ=;
	h=Date:From:To:Cc:Subject;
	b=nfVyOqQvVEUjCYu/Uz1Z7P52pXA7Dve//rnKv2tBJ824RXG9fT42QkNscQIbN9Od8
	 aq3YLlXziICgeDD/l+vJ1JaI4YEDxm6R6A9Bg2BW9DL/NGbcBiocwdTB6U3zCq40oy
	 jW196u+XyIg/nWmQ8F18BCchBVHn9DkLTE6dxEn8V3BQj5MVfyQdqCIFOI+KHiO5l1
	 KxyQSr0aPoaM1ZsSGaGcNmfkuBVPQUKaPibhshGqTGGp/6pe78mlLMervABpmJilnu
	 8ZeFRwmYwS8KCTDf9tJ+6Smtm5u3Am68fs5D0XOiZ0M/dHXPSMxceoksrR0EgB63lu
	 92e4C4OUNqLsQ==
Date: Fri, 11 Dec 2026 15:00:20 +0000
From: Mark Brown <broonie@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: Joseph Telaak <joseph@telaak.dev>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Subject: linux-next: manual merge of the pinctrl tree with the mips tree
Message-ID: <axwQBFh2iXtQodrn@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="2MrsxRVVeDREkv9+"
Content-Disposition: inline


--2MrsxRVVeDREkv9+
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the pinctrl tree got a conflict in:

  MAINTAINERS

between commit:

  28a75aacc4d85 ("dt-bindings: mips: Add Siflower SF19A2890 based boards")

=66rom the mips tree and commit:

  39945b2be2324 ("dt-bindings: pinctrl: Add Siflower SF19A2890 pin controll=
er")

=66rom the pinctrl tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc MAINTAINERS
index ec42531344b24,fd455958fe721..0000000000000
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@@ -26192,16 -25790,13 +26205,23 @@@ N:	sifiv
  K:	fu[57]40
  K:	[^@]sifive
 =20
+ SIFLOWER SF19A2890 PINCTRL DRIVER
+ M:	Joseph Telaak <joseph@telaak.dev>
+ L:	linux-gpio@vger.kernel.org
+ S:	Maintained
+ F:	Documentation/devicetree/bindings/pinctrl/siflower,sf19a2890-pinctrl.y=
aml
+ F:	drivers/pinctrl/pinctrl-sf19a2890.c
+=20
 +SIFLOWER SF19A2890 SOC SUPPORT
 +M:	Joseph Telaak <joseph@telaak.dev>
 +L:	linux-mips@vger.kernel.org
 +S:	Maintained
 +F:	Documentation/devicetree/bindings/mips/siflower.yaml
 +F:	arch/mips/boot/dts/siflower/
 +F:	arch/mips/configs/sf19a2890_defconfig
 +F:	arch/mips/include/asm/mach-siflower/
 +N:	sf19a2890
 +
  SILEAD TOUCHSCREEN DRIVER
  M:	Hans de Goede <hansg@kernel.org>
  L:	linux-input@vger.kernel.org

--2MrsxRVVeDREkv9+
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmscEAMACgkQJNaLcl1U
h9B8rgf+MAbPkAuLjtqc5Ree/JZQfTn/x11R8DnUSE2pn1luR+9E8eIqVokU3C/I
6j0jeR53M+xh3j/IrtEAB+EZ/gL4obdD5e9e/ToxyL5OOGqvWJoU6kSL74eBL3y7
ifrjB2Ea6f/gWBtBOGpK1mMqfsedtmnMjV4tHU88D433ir4JRKu2FyQbDwUf00BG
XS177lbsVB/mZ8dn07IZ/7qIrvPz/aA1Re9SdM8709CHTlTgimMtOhwFSJH5MF42
ggWY4eDusP2W8zw/3DCwbsc/YrmcasY0RL/Ey+1ahvAbOrHzwmsO0tRZcvIbzQ5i
VqSnHOYodNMWQj91mEb2DsJ8pzewIg==
=hl0j
-----END PGP SIGNATURE-----

--2MrsxRVVeDREkv9+--
