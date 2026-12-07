Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669386;
	b=vsBMAmu2QgYdy41IQmwDHKoIY1ZqFLQj7w9ElErObH3UxHHbH5EL8kE/Oflh09wmjeGb
	 O+W0cARK5dIBSKCFeWGVycQMM0O4SzIZCL0HYCwiEvwcWjCeyJCV3uXJXcIyquH9VfJHJ
	 JO0sJ6VvHI5UptaizQngqsw3ZLl132u/2KOTr9ANdOoiPi0fYo7iJfWx7ruLCLMlSb59h
	 Y2Ub4UsWWERyfN6DSobyKyV5yCYeStn9eYtXeigxaPoO0b5oLJGZnSmbBnjGEZKofGqis
	 0DrKoHzVF/A9O0nphaDFScjgtUcrteuuX0QfN50B+H/KZ+miYWYk8v4Z0qw9WXwfgMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669386;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=JAbs1MSsqqEo+LcN++d01whDUH1BTS2EUJJ2ThBAn0A=;
	b=z370eVmIDLfE+hbCWh0nyCb30sTtNVhF5A83no37809r/6UANXvoeVADDsBg46McQI7U
	 4kU9RaGiGwb9ZGolMtx0fhFpQGFrT5DtDahnetDGIYOH3l0mTMpYwEscKrB2VNMzNJ9QY
	 RSqQorfcb+eUEZe8Yl5DtM+LmjfZvxwIFFxISquLLaFHTU0LWAyx6J2Tk9gHBOKAX/AyG
	 pCbSZnxaoHN79wIBtRixsXh7KQFYbRrfwPLoTh/+R3Jj+z3/nzGeNbCXt+PiLGBfVO4FB
	 mNFL1p43vQ2zcQG4D5mhrB79EbHiuQsRavCrLG/JJ6LP2iO/QJKNRIJ4AiaT3nFooBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ksICVrKL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32B23606A338;
	Mon,  7 Dec 2026 18:49:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ksICVrKL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C69AB1F00936;
	Mon,  7 Dec 2026 18:49:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669385;
	bh=JAbs1MSsqqEo+LcN++d01whDUH1BTS2EUJJ2ThBAn0A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ksICVrKLvYTGHF2aNbDVCn4aBCmnQDneEKNBxKHFKHj0hE+M8TWbLbg0/J+erONlO
	 hBFPvlGKSRhjcpv7lHi3dx6I7cL6fSsIp6N3M2jhDBj/GEx9kbipqldiCxhTtTMXcp
	 8eJEiQlyTje9R8gxTDIVZTluT0TsXC1TL9Gkh2LiHSXpdRW5u9tbRCZutgWtTRyrv1
	 mT0XWltJ8L/s50OtknN3Nk8sQdinqEWeKgpJAp0ZZNiuFKeVQuOyTsb8JWMpFqV3AB
	 vTO6VppnJsc561OW2iiakDPZL59dEVxF6aI/85CWGv0b6H5woyghuaRfOkg/KDYF1x
	 13rSVWb64MAyQ==
Date: Mon, 7 Dec 2026 18:49:42 +0000
From: Mark Brown <broonie@kernel.org>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@kernel.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, linux-kernel@vger.kernel.org,
	linux-next@vger.kernel.org
Subject: Re: Missing signoff in the mediatek tree
Message-ID: <5cb58689-7317-4e8b-8b0f-66f10ef4ce7a@sirena.org.uk>
References: <avw2yoxCfKfHK9Hv@sirena.org.uk>
 <a7337b3d-2621-4c68-b165-904f7b88e4dd@kernel.org>
 <4388067b-a139-4893-b5b6-e4604404d66e@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="CjZZfu5ymXHmCoK+"
Content-Disposition: inline
In-Reply-To: <4388067b-a139-4893-b5b6-e4604404d66e@sirena.org.uk>
X-Cookie: You can't get there from here.


