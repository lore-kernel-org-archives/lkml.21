Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276357;
	b=eRx/78iMLXb+tlt6EkcoAUqtWcxPkkUpO5uVKt+AllvqsmEoeQt0hvmGssp6zIfrWDOu
	 tQPm0NdJTKnPPwskX6Z1ckq0Ogqyflw7Es5jr3moehbTl+1fuyjljUr9q3QVtltYcoCLy
	 TREe/9a/huH0PVJ2MTdT2t0eHdgWM6dyfPDm884MavfnPp51ZR7dQ1r36Uc2alBUbcVuq
	 7L3uXvfeCr0+lstcVkVx58BxiI6GqIrRDKfMKl3VyzWjbwe/OjNGJxRQ2w1SDw4nd2nmq
	 dU+ME/E33CnZfgpt/srGYIcTlPLNJWinHuTZw9kFAr6EDYVNOjGgYWkut203ARKC0cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276357;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=x6pdaMGyc+ovH0c9SEFaZPxz1lbZKM1NZe8BcwnfG/Y=;
	b=DqOUHw0JURrXXyY+bVpksXmIGOQVuJSSMAGfp6/qVSex/Ka13Sc2sLkIehrSpCGtsiJp
	 ktKZTtoJqzzfLCy4oc+G6yAZmIIfSMFKHkCO6v0NH7A/mFIfjTIosaTsI271GXTnJRXYQ
	 ljCG5tMjBwenY+ICxD7QSs4U9BjLpOb53uOJ2hwZUniyUeyVxPuGzGHlT47CST/2cx5nk
	 cE66VqH5ofueg2ys8jp4mQB/SNgHo3l1MUKeDaxqfWmFqfQ1cR/M3FjCzvdseidC46llS
	 Y0mzDuHMW1nDNwk0v0brSkjJv9x76cc52yazr0+eJ/3mO3MEH7dpyKCmwM+v5VJddBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g9zTo+mN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50CFE606A31D;
	Mon, 14 Dec 2026 19:25:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g9zTo+mN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00FF11F00936;
	Mon, 14 Dec 2026 19:25:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797276357;
	bh=x6pdaMGyc+ovH0c9SEFaZPxz1lbZKM1NZe8BcwnfG/Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=g9zTo+mNqNCos1c/wXVqVbvh68Egp9gN1qvJPRNFsFKAeBh1BGbY7OuSf0fKHt0J5
	 JIFNfNpnqWM4i9v3P3ncv+ZtM0fCCy4wEhHFu1b7kOz2FHz4modeM3+1mhhP4OBy5t
	 Mg0EX7BVBf50YOviWQGC+5O7Ue0oykMflTq/pyJw/vbiBxvQpBuJmNol701hGX5Ikt
	 9Sg9oHJeFAxkSYmPBUG087sRJ+S9r2HSdzJH/4C7PpdurqW8GQmUDfDAjwAMTPj5ll
	 M4GmGeDI/pbN0kYGRJg61yTUsDZVl6PO3+2GkHgPhxezZ1zxkpffTPzCF3+6cyZbkZ
	 r6NDgvNUCRdcw==
Date: Mon, 14 Dec 2026 19:25:53 +0000
From: Mark Brown <broonie@kernel.org>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@kernel.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, linux-kernel@vger.kernel.org,
	linux-next@vger.kernel.org
Subject: Re: Missing signoff in the mediatek tree
Message-ID: <cf7b3009-34dc-479a-b959-d80488810746@sirena.org.uk>
References: <avw2yoxCfKfHK9Hv@sirena.org.uk>
 <a7337b3d-2621-4c68-b165-904f7b88e4dd@kernel.org>
 <4388067b-a139-4893-b5b6-e4604404d66e@sirena.org.uk>
 <5cb58689-7317-4e8b-8b0f-66f10ef4ce7a@sirena.org.uk>
 <a8c2b438-e07b-43e4-a215-8ba55e887f4f@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="IndygPBdu8F1bs8j"
Content-Disposition: inline
In-Reply-To: <a8c2b438-e07b-43e4-a215-8ba55e887f4f@sirena.org.uk>
X-Cookie: Keep away from fire or flame.


