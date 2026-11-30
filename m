Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796067857;
	b=Xw2j+P0zdRWHV69Taj5T/EgzP1SPRavnMTU33WHoL9qSg4kmSdaekj96WhyRf77RCEso
	 r5iFa9OOoOJ/kLA3Uz6suA++hD6jZmCZGYPViuf/iGzVRzmvs3ZJ46yPhOYduwCtyuw/I
	 QyazogMtfSUy9eMRHAvFksD6KRcpBto92Ac0Qh3aCAV8KND42nN0qSAsPekTHmbZaDY1B
	 ZUBOsf8rlkS+KOpJJIurL4BVQ8vYhYR1BgZGbXgsg6SARxtMqnmqocd+yc8h3gEfGDMEE
	 KLNjaN7SKW0+9KZ4VfBOHyJ3GRgD6bHmWlteZImbC9JoOoMy5FRq/xv54lx5opIQDRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067857;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=GzjMCjnQgO9KEfAa5KCVQ5TLGanFwug1e+MTtme7ENA=;
	b=oTxDV3XiNhquCArh3JShFT0opQvfNYS3br/XVW0qh7fNUjMSNFKw9rFcWyhUIVdQHwIC
	 iC4x5/SV2qcRySzS5lbGkHTIUvBgByukTxy67Id17/fTEIx+nvRdJBWnR3O8xQrZV8pji
	 Lw6Mfbx2ZBW9os1qtJF1aF2zrOq6yYsfaYT3OIiTrF5vEKBMfx+Xm3VfaFgHIdwtVF3Ix
	 Y9HuA9TeCySaj4xCf8bqF5QoYKCEKYht3ROfjpFCjunH/1XulQf/72WL2Yl0rfGxMB5c6
	 Wz+SvsnNe07PZU7NU8Nl+V11tdIxAFBFRcRg6Ei7J035GP3IgBcMflc+BgPoswcbsww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hgcEEbix;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FD7B606A320;
	Mon, 30 Nov 2026 19:44:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hgcEEbix
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C21221F00896;
	Mon, 30 Nov 2026 19:44:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796067856;
	bh=GzjMCjnQgO9KEfAa5KCVQ5TLGanFwug1e+MTtme7ENA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hgcEEbixnLe3SHYDRX4Fcy6rFRK4APQo1hBey6Ro2huUWrHwAP2UM5oRR0FluBbkE
	 plTe4HBQJ8jeu+fI5ey6ybvZhmZApawx3BgVKB2O4HkvT911iCwAU4nMnbOqLA5d53
	 gq2q6gbyxxNcsMsRldGBbnYG2T6Nh3+NKZ+fTc3ZKHg2MIYx+snITbTVHT96mUy0cL
	 qjCWSxdEQS9a6iC+SxnIHL4WNGuhDfBI6+lr46aABQ/8pFtxJnGRM7kccvjPJEVvy/
	 +HTiSH8Faqd6Tm7+daqKmzkkI+bG6lfWeN3y12DF4+P+qSQ4xzIRcz3OIteL3cxZUB
	 CmYXFA77lPcCg==
Date: Mon, 30 Nov 2026 19:44:12 +0000
From: Mark Brown <broonie@kernel.org>
To: Boris Brezillon <boris.brezillon@collabora.com>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Re: Missing signoff in the mtd-fixes tree
Message-ID: <3d645707-3e5a-4267-bc45-37bbf5d5dd45@sirena.org.uk>
References: <awRG9EV0a4XI43IF@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="sCBnHnuIm4/KJ3MM"
Content-Disposition: inline
In-Reply-To: <awRG9EV0a4XI43IF@sirena.org.uk>
X-Cookie: The Moral Majority is neither.


--sCBnHnuIm4/KJ3MM
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 23, 2026 at 02:00:20PM +0000, Mark Brown wrote:
> Commits
>=20
>   e21e7d66b4ef8 ("mtd: cfi_cmdset_0002: also clamp the write buffer of an=
 x16 part strapped to x8")
>   50ac56fbcb843 ("mtd: rawnand: samsung: fix pages_per_eraseblock calcula=
tion")
>   09c1dd5c11927 ("mtd: spinand: Do not re-enable continuous reads vetoed =
during variant selection")
>=20
> are missing a Signed-off-by from their committers

This issue is still present today.

--sCBnHnuIm4/KJ3MM
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsN0gwACgkQJNaLcl1U
h9AzEQf/fMgwCSGkKRwKc7wcE8T5UNPhCEz1tqTrhy6Aj3w6JvdNvXdcql/4Od6T
bPMDYd8Ajgcqk1EwMFJOeXAvbAezWZyXnt/iKxW1FnbfPiWbCmzyy76HOe4tbakZ
dGzehR+MZVAC945Xbj6hwAOmQPLDBTGfKdAHGFVe2Xbo0B10nJVU4bDqvuROT4cp
bSOY3JpCDvuz6SfcV/ztkitW6bOgbeLdrmq35Qj0Cynm/01gud8hUJEHdJYLUUt7
hOWhIPE8vlmM+R7j/AgtwO7F2vMI5oYHm9dPEKR2smJxrp791etW+++DDN/oHB1n
AJjrPngKbWqS49GpKB0mT+h+55CxUw==
=NhKo
-----END PGP SIGNATURE-----

--sCBnHnuIm4/KJ3MM--
