Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659287;
	b=nIcfxDirlYEu4j+toJ1ubNVuyl5bAykHBfCEzEnhW5s7pHq9tyRb5MUAI/6kndmsIzHR
	 3JdC/ThNE+CrB0XLvAMzIZFd3TAWxoMZo0p6djJnirvEBrGzB9Vh+8sgNBB42ieDGePtD
	 59Iij76GhAss8/mFnzChEe6FOCo2YIA09/ExWM3HDxDOKs5LOOHQNfLPpCw0YVRIeiM2P
	 zIi4jTgXVbeAzu+DVUf4jySf6JuThBOPme+OGpzydrg2aF8Gn7hNiGLu6OLuYKI/g9S9D
	 gUcouOAhQh0vR8T6Mv4vvyYpw61zm0yz1ksxACb/D+fvOq8aS1yBqeYlsdi1CxFPWdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659287;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=FbEmLegihIUPTfWZG5rbFYvSRISqJKkOf2kACu0ADcY=;
	b=ErnfKOudZGBCZjXkPWlpq9+W1qOOn6jUj66qbizeL605K4wjmMIylADXxQJbOQOUNvRR
	 pTEp15k1LJrPWWAEoXU84EVYbUYYE+lW/3tuTuVlOPsb4/UAmQKrdhf6Xq0R8r4FdfMoI
	 MWTNmN2k5uFCwxCWQy1cH6IXauAxLHr3MEiCeUucMNxFzRRXdri0o2AF3M9cGLvpqrpo+
	 W0/7Uwo7cyZEg7kag1wdH+i86ogYPIEOBvsWsLtc8aU1KimSmNYApnKTDcrRZ1etcMQxm
	 k+6ZPyt7W2ffc49wIGfJvRQwgqVyVUKNln3tEBc2Hm74i6F51fd+s4707tYssHiWFeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=x09LD4Nu;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68E5E606A322;
	Mon,  7 Dec 2026 16:01:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68E5E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=x09LD4Nu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=FbEmLegihIUPTfWZG5rbFYvSRISqJKkOf2kACu0ADcY=; b=x09LD4NuONP4afLKA69tJm5lSe
	fD8AHeTnw2IaPAUkzEETlj6jooTj4LO1J1PgwvVewwxfcgdTIdoxJ3ViqjULnt4EFyzDJkbG1tlUK
	tF9h2W/RSuGMmnvdod+PbPs5cNMC6svumtq9r8hyPyQyNDfOJpMIItVhOrKBqNem2NJkFVu6R/3eV
	3BrY73lQZoKS6FmuKDb8VZkQcrx03aP8/dOcnrTTotSv3Bo4jHcjprvpK+bU84/khkzMUDsddQZ3y
	dvT1aPhOTXo1rEU2wh/yPSHoxezELvZR7TL6MIXCzHrLq4I5v/MvIQ4W3quRU5zS0zRO7/USS3U2+
	BqLU4QbA==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Shawn Lin <shawn.lin@rock-chips.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Ricardo Pardini <ricardo@pardini.net>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 Kevin Zhuang <kevin.zhuang@focalcrest.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>
Subject: Re: [PATCH 3/4] arm64: dts: rockchip: Add Mixtile Blade 3
Date: Mon, 07 Dec 2026 17:01:11 +0100
Message-ID: <8IeTV-QQQyyjx-y6fVOHOA@sntech.de>
In-Reply-To: <0543a8a1-b303-4268-8545-5fb0494b7f12@pardini.net>
References:
 <20261206-rk3588-mixtile-blade3-v1-0-49e5e73f3968@pardini.net>
 <90471fd0-37eb-4d5f-ae81-297077ef5db5@rock-chips.com>
 <0543a8a1-b303-4268-8545-5fb0494b7f12@pardini.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Hi Ricardo,

Am Montag, 7. Dezember 2026, 16:42:19 Mitteleurop=C3=A4ische Normalzeit sch=
rieb Ricardo Pardini:
> Hi Shawn, thanks for the review.
>=20
> On 07/12/2026 10:41, Shawn Lin wrote:
> > =E5=9C=A8 2026/12/07 =E6=98=9F=E6=9C=9F=E4=B8=80 1:38, Ricardo Pardini =
via B4 Relay =E5=86=99=E9=81=93:
> >> From: Ricardo Pardini <ricardo@pardini.net>
> > ...
> >> +
> >> +&sdhci {
> >> +    bus-width =3D <8>;
> >> +    no-sd;
> >> +    no-sdio;
> >> +    non-removable;
> >> +    mmc-hs200-1_8v;
> >=20
> > This is redundant, as the sdhci driver already reads the supported bus
> > speeds from the capability register, except for HS400.
>=20
> Indeed; this was meant as a "HS400 doesn't work" marker from a while ago.=
=20
> I forgot about it until your review.
> The vendor kernel (6.1-rkr7.2) works with HS400.
>=20
> So I investigated a bit; in the vendor kernel, Yifeng Zhao (in ed08d01ec6=
a94)=20
> changed the RK3588 HS400 TX DLL tap from 0xA to 0x9.=20
> That was only a few months before the mainline port, which has 0xA to thi=
s day.
>=20
> I've just tested, and on Blade 3, HS400 works fine with 0x9 in mainline.
> Unfortunately, the driver ignores rockchip,txclk-tapnum DT property for H=
S400.
>=20
> Do you think I should submit a separate mmc series for those (0x9 by defa=
ult,
> allow for DT override)? I suspect it might help with other boards too, eg,
> Armbian has downgrade-to-HS200 patches for Rock 5B and ITX, and I think
> Sebastian/Collabora has the same (added him to Cc: here).

The difficult part is, to not bleed controller internals into the DT.
Similar to the gmac's tx_delay+rx_delay values, the "tap" value seems to
denote "delay element number"s of some unspecified unit.
(and the gmac delays get flak for that exact reason)

So for the DT you'd need a value with some sort of unit that you then
could convert into that register value. Just having "random" settings
of "0xa" or "0x9" in the DT won't fly.


Heiko


