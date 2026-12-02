Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211962;
	b=KB8QWKD20Y7jqEP++3c5MwA96UtmKRDt4uxQ0FmcXYjYziMc3KknXQnZZ9FIHDwbARSE
	 ZtE2mYotCxxVpTWSIrzLPbUp9pv0QgY3bDFE3tCovX7vSo74jORluhpkNAcbVNr0cjsL/
	 B7/Tj8IZ1HO+s/OeRtf/QqhoiogxkNVh6BY+jfdrdt1AVpwq7HO3qlQrgV8qObV7lgpFi
	 rOySe7hY+I38OljSRB2rOqkV8RgUlwF5dO+Rt00EmNkuU0AceSTZhdzBlSGUh+QqokDWi
	 5QjZF618PAIZuPvZfzOi15OKdoeKpQxATQYYE/JnQKO2KnEcroAIfLVw2Bgyvm64SXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211962;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=C5x1BlowVymLJKuWPu+5kCbQhQ3D7SGmuuG97gdBMTQ=;
	b=wWy6K1UIuPPXdFYQYQeMapU7fa6y9nPGaEXXutFBupANHkf8fmwtNmFuA0JTp5jVXxdc
	 fn8hyrNs6MYph2vGMAi7x0KtGri7/mtzYfskSaK8u7puoSV3u7m/urB+F8m/du9oUcZgH
	 cUfQ5lrexyADAAcEtPKHpVi3KyuOAeNHPlEHJYGDQj35PQtDuRRyMn6HdqLGyrMlatHEF
	 8PDYI1N75UVj19zgvUOiGqPdZjsabdS0iLYJZPdU3dvBJPU9HzLNEYGHmZvBXrCzR7eV5
	 exjTrqSLwtQAB7LYmong9KRYbRXv98nR7K3N7WK5i5SvS4aISerkPZN3Dh3irv9oV7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W36t6yDA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E335606A330;
	Wed,  2 Dec 2026 11:46:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W36t6yDA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECD9E1F00896;
	Wed,  2 Dec 2026 11:46:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796211962;
	bh=C5x1BlowVymLJKuWPu+5kCbQhQ3D7SGmuuG97gdBMTQ=;
	h=Date:From:To:Cc:Subject;
	b=W36t6yDA9OcxkzPELfJIcPZMMvIJ1tb3BWTebagvZc5BHUDmNOOvknVestvuIis3l
	 Po4CLqB8d5HHR+jgXlcl0SOOtPk0ljuUw5GGplgxdijfrcb8QecxmkCY7iw4DaWxlm
	 JnatZnpyubHNbOPddKxatWkw9GSrV6Oz7OWZ7YT+wg1SXtTBCBKgFEtFgPPskJki2G
	 ESY7OiM2TrX3cUlEiD7XjxQPFSuW4NXz14LBgHvfiSDlFuPZXXouNIDOmXGV4WHtMA
	 ElSfn+taGLUbhu2c+FAW8wIfNDNcva/MtXK5E2VhzOEE7xaqPk0oIIXvuAgeTgWIFn
	 Lp1xfSGctE9gA==
Date: Wed, 2 Dec 2026 11:45:58 +0000
From: Mark Brown <broonie@kernel.org>
To: Brian Masney <bmasney@redhat.com>, Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Missing signoff in the clk tree
Message-ID: <axAE9uEUKpfsus8Q@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="uIXiZsnrO/jSVO4H"
Content-Disposition: inline


--uIXiZsnrO/jSVO4H
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Commits

  6fe7aa32b1063 ("clk: mediatek: pllfh: clear state data in mtk_clk_cleanup_pllfhs")
  a3ef44f33667d ("clk: mediatek: Move fhctl_parse_dt call into mtk_clk_register_pllfhs")
  2def5260f4be1 ("clk: mediatek: pllfh: Add ops for PLLs using set/clr regs")
  4587b6170ea5f ("clk: mediatek: pllfh: Add configurable clock ops to mtk_pllfh_data")
  7cbf375f78def ("clk: mediatek: pll: Add ops for PLLs using set/clr regs")
  b7285135ac890 ("clk: mediatek: pll: Add PLL stabilization delay definition")
  efa27fb633420 ("clk: mediatek: pll: Factorise pll power on/off sequences")
  696eb5f8af066 ("clk: mediatek: pll: Add BAR reset register offsets")
  e998b6e82a481 ("clk: mediatek: Harmonize mtk_pll_fenc related symbol names")
  294637d60bc0d ("dt-bindings: clock: mediatek: Add MT8189 system/base clocks and resets")
  dc3a6ae2eeab9 ("dt-bindings: clock: mediatek: regroup MT8195 dt-bindings into MT8186")
  833dc5fe7832f ("dt-bindings: clock: mediatek: regroup MT8192 dt-bindings into MT8186")
  09b156611b0a8 ("dt-bindings: clock: mediatek: regroup MT8188 dt-bindings into MT8186")
  3b372542144aa ("dt-bindings: clock: mediatek: reorder MT8186 compatibles")
  cb47a7976bb5e ("dt-bindings: clock: mediatek: Make '#clock-cells' required for MT8195")
  1a2b86804febe ("dt-bindings: clock: mediatek: Make '#clock-cells' required for MT8192")
  51928be3081a2 ("dt-bindings: clock: mediatek: Make '#clock-cells' required for MT8186")
  24bf5189aadf3 ("clk: mediatek: Reserve missing MT8516 top clock IDs")
  8779893558124 ("clk: mediatek: Reserve missing MT8196 MDP clock IDs")
  afd8231b5a434 ("clk: mediatek: Reserve missing MT8173 topckgen IDs")
  3ccbdb37d10af ("clk: mediatek: Reserve missing MT8167 clock ID")
  dbed26f4c4895 ("clk: mediatek: Fix MT6797 clock onecell IDs")
  8dcfe9e6b3cc7 ("clk: mediatek: Fix MT6779 clock onecell IDs")
  336f7db3af40c ("clk: mediatek: mt6795: fix the FHCTL DDS mask width")
  351444cd006ef ("clk: mediatek: mt8173: fix the FHCTL DDS mask width")

are missing a Signed-off-by from their committers

--uIXiZsnrO/jSVO4H
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsQBPUACgkQJNaLcl1U
h9AY8wf7BPY0htVU1ElHZ9lKHQYwq49H0pRVugLDTGEIo2tn1naz0K4bWgMWSwDs
4ADawwZF1QDbn543HsFz0rO+92oP4sVXvir8yHPIJCamvVzbfb4OsX7Ws1MDWDOz
N2uQhFfzSx/8N5S0KskGOOMO4sjkNc2WYnQ1SIBRiDkrOd95sFSdzZ7jMtLjuX6s
cPTn9ATX2G5lI4y4Teh2QUBlPA0w7MhWn/KunNB6+syTfUwb8vCdzhmFwdYQOCH0
jKtXRQJIjWMSXWCGiAxyQHLBdtEhusqF2azsCvLG6ce4PyJ0xi7LeLSlf0RvLgzU
msv73cybN41osq0wVJyE/+houCCv+g==
=CoUC
-----END PGP SIGNATURE-----

--uIXiZsnrO/jSVO4H--
