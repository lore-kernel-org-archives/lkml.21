Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535787;
	b=1eqqQmRr2Mw7FphLyYfnzw89F3yWeXbNGUrLjT1Zomn89MwfYTOnIIAzhyiTqr52JYj0
	 o0KAvoshzIFT33Uc9epQdTfO7GY44lHnOPyDXzDCkIFARflno2n48SbnZYmEf5g+pKI+i
	 ht7f7HhuGda5IexMEp396v4bcQZFbUSrX+1VtXm8vKPywZua1Gws1lXKrb5s7bXiCRT2H
	 i5MnS2/R1QbJtx1gfInol9Q5Tl6m3dfrtHs7Z+4kJEe+H8lUR+ORZDwETcENQ4fYz1pli
	 Jj8n2dR3G57xyNYLT8phd/fU7B0tudvNvsKFuQnwExj3sjpq8g8AhGStzrx8NZy4tTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535787;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=52A7q/vI0grNIaIaoWNpDkgMKM5QfrlEDbwrVrdntDI=;
	b=r9AnsAjrfksWc9zzp5GRgG2S4uqfyM8jwLAFUj+PelweyJqBMGw8YJbdwV7CAM7inmxC
	 CIXQjjw7YJUrTIDaqaJnD/2FX000Lanzg6f3rafG0azaAGbkpLxBTNNTAjLIYknzK10oP
	 coWp6la7lk1cHrcTwlcWaJ6B7GENaRJEQ5CZZbHhWcAgrfWnQmNKj9LRI+F7k0A9GXxzq
	 YCQyZHdk33opsN7r+zUXZsy7T3M/WylSje30mAwRXKlyGQrFHq8Fcl2YufmAU7bH6lhkm
	 k6KxpEuI0vQCzZEO6m/mBJrWLxjcpPcq3MzbmWpNHsKEPvYoGiZirncQTTRzI/cFCkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZQo/BszE";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A4A1606A334;
	Thu, 17 Dec 2026 19:29:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZQo/BszE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AAEE1F000DA;
	Thu, 17 Dec 2026 19:29:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797535787;
	bh=52A7q/vI0grNIaIaoWNpDkgMKM5QfrlEDbwrVrdntDI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZQo/BszEgo6hzsgpOvHT0UG4CIgBQy0EYjR1K3NNIrqKcHgW6DQRv1p8Na6RyGIWZ
	 je+fHuwLJrR8VuHegb8dAnw/AY60H5ay+IzKtINvs+uCyFr9M1saAUBGAj5OaRowxt
	 z7q+Ize00wm3dNqC1/y8Kny9iZPs9BEPGB2BYP2fxs149eu3GP37CSa3l6vG3STOfl
	 YfaN3kSvSBGRh7CqO5Kokqvl859ifwY77qtxKKjsoKijM14NnnXgaPEkC36LoK3yrz
	 tMgALRM1i4SqUKhCkhtYFUcpkNZQK1kCiOB0X9acNBswHbSnXFMt+3VxRpBpobcN5p
	 nf+xtglEEJwYw==
Date: Thu, 17 Dec 2026 19:29:43 +0000
From: Conor Dooley <conor@kernel.org>
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Zhang Yinkui <yinkui.zhang@nanocode.cn>, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/3] dt-bindings: vendor-prefixes: Add Gedu
 Information Technology
Message-ID: <20261217-catalog-hull-721d611d9232@spud>
References: <20261217165244.2284702-1-weihong.guan@gmail.com>
 <20261217165244.2284702-2-weihong.guan@gmail.com>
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
	protocol="application/pgp-signature"; boundary="fOWFXfWK9MbKaJpF"
Content-Disposition: inline
In-Reply-To: <20261217165244.2284702-2-weihong.guan@gmail.com>

--fOWFXfWK9MbKaJpF
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--fOWFXfWK9MbKaJpF
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayQ4JwAKCRB4tDGHoIJi
0tnrAQCFWxvChOEbbAbkHdC63ZTxrMJJsdIgzDQCBnVO6tM1kwEAsGqkWoQSy8sE
HmX0/FAOMtYIeuSK0NW4av1Urlk8YQ8=
=AK7n
-----END PGP SIGNATURE-----

--fOWFXfWK9MbKaJpF--
