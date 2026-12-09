Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843963;
	b=Ln4v/a8/PMOS+IzpioG8vcrNImtft7BvKvQTsYvCnoR4R+IHp2pwOe72WD0c3jij9gbS
	 oG6xzBAZZcRU0H1ILBJwTyGXvIuA6qRGgETbaGmfLUicgdWbfNnZr3sBsNRvWJ97ELUd6
	 +I1Q1AITf3+5eHumGBVlBV/dB7bbBsTY8T5ANiHgxT6o9M6tY9MPYG8lICH/EluUlHXPs
	 ezTEhMbnLfHHB4X3Qc6xR2wsuPJUbe/dl8t8SD7mvog9SKKQixG1BuS1kaXuDuj0nqR+R
	 V16AzCMC65WV/LCbYroYaync9xBv7p0umVckODxVVM3kXmIgNz9muEGpsmpHJozZ9ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843963;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=xS7XU04sltsVDCQ3vHiOzvjab0StOjFcw3NcbpJqxHY=;
	b=xVOK4XlOUpYBdRs0546LhIIE6cB1J8iFYdQubciZZtw/KpJxOSXoRJHsufjyLhvI/G2V
	 eSjcZnF3syJlGis8TUU/aadMktIylrj3YvX1jsJmsyZoOXPSGa9vv1nwO46yr305LzW0v
	 MnF8iMohL8XUkh92tep9n/pu2PVc31+vo1wNZfoWWPe2wr9CWl4w2b6QDW2xKp2rZhDR3
	 QZD1VUE+gIx37YJX7m98UXUCjc4ggzKm62/itb5rGcJjynmp4RNRc1xUwmG76QQhWK6ed
	 cY/AeGmiKulJilZaj8KRdpbzz92GIOfL18tJIv4SAfcWuYe+0TFncq/oycqzj3m9xLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=HVNh3HqO;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7A17606A323
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:19:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7A17606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=HVNh3HqO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=xS7X
	U04sltsVDCQ3vHiOzvjab0StOjFcw3NcbpJqxHY=; b=HVNh3HqOvttnbM5T9qtQ
	2ZNqhQgSE4wfoBVkua18Bxw0JP9UveOi4taVE9VXURdMUNNhxkbBZhKe1V5tRn3Q
	7S6SHxuGlJq0YyEsxmm46RP207b9Ht0j/iA+HW4Gki74W1qsDme4pmuPoGin8REF
	TRXWF5Oz8ywSAVM2jq2nHWWAl3h84Y2BRMQ8hy0Kb1HKcrPbDKM597xiNK4NWYa0
	uCv0SABbJ0L3qP+DeB3/po8xX9ViSBHAUVopDhS+3m13RSWitqqyXNuCzbGEO1AV
	JGZ9wjuV3/4+KTb5D19N5OB4YxGvnsGV7zt9Fm5dofsQtHWsXll1nu8Val4rwYQw
	dw==
Received: (qmail 410877 invoked from network); 9 Dec 2026 20:19:17 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 9 Dec 2026 20:19:17 +0100
X-UD-Smtp-Session: l3s3148p1@nBbMVThi6rcujnuP
Date: Wed, 9 Dec 2026 20:19:15 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Yige Jiang <yigejiang86@gmail.com>
Cc: Andi Shyti <andi.shyti@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-renesas-soc@vger.kernel.org, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] i2c: rcar: release DMA channels in probe cleanup
Message-ID: <axmpsDjHQGzH8B1P@shikoro>
References: <rc-vc182-v2-20261209-20f566d68802@gmail.com>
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
	protocol="application/pgp-signature"; boundary="en9jr+G276lYyDV+"
Content-Disposition: inline
In-Reply-To: <rc-vc182-v2-20261209-20f566d68802@gmail.com>

--en9jr+G276lYyDV+
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 01:55:38AM +0800, Yige Jiang wrote:
> The out_del_device path in rcar_i2c_probe() cannot leak DMA channels
> today. Only a Host Notify setup failure reaches that label. The driver
> disables Host Notify on Gen3 and later controllers, and earlier
> controllers do not support DMA.
>=20
> As Wolfram Sang suggested, call rcar_i2c_release_dma() after deleting
> the adapter. The call does nothing on the current path. If a future
> caller reaches out_del_device with DMA channels allocated, the same
> cleanup will release them.
>=20
> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>

Thanks, I like it! But I will give others some time to comment as well.

Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>


--en9jr+G276lYyDV+
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsZqbAACgkQFA3kzBSg
KbZwYQ/+MtwzG30SWAJ6TJ1NBn9blz8Jto4M8bSPcFzM/E6N0LZEQA1ATJ5GVjOX
OdhFoFBpE364GFccKbWWn5cKGMzWghp7nepVBTA5Lmdk3G0UmqhamtAD5PGrOqdC
0hgmg5FS3Txs7jEVGEMhIyEj3due1WpisLmgpHRoZ1soZ2Uyqohc3QTqLVPHEF/S
70iNBJEDyEYhCWSa7FNqCzniwdAfa788xj6APO0QIQdsUQo7Y2yAGEu6Ukz9w23T
4oVS5qpy+3/Q6xgska8HC4gnKmn8rYugTFDFQ6QAwDuAggHdpjRRVFbjFU0XIRWe
/PLdmpLLWQtbuhAXWgbcr1FC9+uq1Ei5mfqo8jzUk/WC4DQsJ3RsLkGVa3wp8Tyx
D93nr3hZ5I5LHiSD7UyxeI/lI4nGcifVJ+nmCcvhsqD69RWxaK2+UizZ991qNELT
uxjqx8Vlx10rt66mzeV02x6RE3DWwAsUl8IyoxsUJr8sopivHg9ceYqf+12Cm4F9
GUpMiYO29/zkMDGfxm5fhP3K0kijPNlqKfK61RGnFdnMsLUdwiXrsVFcrWwNjC0f
du/xD7yRQqlaJzOHV6N5prfStWv/D+392AWnnLfPxPpFpnvl9Dm/glSUqbskbyRU
sjT7wck8x24Sv5dRSDz2sjlWto2T8FPWmH+lSYqK2dmqFLI79aY=
=cSXk
-----END PGP SIGNATURE-----

--en9jr+G276lYyDV+--
