Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670341;
	b=ojvb/EcRFpxTBV7m1JrNdYzOOxR1dp+bEh0jlSDJ7DLiajYRJB6oFNl2tIwRRXC24fCe
	 lAga8x9UQWK+wg+IrFXMKZtCMFCS10sXv2Tthd03KW8BaEpu2pfN9z5yzdb0+Lzjuo7pZ
	 Tb2yD+M2NFAq7Xi78hAcGwV4SAmeRIAH65UZnhYuel7q7b8V+sReiywnqR6rK2axQmnMT
	 mIL6+u4AGXDxYAp7aGfr/bT7emCFK7ngMa/+i0x/lZPMKXt28kFopRgZxiPDeMh+jU35f
	 OvMYjiBe8i474mR8TnKzoalInef5kVUQWCe/KdTkjBkly+fVXLtnAF7kny1MecYSPiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670341;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=QUchYFUNiSveODDkM7Uh0JVUx/GHUHpqEdiAT8VMjpo=;
	b=19mngdQkkcfWwNOI16KeAHkbs7G82h/wDyj9oPvyn5fA7aCkaWJq+dhGo5TtO/rpqmIF
	 zgHBU0E9vlpBet0l4cxl4Um9YLkUsSe+i/a54pl2bGu1gWEvTvCP14i25nwpxV7SAf+Ki
	 TMlIF2sT09HqOo6MW2TspWaJ0HSQGA/tT59cLq+u9O8S1fgfYsirWWT8wyZwyU6il/Tkq
	 13UVnJFm3a6f8sAykzzLdqUPn13A3eIJTEFE8IxB7WoUYvWAJu5SUc3t9W36mHz2A7SnC
	 Pf3792FheaTYshzYsxk+al/kw5zsne4/70IPFk2P9QyUC4NsQP3uRifFyecGMcWsQTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Etgdj6oC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D095606A33C;
	Mon,  7 Dec 2026 19:05:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Etgdj6oC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBEB61F0093B;
	Mon,  7 Dec 2026 19:05:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670341;
	bh=QUchYFUNiSveODDkM7Uh0JVUx/GHUHpqEdiAT8VMjpo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Etgdj6oCb9gdISwIR3kVccf1jqu4JkLrD23cldVoVuOumdsQ2q+a47LpBhigoA2CV
	 T1CVUXDXM4BdjdCS0lz9t92cw0lpjIDHmBqkQ+7vMW/pSEWpBCepUVCSlPtdVPYcPS
	 Z8NpDlFELL3ywarem7h1Xxyqw0kq4dOLOvpfxfurkLsIUx4GlUtzGTjjQz0ZSBU4ft
	 /04AMBXlSzm5oj4hOUcPKlIyEjhatLXQGTrI/oxAnjz8Lj0FKh/2sx+xnt9udVLjWL
	 w+AN6PHqdg7x+HyynHfWN4K4CBIkvwphZ660NHSTezVACUMmexxNWS/wYexq1WNvqY
	 EU2iJsRzTeZiQ==
Date: Mon, 7 Dec 2026 19:05:37 +0000
From: Mark Brown <broonie@kernel.org>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@kernel.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, linux-kernel@vger.kernel.org,
	linux-next@vger.kernel.org
Subject: Re: Missing signoff in the mediatek tree
Message-ID: <a8c2b438-e07b-43e4-a215-8ba55e887f4f@sirena.org.uk>
References: <avw2yoxCfKfHK9Hv@sirena.org.uk>
 <a7337b3d-2621-4c68-b165-904f7b88e4dd@kernel.org>
 <4388067b-a139-4893-b5b6-e4604404d66e@sirena.org.uk>
 <5cb58689-7317-4e8b-8b0f-66f10ef4ce7a@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="AC6gEl6gwF9vPomO"
Content-Disposition: inline
In-Reply-To: <5cb58689-7317-4e8b-8b0f-66f10ef4ce7a@sirena.org.uk>
X-Cookie: You can't get there from here.


