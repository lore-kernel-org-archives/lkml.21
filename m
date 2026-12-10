Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896676;
	b=zGqWwhzwqjHUSOdxV/SMHbgMtrIoNlH6lCq7Gwtta535JQl568FV1+qVgdZ0U7EnIG8+
	 kjtlH1hvZEoEyAOF/UEIKadGQOHS3YLVJsJHXfhZ/QMmeU8fecKyIN0NhN5nXVtqfn4zk
	 XbJaEKVYod9q6pG0hU77OjjXhE2O/1I2yXi4nVb1ckpRfiu96NG8nBQSOP3FBlA8jUKU4
	 3xzJzVANxHZXoK709kb/3Nm/27Z0oDotEWgSo1Jxx5jeHlg8byRpVvyCnCYo/qGiryNf/
	 rWhCTic7ATdmEoErnhbqn0baQIplQCZTFCzCK5GdCBVx0GuUFucSUnyPgqa3wFXP5yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896676;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=+X50am3oyT/mphlMrI/X0rdDoW1RcT60VLj5Uhp5X5Q=;
	b=ZslOfKalUFu1SFMkNwwrMCmWhe/uNvictG5VEWWPsxXhS7CBPRKaKens6u71Gz5CoQJT
	 xg9vFN+gYAm77sUwaMRyUFBkI7DQ6jpYjjZ/gwBkZofNgLYH5Nfw6r2N5K4ySF1/Mtik5
	 afRmryXIkTYEukvWLE1Al8ebHLk9W817tYI2W7mWpjylxbF/GJP+aFxqHjVSK6CfR3UxR
	 BJWSNlw1oi1L24pTMvikx2PBHFcCxDZZBG2i7SDPxTBnvtBaAdA1XK+Qb/32t7BoiF7No
	 ZWX/dAdVqvXxE6xJ7jX8xr8BX8N9uv0vCHFK6EWBLDoFT7LTn8fbbjWN2DlwIty3VPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=JFwP3Wk3;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78C20606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78C20606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=JFwP3Wk3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=+X50
	am3oyT/mphlMrI/X0rdDoW1RcT60VLj5Uhp5X5Q=; b=JFwP3Wk3otmNGxxIGSaj
	E0N01RZQjCb4Qd7fEbPpdEgBMxgD7mmUNj8eKpPyuH5cxdmYJwtymYFotI3HPO/j
	ME3bWESuh8XLCeRtH9ar0sKKdYYdhvezamPWo/hOTUYy0asFHLSAkCjM4Tyj2siA
	bo/Mspfjx0IY6ZzD+OdXnzr/IINBqLHtgiFBpQnx3KWKQ+tHn5FStj9VSPvCGyD9
	EAxpJQmfnONFxk5pyGWns61mIBj6kwN+Lx+JCY7U57Y9BIMCtyV8a5kOiVghd7V0
	vx0MgVzYgh80ibNq5fLuUqfssdPddpVfA+Ri8vFQr3hRENuUJS4DiuCbjxmlderT
	UQ==
Received: (qmail 690495 invoked from network); 10 Dec 2026 10:57:52 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 10 Dec 2026 10:57:52 +0100
X-UD-Smtp-Session: l3s3148p1@OQLUm0RiGOEujnuq
Date: Thu, 10 Dec 2026 10:57:51 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: khendry@reliablecontrols.com
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Magnus Damm <magnus.damm@gmail.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 2/3] clk: renesas: r9a06g032: Add reset controller
Message-ID: <axp3n52PEkxuI1dG@ninjato>
References: <20261208-rzn1-miic-resets-v5-0-ed858a6ece8f@reliablecontrols.com>
 <20261208-rzn1-miic-resets-v5-2-ed858a6ece8f@reliablecontrols.com>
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
	protocol="application/pgp-signature"; boundary="WoH17fUblxOf8bM2"
Content-Disposition: inline
In-Reply-To: <20261208-rzn1-miic-resets-v5-2-ed858a6ece8f@reliablecontrols.com>

--WoH17fUblxOf8bM2
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline


> +	error =  devm_reset_controller_register(dev, &clocks->rcdev);
> +	if (error)
> +		dev_warn(dev, "couldn't register reset controller (%d)\n", error);

Have you tested this?

A missing 'reset-cells' does not lead to an error here. What will
fail is the MIIC driver trying to acquire resets. Which would be fine in
my book. If the DTS has resets for a device but no reset-cells, this is
simply a bug. If there are no resets, we don't need reset-cells.

That would mean, however, that the above can simply 'return error'.
Unless I am missing something.

Or did you want to skip registering a reset controller if there are no
reset-cells in the DT? This would need extra code it seems.


--WoH17fUblxOf8bM2
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsad58ACgkQFA3kzBSg
KbbT3w//QscxAm1YcLZ5o0ZNzFU1GVmhSOZb78NyvlYrcf9sUjmTPhhVDl6r0kNF
fVSPv1vet0aYypi/8XrJR+wOIH6e8SFonNbYfB7WT9Psr/G8p743oF6osZ5uIzLW
WgH0hAY8OXVcw6Bonh8GQZD57X1A6uK9WCBktziOjAktC33spuEiouwYuW3D4X8l
Ad59smxC7iyN7NzPRwqIClI8zn0xTuxd9WT0CU6dfaDVQP47j8dKHSb3+K8qAJIo
IXeqqFeQyqjH9vBNACIFEcv7d3Ga1nblqbSQJJ6wBSDUzU4nkk5bmV3HM5kGwITZ
xi9vx+eO3wNdlcajawChKrCdUkLPGf4bcdYfS/twnSRMbQ0DkTnhJoYnqkZ1EG6o
4S+3sbUIGVICsAOlzId3bUvm7Er8iXFZSQyw7HN9u28hq13amO1QEZrKUclHlBOg
4harrm0N3EqQCwm9XL1R+nq0ZNEDTLn5mWqq7dESzFsTKdhI0tLlUK96qyryBSs1
cbt1Vxf/rhVDH8uqjhI/GA+iCQdNTp+vyQQIBUz2pt2qQYy2JcLsf7wiibczAUZT
O0JDND0VerFOQwduXhYzymgmKBX1UlH71s/S6ppxVgwgaYnAkfb0V1IHVGAdi24c
YxlC2uaLXe1V23TMK5lEdwwLgBHDCBX8e5k7brxb+sv4fbvHyKA=
=pwvB
-----END PGP SIGNATURE-----

--WoH17fUblxOf8bM2--
