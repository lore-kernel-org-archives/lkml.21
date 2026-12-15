Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345313;
	b=sSmbK2QZ5MUMgJNsojQzXs3fvBHCymy2c+VzAneyqLDgoE6SScfafAz/X0lu8TJguivD
	 NlYLIxjEJxj3+JtjF3WeracRvWbE4L7ZU/pA6X3S9L+7oa+mXNaYfU3zWM+y6yec5zFcQ
	 RG128qcq0f36smraQuoatj8IOp0wfPCXVw0Gv+Bv+2ye1vJkj2ttsUW8y7Y+NzxsdQ0Ok
	 Kw5PqGsUWB5wuL8Ju6cpTq+kPejA93dRRkpZDrdg8uymy+tzTXcDMIeso6kGdqxsXIRXx
	 1yCjobnYbeNFZHTE2Qw/E4oSgNhf7fs9o0s+lzAQcm6wdQYv9JWdBpfcuvgqfzWxoXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345313;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=cXszHJgcMbPN9fcA6zpYUOYzpGJSo6jXIUGmAQWpk8I=;
	b=o+XFfm9zODLh17wi1zNv87Grw5A7DJla/J8fpOBJ2cikbb0BsvvAxvDnBUaU5mpcU2JI
	 DjHnQa0qOSMHlYqiMlL8EvbyGv4v56GzYEkd91Z5VPJxmK5N/zieZP0+85exMf8pEGzti
	 36F9Upf0+EhyVOno1RTIHrFYJ028TlibJo1wnQRiecUMQ88I2pxiAfLdy0S81owmmQbM0
	 P+ftzVPwlg1uZ101C5zFWi5UznDsHdBn0kEpddjBqqqYO1Y4bwSd3ldTAP+yOKqt05XRr
	 ESSC+BxnwcfPsw4dYUULhuWwXmwlIDb9JU7VAPnuObfUQbb2X2KXi98SUCKPR74/Eog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xru4gc3k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE77E606A31D;
	Tue, 15 Dec 2026 14:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xru4gc3k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93CBF1F01566;
	Tue, 15 Dec 2026 14:35:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797345313;
	bh=cXszHJgcMbPN9fcA6zpYUOYzpGJSo6jXIUGmAQWpk8I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Xru4gc3kOarP7Tnvdv8aQzNwjz8a/43Um5e+ZlQ2gMkA12QBDVk/A9pQPa+gWFDjS
	 FV18c5SKVNVUnW+DiesJ1tCY2S5Ps6w6SRO5YlMOTaPQvdwuGx8UhguvAyExbo1vD6
	 Q9dM8wEi5vDVJUIg50/Cy7bxzOjWPwTzuumooyORmGP39lhBPKhuZbc6TdF9JAFFjW
	 2Aw+/Rntu8rw1p6UDAfpkre3pYb2SUJa0Wlw7YuQueDIX2vMHf1q4Gxf9a5c+5gWOW
	 fdCGKZ32WEMk1yvdOupDOVZ/HJpnhbB5fTTJuzLfT33oK8o57njXzyOeECRwIChgPC
	 m90dNNheK+o9A==
Date: Tue, 15 Dec 2026 14:35:09 +0000
From: Mark Brown <broonie@kernel.org>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@kernel.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, linux-kernel@vger.kernel.org,
	linux-next@vger.kernel.org
Subject: Re: Missing signoff in the mediatek tree
Message-ID: <80953685-036a-4e38-a80c-44c043fc4aad@sirena.org.uk>
References: <avw2yoxCfKfHK9Hv@sirena.org.uk>
 <a7337b3d-2621-4c68-b165-904f7b88e4dd@kernel.org>
 <4388067b-a139-4893-b5b6-e4604404d66e@sirena.org.uk>
 <5cb58689-7317-4e8b-8b0f-66f10ef4ce7a@sirena.org.uk>
 <a8c2b438-e07b-43e4-a215-8ba55e887f4f@sirena.org.uk>
 <cf7b3009-34dc-479a-b959-d80488810746@sirena.org.uk>
 <042ed13e-195e-4452-87a2-04f93ad5b10b@kernel.org>
 <c6d364f5-c9da-4a48-a45b-9bb98e512b74@sirena.org.uk>
 <cb69c56e-552c-4318-8be9-ab00ad1e423d@kernel.org>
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
	protocol="application/pgp-signature"; boundary="BjUWXT43GIcCDf4C"
Content-Disposition: inline
In-Reply-To: <cb69c56e-552c-4318-8be9-ab00ad1e423d@kernel.org>
X-Cookie: Slow day.  Practice crawling.


--BjUWXT43GIcCDf4C
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 03:20:10PM +0100, AngeloGioacchino Del Regno wrote:
> On 12/15/26 12:22, Mark Brown wrote:

> > These commits are in the mediatek tree not the clock tree, have you
> > updated the mediatek tree?

> Wow. I just realized.

> No, I didn't update the mediatek tree, so yes I'm now sure of what's goin=
g on here.

> And I also just realized that my brain is short circuiting, and that I sh=
ould
> probably take some days off to rest a bit.

Good time of year for it!

> I'm extremely sorry about that; I just forcepushed the for-next branch on=
 the
> mediatek tree, that will fix it.

No worries, it's not actually causing me a problem - it's just that I go
through every Monday when I send my state of the world mail to Linus and
remind anyone who's got outstanding issues that they're there.

>=20
> To gitolite.kernel.org:pub/scm/linux/kernel/git/mediatek/linux
>  + 40df324735f1...50bd86fad1ac for-next -> for-next (forced update)
>=20
> Thanks,
> Angelo

--BjUWXT43GIcCDf4C
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmshUB0ACgkQJNaLcl1U
h9CQDAf/UBi7H8m441cVq3Vo/gUmkuY5tfJmNUXXq96hID6eAhki9xTMOfbTBEbZ
ECzUfn/xOxnHDsCTcImYTTYQMBuHSF5qoErrkFVXvql9wp8+R/WWudGKFBKZ5gxG
Z38xirM+1lSlv+iOvDT1x/WyBNK5JfHZrb8n+Cj5gYg3pTmX+3YpP8xHCeQW4fJe
4vjkQg5GC/Agca0VDaKJcZ7psyKuLhE5w10SoSy6gVOb87/MJt9xtvQWqdz6NPwR
Jrq/5bu5iAdmtmZrY/GmCjW4fKdKN9u5bNUKIMMAzFaKk/M+37YwobYM7FX0tIok
jVCTbzC8eQGequVbI56ofFepFCXvAQ==
=mISF
-----END PGP SIGNATURE-----

--BjUWXT43GIcCDf4C--