--AC6gEl6gwF9vPomO
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026 at 06:49:42PM +0000, Mark Brown wrote:
> On Mon, Nov 23, 2026 at 06:21:18PM +0000, Mark Brown wrote:
> > On Tue, Nov 17, 2026 at 12:50:14PM +0100, AngeloGioacchino Del Regno wr=
ote:
> > > On 11/17/26 12:13, Mark Brown wrote:
> > > > Commits
> > > >=20
> > > >    af557feaed1f9 ("clk: mediatek: mt7981: fix "emmc_400m_sel" clock=
 mux sources")
> > > >    6fe7aa32b1063 ("clk: mediatek: pllfh: clear state data in mtk_cl=
k_cleanup_pllfhs")
> > > >    a3ef44f33667d ("clk: mediatek: Move fhctl_parse_dt call into mtk=
_clk_register_pllfhs")
> > > >    2def5260f4be1 ("clk: mediatek: pllfh: Add ops for PLLs using set=
/clr regs")
> > > >    4587b6170ea5f ("clk: mediatek: pllfh: Add configurable clock ops=
 to mtk_pllfh_data")
> > > >    7cbf375f78def ("clk: mediatek: pll: Add ops for PLLs using set/c=
lr regs")
> > > >    b7285135ac890 ("clk: mediatek: pll: Add PLL stabilization delay =
definition")
> > > >    efa27fb633420 ("clk: mediatek: pll: Factorise pll power on/off s=
equences")
> > > >    696eb5f8af066 ("clk: mediatek: pll: Add BAR reset register offse=
ts")
> > > >    e998b6e82a481 ("clk: mediatek: Harmonize mtk_pll_fenc related sy=
mbol names")
> > > >    294637d60bc0d ("dt-bindings: clock: mediatek: Add MT8189 system/=
base clocks and resets")
> > > >    dc3a6ae2eeab9 ("dt-bindings: clock: mediatek: regroup MT8195 dt-=
bindings into MT8186")
> > > >    833dc5fe7832f ("dt-bindings: clock: mediatek: regroup MT8192 dt-=
bindings into MT8186")
> > > >    09b156611b0a8 ("dt-bindings: clock: mediatek: regroup MT8188 dt-=
bindings into MT8186")
> > > >    3b372542144aa ("dt-bindings: clock: mediatek: reorder MT8186 com=
patibles")
> > > >    cb47a7976bb5e ("dt-bindings: clock: mediatek: Make '#clock-cells=
' required for MT8195")
> > > >    1a2b86804febe ("dt-bindings: clock: mediatek: Make '#clock-cells=
' required for MT8192")
> > > >    51928be3081a2 ("dt-bindings: clock: mediatek: Make '#clock-cells=
' required for MT8186")
> > > >    24bf5189aadf3 ("clk: mediatek: Reserve missing MT8516 top clock =
IDs")
> > > >    8779893558124 ("clk: mediatek: Reserve missing MT8196 MDP clock =
IDs")
> > > >    afd8231b5a434 ("clk: mediatek: Reserve missing MT8173 topckgen I=
Ds")
> > > >    3ccbdb37d10af ("clk: mediatek: Reserve missing MT8167 clock ID")
> > > >    dbed26f4c4895 ("clk: mediatek: Fix MT6797 clock onecell IDs")
> > > >    8dcfe9e6b3cc7 ("clk: mediatek: Fix MT6779 clock onecell IDs")
> > > >    336f7db3af40c ("clk: mediatek: mt6795: fix the FHCTL DDS mask wi=
dth")
> > > >    351444cd006ef ("clk: mediatek: mt8173: fix the FHCTL DDS mask wi=
dth")
> > > >=20
> > > > are missing a Signed-off-by from their committers
> > >=20
> > > No idea how this happened, but it's fixed.
> >=20
> > Still seeing this today.
>=20
> And today.

It also looks like there's a whole lot of commits in the mediatek tree
that are also in the clock tree with different hashes, eg:

bcac5c88c254581768aba85bdcbc96447e59c861
fea303572802c30acd17586ccc4b4486c5723489

look the same.  Duplicates:

  11c3d96f29788 ("clk: mediatek: Add MT8189 vlpcfg clock support")
  148d978528b5e ("clk: mediatek: mt8516-apmixedsys: Switch to common probe/=
remove helpers")
  171d9167b7000 ("clk: mediatek: Fix MT6797 clock onecell IDs")
  18da92240ae37 ("clk: mediatek: pll: Add PLL stabilization delay definitio=
n")
  1c6b555cb8b54 ("clk: mediatek: mt7986-apmixed: Switch to common probe/rem=
ove helpers")
  1e91e6df10f2a ("clk: mediatek: mt8188-apmixedsys: Switch to common probe/=
remove helpers")
  21a99b158f845 ("clk: mediatek: mt8173-infracfg: Switch to common probe/re=
move helpers")
  28416cd7c0e6e ("clk: mediatek: mt2712: Fix memory leak on module removal")
  29bb505e2051c ("clk: mediatek: Reserve missing MT8173 topckgen IDs")
  3103c1ff5540f ("clk: mediatek: pll: Add BAR reset register offsets")
  33394af043d0e ("dt-bindings: clock: mediatek: Make '#clock-cells' require=
d for MT8195")
  34a3aa41efa0f ("clk: mediatek: return 0 instead of r in __mtk_clk_simple_=
probe()")
  3a5af3e070856 ("dt-bindings: clock: mediatek: regroup MT8188 dt-bindings =
into MT8186")
  3c4094d77c2e7 ("clk: mediatek: Add PLL support to common probe/remove hel=
pers")
  3f0ed667f9727 ("clk: mediatek: Reserve missing MT8167 clock ID")
  404e10462417b ("clk: mediatek: Add MT8189 dvfsrc clock support")
  411d0f4870544 ("clk: mediatek: pll: Factorise pll power on/off sequences")
  420b52eca93ca ("clk: mediatek: mt6735-apmixedsys: Switch to common probe/=
remove helpers")
  44fc50689714a ("clk: mediatek: mt7988-apmixed: Switch to common probe/rem=
ove helpers")
  4a053fee7a09e ("clk: mediatek: Add MT8189 apmixedsys clock support")
  50a0d8c51bba7 ("dt-bindings: clock: mediatek: regroup MT8192 dt-bindings =
into MT8186")
  5171f57decda4 ("clk: mediatek: mt6795: Switch to common probe/remove help=
ers")
  52b19b1051b13 ("dt-bindings: clock: mediatek: reorder MT8186 compatibles")
  5618235971c81 ("clk: mediatek: Fix MT6779 clock onecell IDs")
  57e95ca6a83e7 ("clk: mediatek: Add MT8189 vlpckgen clock support")
  59d1d6adbec5a ("clk: mediatek: Add cpumux support to common probe/remove =
helpers")
  5ff6892d58f1a ("clk: mediatek: Reserve missing MT8516 top clock IDs")
  612a746399037 ("clk: mediatek: Add MT8189 scp clock support")
  662afbf1a69e5 ("clk: mediatek: Reserve missing MT8196 MDP clock IDs")
  68ba9a244c992 ("clk: mediatek: mt8173: fix the FHCTL DDS mask width")
  69eb762a3cc05 ("clk: mediatek: pllfh: Add ops for PLLs using set/clr regs=
")
  7254a8082e511 ("clk: mediatek: Harmonize mtk_pll_fenc related symbol name=
s")
  76d7e4115c4ff ("clk: mediatek: mt8189: Don't let the GPU reference mux re=
tune MAINPLL")
  7910aa2736968 ("clk: mediatek: mt7988-apmixed: Add missing MODULE_DEVICE_=
TABLE()")
  7b11bc3cc54bd ("clk: mediatek: mt7622: Switch to common probe/remove help=
ers")
  812c12889def6 ("clk: mediatek: Fix memory leak in mtk_clk_register_gate()=
")
  88cfe8af4ab5a ("clk: mediatek: mt8173: Fix memory leak on module removal")
  8a4493bbe6761 ("clk: mediatek: mt7981: fix "emmc_400m_sel" clock mux sour=
ces")
  8b7d205fb1ada ("clk: mediatek: pllfh: clear state data in mtk_clk_cleanup=
_pllfhs")
  9634d005cc594 ("clk: mediatek: mt6797: Switch to common probe/remove help=
ers")
  9c6ad3e212c56 ("clk: mediatek: pll: Add ops for PLLs using set/clr regs")
  9d32967b00c8a ("clk: mediatek: mt7622: Fix memory leak on module removal")
  a0de8265f3f2e ("clk: mediatek: mt8167-apmixedsys: Switch to common probe/=
remove helpers")
  a3e31741068a1 ("clk: mediatek: mt6795: fix the FHCTL DDS mask width")
  aa8b381b9ba83 ("dt-bindings: clock: mediatek: regroup MT8195 dt-bindings =
into MT8186")
  abe4064b01cbb ("dt-bindings: clock: mediatek: Add MT8189 system/base cloc=
ks and resets")
  ae3d265b21840 ("clk: mediatek: mt6795: Fix memory leak on module removal")
  b0a72493933b3 ("clk: mediatek: mt2712-apmixedsys: Switch to common probe/=
remove helpers")
  b2ed3e7289fa0 ("clk: mediatek: Move fhctl_parse_dt call into mtk_clk_regi=
ster_pllfhs")
  b342aeb8ca35d ("clk: mediatek: mt8173-mfgtop: do not use the clk API from=
 power_on")
  b4083ef799f59 ("clk: mediatek: mt2701: Switch to common probe/remove help=
ers")
  b421c5d0916c2 ("clk: mediatek: pllfh: Add configurable clock ops to mtk_p=
llfh_data")
  b429e5088a982 ("clk: mediatek: Add MT8189 bus clock support")
  b6aa668630878 ("clk: mediatek: mt8183: Switch to common probe/remove help=
ers")
  bcac5c88c2545 ("clk: mediatek: mt6779: Switch to common probe/remove help=
ers")
  c4ed552a997c8 ("clk: mediatek: Add MT8189 ufs clock support")
  c72fb9b88c36e ("clk: mediatek: mt8135: Fix memory leak on module removal")
  e048980a9d4af ("clk: mediatek: mt7981-apmixed: Switch to common probe/rem=
ove helpers")
  e0ff9411bb14e ("dt-bindings: clock: mediatek: Make '#clock-cells' require=
d for MT8186")
  e1059c23581e2 ("clk: mediatek: Add MT8189 i2c clock support")
  e279a4a58b387 ("clk: mediatek: Add MT8189 dbgao clock support")
  e3195bf73ba81 ("clk: mediatek: Fix index in composite clock unwind path")
  e5afdc248096b ("clk: mediatek: Add MT8189 topckgen clock support")
  f1131aae2cc94 ("clk: mediatek: mt8135-apmixedsys: Switch to common probe/=
remove helpers")
  f7c3c89d2611e ("clk: mediatek: Add child-device population to probe/remov=
e helpers")
  f99107465d35f ("clk: mediatek: mt8192: Fix memory leak on module removal")
  fd1eb32a654ee ("clk: mediatek: mt6735: Add missing MODULE_DEVICE_TABLE()")
  fe198734cb12f ("dt-bindings: clock: mediatek: Make '#clock-cells' require=
d for MT8192")

--AC6gEl6gwF9vPomO
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsXA4AACgkQJNaLcl1U
h9CsiQf6AnweUxUvksaPsRSzCUWfaEIbPOtUrqus8QEwA25nfRvDbWF6rxgrQbnc
2Rc/nzSZHvKqTTL8domf3dRWFN1hnhQHQl7wSvbYzUcbQdXJnyK0XQb/5ZE/sVo7
AwHmJSxDzvNWt5MHoFyduXV22Ui9GbVbbFHiUU8texHzQVbhL4MBAbJA/UAN8+Us
O5bF7uAGaPtRqkPVuUCOLusf2dCb+vBCN25iAe95mofk6kvYbu416zhUSKleVCVd
1heFVmqk/06kkj9ENYUIkufbSqyEbfuik48eyuuMiGamAklXk6BfmBJQZZgHW6PK
2TqLCCrz0D0tVJd/CzcHVAaFvkOD7Q==
=z5I0
-----END PGP SIGNATURE-----

--AC6gEl6gwF9vPomO--