--IndygPBdu8F1bs8j
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026 at 07:05:37PM +0000, Mark Brown wrote:
> On Mon, Dec 07, 2026 at 06:49:42PM +0000, Mark Brown wrote:
> > On Mon, Nov 23, 2026 at 06:21:18PM +0000, Mark Brown wrote:
> > > On Tue, Nov 17, 2026 at 12:50:14PM +0100, AngeloGioacchino Del Regno =
wrote:
> > > > On 11/17/26 12:13, Mark Brown wrote:
> > > > > Commits
> > > > >=20
> > > > >    af557feaed1f9 ("clk: mediatek: mt7981: fix "emmc_400m_sel" clo=
ck mux sources")
> > > > >    6fe7aa32b1063 ("clk: mediatek: pllfh: clear state data in mtk_=
clk_cleanup_pllfhs")
> > > > >    a3ef44f33667d ("clk: mediatek: Move fhctl_parse_dt call into m=
tk_clk_register_pllfhs")
> > > > >    2def5260f4be1 ("clk: mediatek: pllfh: Add ops for PLLs using s=
et/clr regs")
> > > > >    4587b6170ea5f ("clk: mediatek: pllfh: Add configurable clock o=
ps to mtk_pllfh_data")
> > > > >    7cbf375f78def ("clk: mediatek: pll: Add ops for PLLs using set=
/clr regs")
> > > > >    b7285135ac890 ("clk: mediatek: pll: Add PLL stabilization dela=
y definition")
> > > > >    efa27fb633420 ("clk: mediatek: pll: Factorise pll power on/off=
 sequences")
> > > > >    696eb5f8af066 ("clk: mediatek: pll: Add BAR reset register off=
sets")
> > > > >    e998b6e82a481 ("clk: mediatek: Harmonize mtk_pll_fenc related =
symbol names")
> > > > >    294637d60bc0d ("dt-bindings: clock: mediatek: Add MT8189 syste=
m/base clocks and resets")
> > > > >    dc3a6ae2eeab9 ("dt-bindings: clock: mediatek: regroup MT8195 d=
t-bindings into MT8186")
> > > > >    833dc5fe7832f ("dt-bindings: clock: mediatek: regroup MT8192 d=
t-bindings into MT8186")
> > > > >    09b156611b0a8 ("dt-bindings: clock: mediatek: regroup MT8188 d=
t-bindings into MT8186")
> > > > >    3b372542144aa ("dt-bindings: clock: mediatek: reorder MT8186 c=
ompatibles")
> > > > >    cb47a7976bb5e ("dt-bindings: clock: mediatek: Make '#clock-cel=
ls' required for MT8195")
> > > > >    1a2b86804febe ("dt-bindings: clock: mediatek: Make '#clock-cel=
ls' required for MT8192")
> > > > >    51928be3081a2 ("dt-bindings: clock: mediatek: Make '#clock-cel=
ls' required for MT8186")
> > > > >    24bf5189aadf3 ("clk: mediatek: Reserve missing MT8516 top cloc=
k IDs")
> > > > >    8779893558124 ("clk: mediatek: Reserve missing MT8196 MDP cloc=
k IDs")
> > > > >    afd8231b5a434 ("clk: mediatek: Reserve missing MT8173 topckgen=
 IDs")
> > > > >    3ccbdb37d10af ("clk: mediatek: Reserve missing MT8167 clock ID=
")
> > > > >    dbed26f4c4895 ("clk: mediatek: Fix MT6797 clock onecell IDs")
> > > > >    8dcfe9e6b3cc7 ("clk: mediatek: Fix MT6779 clock onecell IDs")
> > > > >    336f7db3af40c ("clk: mediatek: mt6795: fix the FHCTL DDS mask =
width")
> > > > >    351444cd006ef ("clk: mediatek: mt8173: fix the FHCTL DDS mask =
width")
> > > > >=20
> > > > > are missing a Signed-off-by from their committers
> > > >=20
> > > > No idea how this happened, but it's fixed.
> > >=20
> > > Still seeing this today.
> >=20
> > And today.
>=20
> It also looks like there's a whole lot of commits in the mediatek tree
> that are also in the clock tree with different hashes, eg:

Still there.

--IndygPBdu8F1bs8j
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsgQsAACgkQJNaLcl1U
h9DZ1wf/Rd2tJXPMlOxuVtoB6lCcpcRcts+VKVFco3a4hWTHYUCdXVOP1OluUYk9
k5S75vDYb3ayLWB4g5Yd0zCABcZpgiCEBg3e5JuYdiXev80Xpj+TIGX0eLNUKcc4
cc7S04tTZbAX7VGaoPbHN5s4f/tXEltUUx3o6BkIL9U9q0EADV0HnEfxYFdBcHnD
Tfuo6FCdBBKmmVUL7DXyT6Nv6b+KjMam/hVZrZv+v1S/8cs69a74uB6KmpOjrcgn
+cUSjMuMF9UWWkRvR4G3yqOQuhK90zCBczxv78b5H7TzAK7JS53TPtvp0+iFXV1M
shr5qaRsaCXkWTI+mjoG6v8JSeiPLg==
=hzq+
-----END PGP SIGNATURE-----

--IndygPBdu8F1bs8j--
