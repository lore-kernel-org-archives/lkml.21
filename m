Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618444;
	b=CRt4hH4/3RcHIeOquGQ3zHf3kBGR43hvRrU5pdm3aFs/f0rrv3GZl1NUisI0dUISFodO
	 dJNApSS0A3gcTmY+dFrMbAVGRdstIqF1Lm7P2psJ4bj/hs3wQvRMccdom2f5j9u7ZxZQR
	 S2LKnFQ9k0sMyQ8oV/kNRXkK3eDqtm1V7ezznn2vKvjcVTyuFQvmA4FZz1n6r2021DubT
	 q03krBr8gpAo9MzIfX7QIObpRfK/EG8Umq8f4jx2kheZg5rpFaao2jp7wR29PYOMIIMxO
	 lx7QLz5phfgmEkoZb5ISjTXH8irqu7U7rrcxrR3/V+WeDRh4i2zA9aaPxa1ineyBLSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618444;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=aoEZUopI9Pn5nLvu95UIxi05C3OCqZfeAiDQ4WeWIW0=;
	b=L0MeeOeauwYieJcyKVyNjXatmJ4zv8oaTy7ykbB/Jg0zybRGxciP5l7LkEliRjD8PUNf
	 cjgy42NY7JwJFT94yLUlU6WogfuGFWXDgTV0jmTv3FCmCn02g1IoUZZ7Cn7GYFgtChmsO
	 rR9KfHnZnpCg1UiEYkAhWx89mZhSLIBliEOYxmUUTfZioLtU4Gs+cGk6BP6TCmMBx6rtw
	 YcpLNeC42cV/Do0ml0uEx+9N6VUTD2KUOffymeiUCInFnX9yyLYQwFtQzVnxjRiD3Q0X5
	 dhoEI8o/PQqhDtNYfTob8ciQCiVFuPMY+JFYPrKqb6S21grDbhbH5mBjC0YA+uC8smg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gCslQqgk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE3F0606A32D;
	Fri, 18 Dec 2026 18:27:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gCslQqgk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75B1B1F000DA;
	Fri, 18 Dec 2026 18:27:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797618444;
	bh=aoEZUopI9Pn5nLvu95UIxi05C3OCqZfeAiDQ4WeWIW0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gCslQqgkdUMCjE69YFj/rhKs4YvEGER6TSx0QxNDSEdhOrnZbg+Z3D6JvzDObRV7w
	 9G/HFYYcViXIoMbprZ/9cY4mUuGJatxex+yohe/VHdPF2I7HZffCLkmJs3OVNvFdjN
	 jmXiyCviOMEsm9LlBWCtj3/uDj/P+xVtzXa5GxPptRT6A6mu9zeSr9IaftBm62J93D
	 lOT5j2zcRpwj8xpII81d8GKj5VrE7roCvVexs1QNC9vWSKgqyK9perjj1sWOt7ZsZL
	 9Jw1gX3Ar7oWb5oR70vczxmzyYDIXSnZKvOyiz6bMjnCV2luohpiUDTKau1JaMY56b
	 GZ1cyyga/nHaA==
Date: Fri, 18 Dec 2026 18:27:20 +0000
From: Conor Dooley <conor@kernel.org>
To: Arthur Saylor <me@asailor.org>
Cc: heiko@sntech.de, devicetree@vger.kernel.org, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, shawn.lin@rock-chips.com,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: vendor-prefixes: Add NLnet
Message-ID: <20261218-elephant-scribing-a7eee8b9452a@spud>
References: <bUhPTkswQO2GM8OO86VNtg@sntech.de>
 <010001a2841020e2-34425869-1440-4c4d-90d6-2d80be2bcd80-000000@email.amazonses.com>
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
	protocol="application/pgp-signature"; boundary="xuNOvYrHD9SW7Gds"
Content-Disposition: inline
In-Reply-To: <010001a2841020e2-34425869-1440-4c4d-90d6-2d80be2bcd80-000000@email.amazonses.com>

--xuNOvYrHD9SW7Gds
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 12:52:59PM +0000, Arthur Saylor wrote:
> On Thu, Dec 17, 2026 at 01:00:03PM +0100, Heiko Stuebner wrote:
> > I _think_ this could also be one of these cases, where just an existing
> > thing was copied.
>=20
> Hi Heiko,
>=20
> Thanks, that's a fair point.
>=20
> I looked a bit further into the history of the board. XiGuaPi appears
> to be a community-driven DIY hardware project in China, originally
> offered through small group buys [1]. There may not be a conventional
> company or commercial brand behind it.
>=20
> One possible explanation for the name is that the organizer's online
> handle contains "=E5=8A=AA=E5=8A=9B" (Nu Li in Mandarin), whose initials =
are "NL".
> The same name also appears in the project's official QQ group (a
> Chinese messaging platform), where the firmware repository [2] was
> shared as the official source.
>=20
> This is only a possible explanation, though, and I haven't been able
> to confirm the origin of the name directly.
>=20
> The NLnet name dates back to the original board support in April 2023
> [3]. I'd prefer to retain the existing compatible for consistency with
> downstream users, provided the prefix is appropriate.
>=20
> Given the community-driven nature of this project, how would you
> suggest we handle the vendor prefix in this case?

To be quite honest, I don't know. Geert suggested using the Mandarin
characters when I mentioned this on the dt irc channel but I dunno
about that precedent. Maybe just use "nuli"?


>=20
> Thanks,
> Arthur
>=20
> [1] https://www.right.com.cn/forum/thread-8302811-1-1.html
> [2] https://github.com/6ang996/lede/tree/rk356x-xgp_support
> [3] https://github.com/6ang996/lede/commit/55e5e8244f668e983ece3891b2c6d2=
9aabd02922

--xuNOvYrHD9SW7Gds
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayV7CAAKCRB4tDGHoIJi
0kftAQDcsvTknYQrk24sVbhNdEzKi3GmWDYPpA3M4IVXdtcXFwEA9U4oBlRwEyeL
ANQ0B7tzg3mOcsO7PzbMWGM2YgBJjAI=
=maMn
-----END PGP SIGNATURE-----

--xuNOvYrHD9SW7Gds--
