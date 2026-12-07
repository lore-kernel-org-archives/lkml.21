Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660669;
	b=1nVev/+0IxqB5nlw1jcAy30b5lpcvWjNi3vYcGcTuEiclD52oI5Y2FAT972eXctcv1il
	 RiBuUG/SwxpIqGG8Q/kcxDxwsMRtv71k7Vc8Mm2IdFNIJ/9jgiRs2flfLM55omh8wt+18
	 BXbZfyBDP1LbOCo/SLgc/7OnGifofkrefCBxLV7GJDvuqkFfltEJkaowz+0vBkBb3vWOz
	 1UrzdPVirqUMn7L3CpgGjISPCK9+r4j/w2M+uuwP+usB0lHLX3lQE86D+fEAy3B34saEK
	 8y3ZJeQiHBspF/6OU20Epta0ucpxU3pNCk26rHSaz67YZ25z0aIdBRAii5RebN9hyzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660669;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=zk/+fuzxDZllZWDdG3zK5fyHY5iWRR7QS3WxONgJbqU=;
	b=WZfRMdfbh2LDXr2p2ERwdYfCIzWjuPztYqB71xeeYYhckIcoclHhOz59ssSqDo0uZHAS
	 X9BTnHm3vWD8mtV5O6cpZ2FQ4nHlLXMtngl3LRvcWcDxDEwEF6LDjbIfmkdYplcsMHliY
	 G1AYGKO8+U3B6xgzNTtDazhwJLXTJz+npiIx24pPQMgMwxCPqeR9i5EQWFrasu079HhH/
	 RDf9PnlVOoS18EV2dZ7raTVR1CeXD97/Tn5lioM/Qtmfvaf/+XyEjZRgDGnBY7NeQt+rT
	 UQP+wdMUrbNY26gmusMG/4bDHwlNCagaXWzUFkzXXsLBSlMxhqHUXnvQQQZ++61oN/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=N9AgnqQu;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6369606A31F;
	Mon,  7 Dec 2026 16:24:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6369606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=N9AgnqQu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=zk/+fuzxDZllZWDdG3zK5fyHY5iWRR7QS3WxONgJbqU=; b=N9AgnqQuxBvakg4MeE8bCq4VA9
	cBKMEPtdJmpmRpb+Ne85itF+/E3aPzECp9LNJ6VCkilP248qAp3co3vh2qouQGqX4U9hvbzHQfwTM
	RwJ/nLTl1/InPo8TECGxY1QVbgRreh4i2YzpV2NnA7OhGsI7v8AIMJrB+RK/8hmR/lMPBWMiHbThd
	2Bdclqt9q3Go7PmcR29TS7/WT0wwJjV7sprjWOEORasd4EoiaNm22Yiub9KxHZgwssRTlW99gYyZ8
	L6mVOnMIHnCfqKUIYyt99oS5WrXu7oo0kipbGai9a2DqAxDb627irg5yF+ZIzllJW0nJIINcBCJIB
	8MSgkbrA==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Shawn Lin <shawn.lin@rock-chips.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Ricardo Pardini <ricardo@pardini.net>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 Kevin Zhuang <kevin.zhuang@focalcrest.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>
Subject: Re: [PATCH 3/4] arm64: dts: rockchip: Add Mixtile Blade 3
Date: Mon, 07 Dec 2026 17:24:21 +0100
Message-ID: <vaj6LVKdS1KOGcoThJeXKw@sntech.de>
In-Reply-To: <8IeTV-QQQyyjx-y6fVOHOA@sntech.de>
References:
 <20261206-rk3588-mixtile-blade3-v1-0-49e5e73f3968@pardini.net>
 <0543a8a1-b303-4268-8545-5fb0494b7f12@pardini.net>
 <8IeTV-QQQyyjx-y6fVOHOA@sntech.de>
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

Am Montag, 7. Dezember 2026, 17:01:11 Mitteleurop=C3=A4ische Normalzeit sch=
rieb Heiko St=C3=BCbner:
> Hi Ricardo,
>=20
> Am Montag, 7. Dezember 2026, 16:42:19 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Ricardo Pardini:
> > Hi Shawn, thanks for the review.
> >=20
> > On 07/12/2026 10:41, Shawn Lin wrote:
> > > =E5=9C=A8 2026/12/07 =E6=98=9F=E6=9C=9F=E4=B8=80 1:38, Ricardo Pardin=
i via B4 Relay =E5=86=99=E9=81=93:
> > >> From: Ricardo Pardini <ricardo@pardini.net>
> > > ...
> > >> +
> > >> +&sdhci {
> > >> +    bus-width =3D <8>;
> > >> +    no-sd;
> > >> +    no-sdio;
> > >> +    non-removable;
> > >> +    mmc-hs200-1_8v;
> > >=20
> > > This is redundant, as the sdhci driver already reads the supported bus
> > > speeds from the capability register, except for HS400.
> >=20
> > Indeed; this was meant as a "HS400 doesn't work" marker from a while ag=
o.=20
> > I forgot about it until your review.
> > The vendor kernel (6.1-rkr7.2) works with HS400.
> >=20
> > So I investigated a bit; in the vendor kernel, Yifeng Zhao (in ed08d01e=
c6a94)=20
> > changed the RK3588 HS400 TX DLL tap from 0xA to 0x9.=20
> > That was only a few months before the mainline port, which has 0xA to t=
his day.
> >=20
> > I've just tested, and on Blade 3, HS400 works fine with 0x9 in mainline.
> > Unfortunately, the driver ignores rockchip,txclk-tapnum DT property for=
 HS400.
> >=20
> > Do you think I should submit a separate mmc series for those (0x9 by de=
fault,
> > allow for DT override)? I suspect it might help with other boards too, =
eg,
> > Armbian has downgrade-to-HS200 patches for Rock 5B and ITX, and I think
> > Sebastian/Collabora has the same (added him to Cc: here).
>=20
> The difficult part is, to not bleed controller internals into the DT.
> Similar to the gmac's tx_delay+rx_delay values, the "tap" value seems to
> denote "delay element number"s of some unspecified unit.
> (and the gmac delays get flak for that exact reason)
>=20
> So for the DT you'd need a value with some sort of unit that you then
> could convert into that register value. Just having "random" settings
> of "0xa" or "0x9" in the DT won't fly.

should've read the code before sending ;-) .

So 0xa is DLL_TXCLK_TAPNUM_90_DEGREES, so I guess the unit is rotation
degrees ... though finding the degree -> register value might get
interesting - i.e. what number of degrees is each value-step.




