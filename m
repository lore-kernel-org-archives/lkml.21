Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921546;
	b=ztcu8/CBrah3ViT8LWsC8rbNfA8t3dDcVxyOCeB7juHcAatckf2O413/izil8Q0Y2etV
	 DA+/oWlLfez4cqyqfRsU4Bqo6y9f43Ccw3RtYmfdQVxyrn8jB6tGVoeflQSmWmM8QoPFt
	 2mul/tOaFdyTHms3s3CQ9EF0OH3FAhxKw0BuDoP5F/51dGHl2e53obJiVmLBWbAqG/WU6
	 A4pw8mvuUouU1krGZbW2iHoMsJ/dAss6xCoSoiOjPf+Wcys2PxbEyTmCrxBQjMeZLswFk
	 x07hvvlx0PHCWbreeddAmkMnFTUTNGjRca2KiTZ3p+81p8iTE+t104TDiuCH8FkUeCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921546;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Last-TLS-Session-Version;
	bh=wk1ZMaf3CaFytzkamOFa9qYC+i1DuccMRkwEqD6LDE0=;
	b=eRBr2xQXWhKUJM4+sTI/V4MXw4cuGTNjVmJSfK+UIBF0ABpg8UHHlI9oCd7Q3RYK/VHF
	 8ePEkK++sWB2+XrGKGAFhpCsVi2fz7AmfDxc3ClZBcE0EGBS5xuwajz/B56S84qEtv7ja
	 xwAUk2wNZC93bu/88z77mVZsU1K7x9W18UzphKPflqJPcf1m/uwgMrXl2ihW1KQhFSLSG
	 Yz6nYscf6Ydc4LNUdPdMqBEM3a06juGRy0ONDexEgQXqAUSNHlnQ+gfcXDHm/UZP9Qpnk
	 w1QcgEeln/kFY3p1FHEAsIlEPIoAentYDp+bXdw9k7BQ2zbvGdgkqLBhP6w5Rf8K/Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Jq8T4zzP;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D198C606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:52:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D198C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Jq8T4zzP
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id BE98E4E41946;
	Thu, 10 Dec 2026 16:52:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7402A60887;
	Thu, 10 Dec 2026 16:52:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CBD6611ED12B8;
	Thu, 10 Dec 2026 17:52:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796921536; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=wk1ZMaf3CaFytzkamOFa9qYC+i1DuccMRkwEqD6LDE0=;
	b=Jq8T4zzPcJywWMDhGRXfy9to6bpQs2Qkvg0Znj38V0m5vfzfUXUKOtSUHjZxbElyOVfMww
	2jkgODO1a+RA7kRwMgxTRvVkTLtq6tHmWdbLnEN70g6EsKvl1FO8r5IQx5i9JhNxMtudJ/
	FeAAiPkV0v6xvnM0XQbE106APSFsphB534rzwPnSmlNooazlRJxaIJLgxZo+VAhEHPZl4q
	9Q3uTac20jcHKdnAucT+Et8xJM86UkEevuGvwmmQoFJ/pE5NvAG8TX/Bq3XlDq2vCDUkcE
	EcOvlrxaSmvDea1rdVteOa5HYqGmMYEbjd+M1VXGu8oDe8OGgnMM5qy0GrHnAw==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>,
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Siddharth Vadapalli <s-vadapalli@ti.com>, Andrew Davis <afd@ti.com>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Swapnil Jakhade <sjakhade@cadence.com>, Milind Parab <mparab@cadence.com>,
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: thomas.petazzoni@bootlin.com, Abhash Kumar Jha <a-kumar2@ti.com>,
 Thomas Richard <thomas.richard@bootlin.com>,
 Gregory CLEMENT <gregory.clement@bootlin.com>,
 =?UTF-8?B?VGjDqW8=?= Lebrun <theo.lebrun@bootlin.com>,
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org
Subject:
 Re: [PATCH v3 12/21] phy: cadence-torrent: store clock and reset handles only
 on success
Date: Thu, 10 Dec 2026 17:52:07 +0100
Message-ID: <mHH3d8w6RLqjinVSps0NNg@bootlin.com>
In-Reply-To: <a8949d00f80fbd3ecce46d83f8b4542b6b497bb6.camel@pengutronix.de>
References:
 <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <_ao7WgY_SiibppvX0AKGQg@bootlin.com>
 <a8949d00f80fbd3ecce46d83f8b4542b6b497bb6.camel@pengutronix.de>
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
X-Last-TLS-Session-Version: TLSv1.3

On Thursday, December 10, 2026 at 5:39=E2=80=AFPM, Philipp Zabel wrote:
> On Do, 2026-12-10 at 16:33 +0100, Benjamin Robin wrote:
> > On Thursday, December 10, 2026 at 4:20=E2=80=AFPM, Philipp Zabel wrote:
> > > On Do, 2026-12-10 at 15:57 +0100, Benjamin Robin wrote:
> > > > Retrieve clock and reset handles into local variables in tp_of_get_=
clk()
> > > > and tp_of_get_reset(), and store them in tp_data only after a succe=
ssful
> > > > lookup. A failed lookup then leaves the corresponding zero-initiali=
zed
> > > > field NULL instead of storing an error pointer, simplifying subsequ=
ent
> > > > error handling.
> > > >=20
> > > > No functional change intended.
> > > >=20
> > > > Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
> > > > ---
> > > >  drivers/phy/cadence/phy-cadence-torrent.c | 42 +++++++++++++++++--=
=2D-----------
> > > >  1 file changed, 23 insertions(+), 19 deletions(-)
> > > >=20
> > > > diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/ph=
y/cadence/phy-cadence-torrent.c
> > > > index 05ebed86c5db..62fc47e15de7 100644
> > > > --- a/drivers/phy/cadence/phy-cadence-torrent.c
> > > > +++ b/drivers/phy/cadence/phy-cadence-torrent.c
> > > > @@ -2422,38 +2422,42 @@ static int tp_clk_register(struct tp_data *=
tp_data)
> > > >  static int tp_of_get_reset(struct tp_data *tp_data)
> > > >  {
> > > >  	struct device *dev =3D tp_data->dev;
> > > > +	struct reset_control *rst;
> > > > =20
> > > > -	tp_data->phy_rst =3D devm_reset_control_get_exclusive_by_index(de=
v, 0);
> > > > -	if (IS_ERR(tp_data->phy_rst)) {
> > > > -		dev_err(dev, "%s: failed to get reset\n",
> > > > -			dev->of_node->full_name);
> > > > -		return PTR_ERR(tp_data->phy_rst);
> > > > +	rst =3D devm_reset_control_get_exclusive_by_index(dev, 0);
> > >=20
> > > Is there a reason this reset control is not requested by its name
> > > "torrent_reset"?
> >=20
> > Hello, yes, it is simply for compatibility reasons. In most device
> > trees, the reset has no name since it is the only reset. Only the device
> > trees with "torrent_reset" and "torrent_apb" resets have names specifie=
d.
>=20
> Makes sense, thanks. Could you replace this with:
>=20
> 	rst =3D devm_reset_control_get_exclusive(dev, NULL);
>=20
> ? It maps to the same call:
>=20
> 	__devm_reset_control_get(dev, NULL, 0, RESET_CONTROL_EXCLUSIVE);
>=20
> I'd like to remove the _by_index() API once all users are moved away
> from it.

Yes, no problem, already done in my working tree.

=2D-=20
Benjamin Robin, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com



