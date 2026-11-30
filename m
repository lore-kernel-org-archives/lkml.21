Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044685;
	b=s7hcB6I3h3nGVRVoO1s6VGu4mqBYf5y0cLKp8lpij1WEnovDidrb/OtKqm6ZJ0MX+3Cs
	 8t2jswLSFAsLhPWCoM8PoOFjuLecDOHdR4hCdixdBOKbERcN+i6/yOeNRM5AUyUSyuD+D
	 Hnh7rtqOYTKS4o79ejF/1ovio4oq2/1U/wXf3bIq/1eTxGsZ9+3c9u4k5Zmhogis62GBQ
	 uhI6YVpgFNFUyoKw+0P+QDTlwSR7HXqgiluTN/mXv3q3afyh1fBiUtCyK/8r3Rm9oqfJt
	 Xxh6froXVGfK0F2NBAqsOjk9PO0Lt6+fMg/Swo0RSwgYezMSQgFUi8g8O6q/FRTGxkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044685;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=Ahr2z2iS//i1JiEnFB5Pg0RbIS1sg8gLK1+nkhLVDt8=;
	b=scRS0zf83RoIGxs9XwOq5rJu2ZUmE9OYlZ/FNPKE1Ypbdc+M8WxV7xtY24X+o0BGS2gx
	 w3BAiq/4KOw6hcnXevDPyY55+3GDE3p0Wvz6AcPOZhoZ/oZoaSDQc+lrNJ8/glYHq7zSZ
	 Wp3mVQ5Eq98418p3DZ4oi/wgrEIR0f7kgc35Hn6QblvbrRc5FnVv2/QWK6ZT8IXoqkyKM
	 Dw0Wl4DMhEMW1BsxAoYQiE1TiPycxpP6/vjnr78XegOowmkTuZDWtii6NREeHSalOgmsL
	 1OZmzTYEjABz8hfFSgMB+Hsf8DgyLRo7uDD7Lso8AnMi6WAAt61mmgtu21S/3p5rfnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S1xW7182;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FD2C606A31C;
	Mon, 30 Nov 2026 13:18:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S1xW7182
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94D121F0089C;
	Mon, 30 Nov 2026 13:18:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796044684;
	bh=Ahr2z2iS//i1JiEnFB5Pg0RbIS1sg8gLK1+nkhLVDt8=;
	h=Date:From:To:Cc:Subject;
	b=S1xW7182Sy2I1sAgjFc8mPhzBSHJPWfIUwVy3/aW6hRmbYAVPOvSFxKCGDY9aWDD1
	 ayY5fV2ZRLpxaip0NyiX6JV1jEQ8J5KEXUF2C3eN04SP+4kjAz04AfjZ/HF5PYkZEK
	 kF9UdJOjWHvPs/H5GOz6RiW0vb2H/fwnO7i7HHkFzCK/POPuN4V+U8w6IKnLK3HY44
	 9HUnBCnPmvv20BLN3ynOKumA0p0Nj0WnyZbJwXtBoSLsLiTHZvIISLOU4QwWSn1Ogy
	 6ZuE9NFeVsJLYCYN1BJW+P34dkNfS8ilBfXG8hk/tEb6b+PXBzYKVq6OArqLOIEj0t
	 VBm1Gx1XSFCTA==
Date: Mon, 30 Nov 2026 13:18:00 +0000
From: Mark Brown <broonie@kernel.org>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <benjamin.tissoires@redhat.com>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Missing signoff in the hid tree
Message-ID: <aw13iNLdNgERMTe5@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="3vRQT5nKgzV8qBX1"
Content-Disposition: inline


--3vRQT5nKgzV8qBX1
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Commits

  2fd9dcb0aeb85 ("HID: spi-hid: add device tree support for HID over SPI")
  5650fa1193f20 ("HID: Add BUS_SPI support and define HID_SPI_DEVICE macro")
  13e66e46f131f ("Documentation: Correction in HID output_report callback description.")

are missing a Signed-off-by from their authors

--3vRQT5nKgzV8qBX1
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsNd4cACgkQJNaLcl1U
h9C0Ywf/T73frlFiNrHPVHYWxHOGFpOZ1iaSGTDBVPPKH9ScQUXHyeQ3s/vM+mrP
0pWPQK1C9wr4LTr4hvLqHHpZ1kuY+HyYEQNnXdJfNv9gwShiaSKx65oI3zkB7wkr
vjS2Z8kGaauFosKJGaNPJ1WK+QJKsuIcoYPE9jyHfISNVWUVcPZLQeNs8fa7ZsMY
zXlplEWFhmEX+fgxdL7LCOOh+UXak1X8Yedk1xR7eArYByPVjkYdk4poj2hdfL7t
aGsdypDN5lZZu28BlTSYIA4wXIcSc3n1VRH4IiM7rLYEn6TIw8VSuB7nslPUxx+k
qlCYTeVsoKwFYtsc/3kqorA3sXj+2Q==
=y0Ls
-----END PGP SIGNATURE-----

--3vRQT5nKgzV8qBX1--
