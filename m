Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276375;
	b=YYYpvH7cRxj4xHhcAVcowJCIe0PEhPtWM8TITFzL4d+bjCPz55U1OTmvfxkebvG41eVo
	 N1LOHBfH3Exk56KcXrgnImJDVeco4/TnIEvrx584LmNS44p80iI/1lXBxiHk5YFXteX0o
	 NhDl3tI17vLn5E2TFTf4iUfU/b63Y/DfSSr1gfOUM7WuLrPucuTaAJzbPhroKPL5+Y0QV
	 +/ybRzHHjCAw5GGmjeVm+TAPNWXpBgEGo084fC+Kr36iie5Tz3v8tW3PTNTzZZkMZvH+H
	 Q2aXSVuDZLo2scfkFiLXY02J2un7e1opBF4uxo8sLGjHZNpkedCgilwvgKqulFQ2jAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276375;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=hJMlmrNKcdxlQ+HjUHQ/h/SKjXwfCffcAc2j7WcKgWY=;
	b=QWVQzQs7IAjJcGmO5ljrPLM/GOa9Czz5DaEogkUFFY5LD258XEVY7XaJKSTN6srdmShF
	 0kyBnoK9GtCJpAZ81yrIINqwdmUJ1nv98Jl06OBVg3nKAasGo1zkkWFWW/X2b+uoB94T6
	 qpQWlBHlNFFYgIt3HDBD5gEmGkbw7jKVvoMOva1CZmvWmE/O7kXB8TnU20VXy2/KNsdTx
	 PKd1aVZGY/P3yAkKlEH5Dj6pnVSrV6MnwM4DpIHAW9Mt+n5P7d1he1d02O+toaIXwoyZD
	 yk7Vy9T8ZAw0cBI6oX0+HhkneaD+xDNlXSR+lyxh/AN+5gD9zU+pNs/r6qMJGfJpomA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kBGHS7Jv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14B17606A31D;
	Mon, 14 Dec 2026 19:26:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kBGHS7Jv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D22851F00936;
	Mon, 14 Dec 2026 19:26:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797276374;
	bh=hJMlmrNKcdxlQ+HjUHQ/h/SKjXwfCffcAc2j7WcKgWY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kBGHS7Jvtj/fScb/e0gZvoDAG3g+UzH4uZASb/AeU7FFamxlw8Bbszb2jSZJFhqZc
	 9HKGqizMJ6rj2lp0kyYTARBr1Zfog8mkRE+SxVvstXzX3b6flWHsOv69H4IiR2tpQG
	 XBIfJrSKm4uesmCEUT8W6rGr1zGhiJoJ5WK4PCHeElmk9kFh4atu1RCG/IQgrqRWLD
	 GabS7OQ7IS3Dg7nJRudSklCQmipTs7+Sv24mQxkNwVXTei7VGsHZD5vy+0cWMfPRUZ
	 mMwc9lLoPVbJNJBa3iNxuu5iuHk4G0kCLXDUd29PtyBusisHztNbQgIUYCwWZiW8RH
	 C7XDu9crUdAGA==
Date: Mon, 14 Dec 2026 19:26:11 +0000
From: Mark Brown <broonie@kernel.org>
To: Richard Weinberger <richard.weinberger@gmail.com>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Re: Missing signoff in the mtd tree
Message-ID: <8d8ca78e-ed07-42d6-93fe-2f26e7aa1206@sirena.org.uk>
References: <axqsAycJnfFxLHqS@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="R+DT3Y49sHXDoE9X"
Content-Disposition: inline
In-Reply-To: <axqsAycJnfFxLHqS@sirena.org.uk>
X-Cookie: Keep away from fire or flame.


--R+DT3Y49sHXDoE9X
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 01:41:23PM +0000, Mark Brown wrote:
> Commits
>=20
>   d80191f4b4f68 ("mtd: docg3: report the maximum bitflip count across rea=
d pages")
>   f972a5c9e6e4b ("mtd: docg3: return the requested spare bytes in the sel=
ected OOB mode")
>   017b11217b58e ("mtd: docg3: correct BCH errors in the buffer holding th=
e affected byte")
>   f04ea8352684b ("mtd: docg3: invalidate staged OOB on page write and blo=
ck erase")
>   2136066eb6c26 ("mtd: docg3: check whole-page OOB writes in the selected=
 mode")
>=20
> are missing a Signed-off-by from their committers

These are still present today.

--R+DT3Y49sHXDoE9X
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsgQtIACgkQJNaLcl1U
h9AaIwf/UwVEdFSM4i3JsKAPiB2jf2sGISvK9Lkob3YRWe9XJMkfZ/zmMuHbqgK8
SQkyKO840Obe6zfOmdBWI/pB5t6J9EKFDwehh2bTxNIcsn0hUf9a7MXADa154NIR
U9gCrLBjZC4NYbI7LNxcyCom1CvqYOfwTEmSV2KC8oO1d3tk/g4x/Z7ISSmaHqLC
gr6Qe4+id34tBiHwhBcw4D3CBG2fVYfLOxd+lUwKKyNXXcGm6k4GrFLfZVkzkDlx
AUKSQla3QmAclyZCS+LTxZEbCOsmuAC92oiTu/okQsE/t06j7KVrY9l3ctGleLaE
oUEOodiIhXIbJfy8NobalEj8JEoOkA==
=cv1y
-----END PGP SIGNATURE-----

--R+DT3Y49sHXDoE9X--
