Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128785;
	b=xyGL7qipIsC07uCXW0Bh8WkbbrSsy6uySb+aoSz7cnBzSOftBiCbZlB/xA7CHsV0kchD
	 DfzkSXHK7AYqQBDMTlYMHj8F4+srgeygsFnqu4jg/+JelovmilV72Mgm7ww3pw6jQiPUN
	 WKo94Ys4QbCrA8l6fTIJzSVOB1x8tnByLQ/6pbJmPiYRd3FFh6NlPZApk93hmVxNboreO
	 XVnbYS6AGaivFmMLMXyMpLx9th0tEnmmFJzJqY+YXyQVnqAUPlIkWatMGSwK3cDs0XICI
	 tkjMDXd+0GC+EVohuap2P+K8R2asnPueEQiQtiuRvyXBoDX7vs2KDTXw0c/JcmTHfcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128785;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=KtZzUT8Na5DgSOXk2kwM2h2En9KCgr2cpVcnSGRsCbs=;
	b=ULgA/ThdSci9IYF0+jnF1yA8UAKSha9rcZDYAjWePyjAYRVf7LBcv/xaPuRO8nIdBm5n
	 L95Ya9+DB65sEq2aQLpItVnqc+ReikmFAdIJf0crPdaHx3EnPIafaPu4s1YxeI5t4NltO
	 Z9UiobJHBtscVqVhcfGCU9PKW0maPYsDC95CRea4xgMwsFNrZIv3MQsuVrjPejo4uMdOY
	 ti3nnR0GT82ZWyh5yrYABLfvSSlSbuRDpwH0M2orqzRvnpCZuBCC7NUlFsuliKhgWe8FG
	 Bu77aeGsfZwsCcU086XR2kA3r+bo4Q/YrNgSZ87GMPYR/707UUrmCDNTUQJemPI4U0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="g/t33q4D";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E7D6606A31A;
	Tue,  1 Dec 2026 12:39:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g/t33q4D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD7DE1F00893;
	Tue,  1 Dec 2026 12:39:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796128784;
	bh=KtZzUT8Na5DgSOXk2kwM2h2En9KCgr2cpVcnSGRsCbs=;
	h=Date:From:To:Cc:Subject;
	b=g/t33q4DoE8HauEZf3kzF4TAKI5guw52szYoksSIx2lNOqDNl8ULBt57P12BYidwt
	 pffPUQZwSO8imwA4zPiyv2wcGM6IE6n85G+yt/72kVh4J3eh20pwgtW0GkaSboECQY
	 BJXbLNGDStDJYiZCRiGd6HiF7aZINlnN0oneNuGUSv9tA2/0axr6QII1aPU4aCEGSb
	 uDQcIZFarQKVxl1rdjHHXw7KKP/OlZYuJqTY/r6HyZm6uE918kMLtAekgm2AFFLUAy
	 7QFwq0SB6KvXRCJV7dWuebyQeS7HciSP8FVX9jqc9q/bF9UDe//Oy/9FlGfvbz+JSt
	 HRZQLxFk52V4w==
Date: Tue, 1 Dec 2026 12:39:41 +0000
From: Mark Brown <broonie@kernel.org>
To: Florian Fainelli <f.fainelli@gmail.com>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Missing signoff in the broadcom tree
Message-ID: <aw7ADdiTqkkn1l3Z@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="+y6F6y10jw1njHRF"
Content-Disposition: inline


--+y6F6y10jw1njHRF
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Commits

  ebb973f676d9b ("ARM: dts: BCM5301X: enable GMACs in boards that use them")
  d3d8e8af97995 ("ARM: dts: BCM5301X: use gmac2 as the CPU port")
  0865a76d8bf02 ("ARM: dts: BCM5301X: DIR-885L: use gmac2")
  80159651dcbc6 ("ARM: dts: BCM5301X: Archer C9 v1: specify switch")
  698f76a49e621 ("ARM: dts: BCM5301X: Archer C5 v2: specify switch")
  59fc0afc41329 ("ARM: dts: BCM5301X: WXR-1900DHP: specify switch")
  81c34030324ea ("ARM: dts: BCM5301X: WZR-1750DHP: specify switch")
  c675f4592eae9 ("ARM: dts: BCM5301X: WZR-900DHP: specify switch")
  73c21d1f518f9 ("ARM: dts: BCM5301X: R8500: specify switch")
  84d3455300f49 ("ARM: dts: BCM5301X: R8500: add nvram node")
  c9c3ff0c2aeda ("ARM: dts: BCM5301X: EA6500 v2: specify switch")
  4e2d92cbc6415 ("ARM: dts: BCM5301X: EA6500 v2: add nvram node")
  b72e4fac0c6fe ("ARM: dts: BCM5301X: R6300 v2: specify switch")
  1ae0c962d16d7 ("ARM: dts: BCM5301X: R6300 v2: add nvram node")
  16cd991ea3d6a ("ARM: dts: BCM5301X: phicomm-k3: specify switch")
  25a9855583186 ("ARM: dts: BCM5301X: phicomm-k3: add nvram node")
  a84997054394c ("ARM: dts: BCM5301X: EA6300: specify switch")
  49d391c63c914 ("ARM: dts: BCM5301X: EA6300: set gmac2 MAC address from nvram")
  51e5a93fb5362 ("ARM: dts: BCM5301X: R7000: specify switch")
  8436b4d0abd5b ("ARM: dts: BCM5301X: N18U: specify switch")
  96efe3ffdcb6a ("ARM: dts: BCM5301X: AC68U: specify switch")
  215b4ae98491b ("ARM: dts: BCM5301X: AC56U: specify switch")

are missing a Signed-off-by from their committers

--+y6F6y10jw1njHRF
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsOwAwACgkQJNaLcl1U
h9DEXwf/R2fsGBOiL+yfm6U+V1Geweg2p/128bBQ1vE/mFyvMJe9zru/STwm0nWn
Z7MYalWcXzyFJt1naQsBChRV2rd3BXRjHjwd4T7tEpINO086YDoLBZTvUKXzZ6bj
BO1bnAOsrtd8mXixKuZbCAF2f0m02DmZbtvjY02DpSzi9DeDyMj0fsY57fohrGNo
2NoWk3q7Ka6zsSTKXXRwud9e36zTXwpeHs+W7EZI3E5WNH/Z9GGcz+0svuuLTGWz
OitpMKZSt621ZDB8RWk8YNJEiojrUiCYmLBoP6RLvEKVYodPmOejEhAmjaGj7YL2
yKDO2FDCuYdZ5MrN67wsWVwj2sj4rg==
=/yaa
-----END PGP SIGNATURE-----

--+y6F6y10jw1njHRF--
