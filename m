Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796064270;
	b=szka2ban3RZsB2iG3jsdfHUakwo/sswVX1J84rFzL7/8yhMpFZuQNCpKtCHjCVfusUl5
	 WuQhw6Mvk4qmf7XiV73odQUOk5gLmLmw+9SgzSRpozvaIOE36mysXMOlb2SxjlFg7TIOC
	 /DMSjKN4kbyB/68XbFbnqQPnrT1BNqDGxZcX5y2C9GMps2wpiCve9k1XfGutpytf9oE97
	 gwvgpQqpOLc4WT8+RS31Uc/YPrTMtoy0Pem3jehM1iRzl47u2Ry3E3bgTUdYB/4g63hwR
	 FyA5HhrSyMCJ+GbRhrHGluue3Z/VrY0pwznd0odtsvtDzw/wwvYTGTh3KWGqX6SR4hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796064270;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=C6F5RPr0gL7KKRjijUG+rvSSQlzmIbei0DhJ1xWelcg=;
	b=ie4BR3PJmHASiMiKP08F6VgAh47M/xFqtKkga6ZfUFamPBcINTMsOSVKCnrGuMjpUgqF
	 fpPWnLx/eGD5HWs+PIop9GCH/kY5f+4OJzYr7MytiLJJp1BmGYzuHGMNOBVhtgMrJ0eI3
	 EhR8boaSUI2nJAW2MSyHvNtKljoQorsHgM/F9GzxN7hCI6F5IDoZ+eod09vwB3r74igEu
	 tUa3DLoXk8RELe1OvcUDEnBJh6gBADF4MYh4TRlytJZIjv7KCO8k1u3B9Fw82W+l9DJQp
	 yaF51ZGklbYI8hgQyVMhExzRnuXMAL1RGMyyMGoZFJzlR6hUc5WQelFalREa0SkIdPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WgZd9O7Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 788B2606A31C;
	Mon, 30 Nov 2026 18:44:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WgZd9O7Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CE951F00898;
	Mon, 30 Nov 2026 18:44:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796064270;
	bh=C6F5RPr0gL7KKRjijUG+rvSSQlzmIbei0DhJ1xWelcg=;
	h=Date:From:To:Cc:Subject;
	b=WgZd9O7Q4Jm3pIpMpQEcuX626DrOXNT4WNVv0Xzz95eHhWkXCdth0hztXmbQhxuxP
	 Qorh9JPxv5tPDWb5h4Y1TbU6PVmpCQXG7dJXteVBQfgJc0e8jubCrzBh3/2qt9V3Be
	 4B4/1zS4UwqqHzJS36AoZZxlXRCfNXWxIYILT3SLultX9cK7w3wwut0YBXMZAq6IAR
	 KpomnlXqq47bRHqpokGEaxApwl/VqgHZpeD2pZ4ZT4TdHBpY3lqOrZ1FdUlDGO1e0F
	 4VOF835lhzBeU3WCgjPs3JJ7aAywd5B66/t47Fyvao7YK+Rzn9CVYMcW2f8Xz/qyTm
	 H7hBBCoa3dSQQ==
Date: Mon, 30 Nov 2026 18:44:25 +0000
From: Mark Brown <broonie@kernel.org>
To: Matthew Wilcox <willy@infradead.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Masahiro Yamada <yamada.masahiro@socionext.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>
Subject: linux-next: manual merge of the pagemap-headers tree with the mmc
 tree
Message-ID: <aw3ECYGwmgMSuo2i@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="605ED6GQd98aoJvM"
Content-Disposition: inline


--605ED6GQd98aoJvM
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the pagemap-headers tree got a conflict in:

  drivers/mmc/host/usdhi6rol0.c

between commit:

  a81f5e60cbb70 ("mmc: usdhi6rol0: remove driver")

=66rom the mmc tree and commit:

  720c3726e164b ("drivers/mmc: Remove pagemap.h includes")

=66rom the pagemap-headers tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

[Deleted the file]

--605ED6GQd98aoJvM
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsNxAgACgkQJNaLcl1U
h9A7TQf+ODFi6cm/kgSejC6MNBY5HsaghuPDwk3Zkiba+xyMZq++qN/iACKvydhJ
ZAJwIhmRCRaikIE8L4Gc10zvI/WON0gxYN9q8vCP5Irf9ddqRBKIbAcIxxMXSxxS
PUEJ6H2lphWIYUM13VsmY3yzhty/oWgJGdvMeYwRQg9Y4mHqnwL055qRZR4qQO42
ZBf65JuFsd9WJNK5TB+DmLt6R7oxPTisDdmDZJAKXHql3U+YMzh/+a7RTHGe2Oa9
9vnXbPHnnfHc0Z2J6G4weE0E+DOKdTFSfrsv1CfXqN1pl2R5rSIgAmuHNLcag2Cv
D5jSZmS9ZTAHYcMdhzjPYWvEChxulQ==
=tBh8
-----END PGP SIGNATURE-----

--605ED6GQd98aoJvM--
