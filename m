Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798568153;
	b=4hRFZFPuOqkW0lGGk07kSJ4vF0N7oZIQabVVmxGcxQnou8UBDa8/I2GhBMOqUSFUTrZl
	 ZM7BRRrQXt4fixG11BfOCd8Kanp/TcMXUsMH6+K24zl54fYHNhYPgyii8Fm7b97kUcq5I
	 1/MhJRtGs+7crImRRa/mg8VwvHUfqujzvuIgmM/3EvgE/hSrD/YJF45ZJhhxwZQJGESib
	 bdAGnjcmjbo59+7akk0EgPigRGfQ3F9MIOjuZ3dmz3pfA5e6qKIqcgiS0jrKuLgGd/U1r
	 SCrb8igZqX5whPToxx3pTTeRHoKnYcr4l5DbtmjvrwU24q6xx7mKG81H6ZTDJeIn7lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798568153;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ejt9EAwh7gwrRpPgwn7eg3obRVpPW+8J7Bg8a39hVmU=;
	b=TbQQew3Mr+jzZhA89zJ3pnsRWDHF3vOckHuu6iEmsy0eOeEeWYZBc2pvDsGolnXNXkXW
	 U54EWPdj7DvD6TP97KDXb3T7MfIjIaE39zAg3nd4m6fenC+tQvN6t3SXwZqcGj+Kmosrn
	 ElOLIpVxEIkSQfMwEkBIMMi7ESc/ctTKheMMIhj6VeKW+6WhdAc+ud/CAvNGTtDtyV/Bf
	 425qqYiqRZLKJiGBbOrKty5JByXFYNJVzfT61Enrz57SR+cOd3r/3J7mnfksnRX6AknKH
	 0tIzBCfC1j+i+M1VHCbejqXQHTu4j55yBVZrdGS7SVVWqI9pZZc/PJLzry+WiRuMF1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ccANxnlM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A380606A31F;
	Tue, 29 Dec 2026 18:15:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ccANxnlM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 932B21F000D9;
	Tue, 29 Dec 2026 18:15:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798568152;
	bh=ejt9EAwh7gwrRpPgwn7eg3obRVpPW+8J7Bg8a39hVmU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ccANxnlMXAHIvZKKaYG0r5FB/fm9rtceOeGCOm2FiPziw7e4i2Hc/1ndET9/aA3th
	 q/R8gNVuCNeuj9jlnDHh/2ji93eTSJmCozkFbO304K8ZQpmMYi2MUxi2iCLeYKaveA
	 s+WU92Omq+hlrtFo1sZWp1ntay9Ze3V/Swr23pRx05MuuaT8zoP3r6jpve1l/8qeMV
	 5LWT9E6weIiJcyyieXgNQCA+Cj+6go1Zpzg4VNFOgYocrJmDK4+AnStQyUlNtvp5PB
	 2yeHO5GVzrH3kQ/IeH9HvhIw3Paq/kxKlt6nS5pRPWdJxOSd344npaEjXmIQgUULxe
	 SrUCCSoFz+/wA==
Date: Tue, 29 Dec 2026 19:15:49 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: linux-man@vger.kernel.org, shadow@lists.linux.dev
Cc: libc-alpha@sourceware.org, linux-kernel@vger.kernel.org, lwn@lwn.net
Subject: Re: Linux man-pages project maintenance
Message-ID: <azP0I8E5O5GGdg4b@devuan>
References: <ay2sbs7hA4yy04_x@devuan>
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
	protocol="application/pgp-signature"; boundary="z2z3mjg7phh2djxx"
Content-Disposition: inline
In-Reply-To: <ay2sbs7hA4yy04_x@devuan>


--z2z3mjg7phh2djxx
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: linux-man@vger.kernel.org, shadow@lists.linux.dev
Cc: libc-alpha@sourceware.org, linux-kernel@vger.kernel.org, lwn@lwn.net
Subject: Re: Linux man-pages project maintenance
Message-ID: <azP0I8E5O5GGdg4b@devuan>
References: <ay2sbs7hA4yy04_x@devuan>
MIME-Version: 1.0
In-Reply-To: <ay2sbs7hA4yy04_x@devuan>

Hi,

> Date: 2026-12-25 01:08:48+0100
> From: Alejandro Colomar <alx+linux-man@kernel.org>
>
[...]
> As I did a bit more than 2 years ago, I'll ask again: If any company has
> interests in the future of the Linux man-pages and/or my work in the
> shadow project, I'd welcome an offer to sponsor my work here; if so,
> please let me know.

And while we're finding funding:

This project is a lot of work for a single maintainer.  I have in mind
a list of contributors (3, to be precise) whose quality and quantity of
contributions has been great in the past, and I think any of them could
help co-maintain the project.  I know they're all very busy with their
jobs, and not able to do it in their free time; but I also think they'd
be more than happy to work full time in this project if they were paid
for that.

If sponsors can find money for two people instead of one, we could get
one of them to co-maintain the project, which would improve the health
of the project (and the bus factor).


Have a lovely day!
Alex

--=20
Alejandro Colomar
PGP fingerprint: A9348594CE31283A826FBDD8D57633D441E25BB5

--z2z3mjg7phh2djxx
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsz+NUACgkQ64mZXMKQ
wqkLJw//fQNT24rVn25bqj5Yx9+9+fImFhRvoA/HHfzMxtAyEppTYN3pb+bLpfYg
MOjECg/uKcra71YmLqQUsCKAZ4eVwOyCZPcCIgvfFq6OhkLzqHvZt+rlh/3n/5LK
ngKGxGGRT0NifGjoLb6bwhMd0cdRxciye8sLee6v3dkJJUEDcbPi2Z+D+WhtYpm1
8df5C1k2CjNGDIyN2YQ1YtFgUUvElQsy/RTjbQRIN4Q+dE61Vytdloe77xephNJH
EcjYFkh9L+GfTYOhud43En+C74wPbM81c5aJ7Z8a3c/3CuYISYJTSYeZxv3GNr8i
j7Ufx3yA1GN9FUbl9U5Ydzd1I4ED5f7zz8kg2v88xUd9gxgizBLVVVqJpgYA46Rn
p1n/pIVqTbEq28PI0Q6DHFW7ciqvZ0ttJA7xuID0ihaVhFQMYzvvoEgSuKdXR3Uk
irXTZDydct5mqn3CW1g721kueUyKhz8JI7KPN54LPvSmKHpbfdkRI4tUi9mLc99k
5nQy88/iBE62EXwt3Dz4TEXopcX2cQsRpNlSUHdcuz3cDPa8QSCorvkAcq/yEqNn
QSnT2r4sn4U++X9mP0tAWMtK98oTNiW3XDHxSDE90S+bBlru2LLAyKafRiIv+WwV
nw6PAqhghAY2b7VIzzEkzmOt/x/nL4ziuK0IBmg9OibmbOhUVkI=
=4z9A
-----END PGP SIGNATURE-----

--z2z3mjg7phh2djxx--
