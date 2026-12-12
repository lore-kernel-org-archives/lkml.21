Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797073046;
	b=rr3QGg/ubOIfWvaGSvu681kgsnmfAJLg2ivEdH/6cpL8i1rVkfUEdywGbUeS4r8bb/lL
	 d0Vtcyftv/jQdNbv8vTmlj1oLTzz7r66S8rferwpg8v4hGWPybvkyoFRgRYyzRrz5/n5f
	 oiXUCEOjL19hy4iF5C8jZ6QLW/6wcngUsLs1swr7u5QAx0uPL3z5KFtwoJaW6bh8OGseM
	 ST7xllBZAzgWLyGOEpO9JgqvLju4+W7xDEz2B3vrRdGWhXHJhVXTe5snmDw3iv+2d/mmE
	 zSctwUIZSW6VbSpB55c/K2DUXEIPBtZq7WgmAA90uGO0vnEzuwvGmannWBtMWwpXiPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797073046;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=7F0N8ggOHA67I2zuzrcDSuA+SJXtaPxoK/lsz7s7+Q8=;
	b=pGhxG6c/x4Au2HV348ooOByxLzypJKt6VFUT7ZdXBwvN0Ppeeo2rx8QfcBi58Ox9kkv5
	 BtTdShU4t+LUA/C4Q36W/szy9afBwT2CIH2+x7p1fC/RiEhd6cLKj/XhAzh1UnvPvzqOV
	 ge1y/IJ1ycs1RsfN1ZzYMWSTmfos+KSygFBIDGUc6RW6htFIMGfHI+tDfYKpIJHYFtA2H
	 ztgsqbGla0LRm3p+lUuOWwABb9nLohJqNHDxrqvL9Ut9GkOUKlFUwqM8wQmVGf3BWg0mF
	 6nb47adOHNQ5XuL3hUT67HOCUX8Haltz99HRv5qwlCG/zVUpDnLYi2FV5/NrWX1Xwuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nYlTaxZo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B15606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:57:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nYlTaxZo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD8981F00936;
	Sat, 12 Dec 2026 10:57:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797073046;
	bh=7F0N8ggOHA67I2zuzrcDSuA+SJXtaPxoK/lsz7s7+Q8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nYlTaxZoQSZP2CtY0p39ZMy47LyMA+JjEH8UUs3r1gPxlGoJewo4oqiGI0pkaNhAj
	 YFVjsypbDjcupjH+9xOtTU0ssqYsGztqvJ88/iQnDj1c9wswluzKsNZSSL1Hmqqkbf
	 uKjGAqxvg1iYnRGMA5xUF+BGMUzB05dY1gSFtJ3TwfAJHh+Pe60zshUF/RXp4ELDUX
	 qpW0+OMd3NiczcN4hMZBpciMisEWlE4QkplCTPUpUWoHyZS8Pqy9/KLdZHSX4ZByXg
	 bu8vebCOGCnUJ2nV09FSQh+WptZd6Xtd2ZVJng7eax+Z50mnWuLqzrta2HrptIGDER
	 Bf5mI/RVZGJlw==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id BB1E2378E7FF; Sat, 12 Dec 2026 10:57:15 +0000 (GMT)
Date: Sat, 12 Dec 2026 10:57:15 +0000
From: Mark Brown <broonie@kernel.org>
To: Ilia Snezhkov <iasnezhkov@gmail.com>
Cc: lgirdwood@gmail.com, Chen-Yu Tsai <wenst@chromium.org>,
	matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] regulator: mt6358: fix MT6366 VDRAM2 vosel_mask
Message-ID: <cdc4f99e-21f4-4f07-8c16-fb84cfb309e7@sirena.org.uk>
References: <20261125234822.94684-1-iasnezhkov@gmail.com>
 <CAGXv+5FgDoHPGcSHqMvGKb1R+2me0_JPr3xq_twbw-n693KNHg@mail.gmail.com>
 <179703760344.238.6076611581715604021@gmail.com>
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
	protocol="application/pgp-signature"; boundary="VpD7OjMbgt62kjd6"
Content-Disposition: inline
In-Reply-To: <179703760344.238.6076611581715604021@gmail.com>
X-Cookie: snafu = Situation Normal All F%$*ed up


--VpD7OjMbgt62kjd6
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 10:06:43AM +0900, Ilia Snezhkov wrote:

> Gentle ping on this one-line fix for MT6366 VDRAM2 vosel_mask, which has
> Chen-Yu Tsai's Reviewed-by. Please let me know if anything else is needed.

Please don't send content free pings and please allow a reasonable time
for review.  People get busy, go on holiday, attend conferences and so=20
on so unless there is some reason for urgency (like critical bug fixes)
please allow at least a couple of weeks for review.  If there have been
review comments then people may be waiting for those to be addressed.

Sending content free pings adds to the mail volume (if they are seen at
all) which is often the problem and since they can't be reviewed
directly if something has gone wrong you'll have to resend the patches
anyway, so sending again is generally a better approach though there are
some other maintainers who like them - if in doubt look at how patches
for the subsystem are normally handled.

--VpD7OjMbgt62kjd6
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCax0oiwAKCRAv73Ows9A4
iS5LAQCgd6ofeKtAEeYDn/CraLJWMSmg+02UYCE2fEac+u2BlAEAvUOJq/QX7QpK
YoIS1IXh9iC9MvNEZURUXukrDmU5kQM=
=qrA8
-----END PGP SIGNATURE-----

--VpD7OjMbgt62kjd6--