--CjZZfu5ymXHmCoK+
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 23, 2026 at 06:21:18PM +0000, Mark Brown wrote:
> On Tue, Nov 17, 2026 at 12:50:14PM +0100, AngeloGioacchino Del Regno wrot=
e:
> > On 11/17/26 12:13, Mark Brown wrote:
> > > Commits
> > >=20
> > >    af557feaed1f9 ("clk: mediatek: mt7981: fix "emmc_400m_sel" clock m=
ux sources")
> > >    6fe7aa32b1063 ("clk: mediatek: pllfh: clear state data in mtk_clk_=
cleanup_pllfhs")
> > >    a3ef44f33667d ("clk: mediatek: Move fhctl_parse_dt call into mtk_c=
lk_register_pllfhs")
> > >    2def5260f4be1 ("clk: mediatek: pllfh: Add ops for PLLs using set/c=
lr regs")
> > >    4587b6170ea5f ("clk: mediatek: pllfh: Add configurable clock ops t=
o mtk_pllfh_data")
> > >    7cbf375f78def ("clk: mediatek: pll: Add ops for PLLs using set/clr=
 regs")
> > >    b7285135ac890 ("clk: mediatek: pll: Add PLL stabilization delay de=
finition")
> > >    efa27fb633420 ("clk: mediatek: pll: Factorise pll power on/off seq=
uences")
> > >    696eb5f8af066 ("clk: mediatek: pll: Add BAR reset register offsets=
")
> > >    e998b6e82a481 ("clk: mediatek: Harmonize mtk_pll_fenc related symb=
ol names")
> > >    294637d60bc0d ("dt-bindings: clock: mediatek: Add MT8189 system/ba=
se clocks and resets")
> > >    dc3a6ae2eeab9 ("dt-bindings: clock: mediatek: regroup MT8195 dt-bi=
ndings into MT8186")
> > >    833dc5fe7832f ("dt-bindings: clock: mediatek: regroup MT8192 dt-bi=
ndings into MT8186")
> > >    09b156611b0a8 ("dt-bindings: clock: mediatek: regroup MT8188 dt-bi=
ndings into MT8186")
> > >    3b372542144aa ("dt-bindings: clock: mediatek: reorder MT8186 compa=
tibles")
> > >    cb47a7976bb5e ("dt-bindings: clock: mediatek: Make '#clock-cells' =
required for MT8195")
> > >    1a2b86804febe ("dt-bindings: clock: mediatek: Make '#clock-cells' =
required for MT8192")
> > >    51928be3081a2 ("dt-bindings: clock: mediatek: Make '#clock-cells' =
required for MT8186")
> > >    24bf5189aadf3 ("clk: mediatek: Reserve missing MT8516 top clock ID=
s")
> > >    8779893558124 ("clk: mediatek: Reserve missing MT8196 MDP clock ID=
s")
> > >    afd8231b5a434 ("clk: mediatek: Reserve missing MT8173 topckgen IDs=
")
> > >    3ccbdb37d10af ("clk: mediatek: Reserve missing MT8167 clock ID")
> > >    dbed26f4c4895 ("clk: mediatek: Fix MT6797 clock onecell IDs")
> > >    8dcfe9e6b3cc7 ("clk: mediatek: Fix MT6779 clock onecell IDs")
> > >    336f7db3af40c ("clk: mediatek: mt6795: fix the FHCTL DDS mask widt=
h")
> > >    351444cd006ef ("clk: mediatek: mt8173: fix the FHCTL DDS mask widt=
h")
> > >=20
> > > are missing a Signed-off-by from their committers
> >=20
> > No idea how this happened, but it's fixed.
>=20
> Still seeing this today.

And today.

--CjZZfu5ymXHmCoK+
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsW/8UACgkQJNaLcl1U
h9A0mgf/e2QFHjgrNEe4hNIjM/PBGBaUqOvjkC+X4D1iMgkQZgxcR9nfRh+ZLnN3
sOEkDiBp+Zuxo8hVVwSjVHUBmJnfws0NrGzEOcoptv+FlNq1h6bLUyqbGkoi0DDh
f1yAkqh8vyysuNJLEGI8wnB+ZOginKeFShIMc2W7tB1SUCmMl/CKZyTylHxlTinQ
3wsSLQO5db5xmXZK+4k89FrYaETWvEqc9QbipySJTudNPIH6o+GLNolgfKKMSGBn
z8bIeSwtRbobdqyNdI79r8HEtVK/liNEURKlQNAbUO6qqxAxfFKkNt11kWVU1dcn
VxtvFrMMkCba5eDtp7J3ksDLoz7ofw==
=z+D1
-----END PGP SIGNATURE-----

--CjZZfu5ymXHmCoK+--
