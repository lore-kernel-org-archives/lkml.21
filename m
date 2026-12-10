Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916815;
	b=s+bi8c2zR/hTmuh1dJGc+olllXiG95czKAv0UCmNhxq0rQKcpSanfzkqMSYedE7NYG+V
	 bP783opoEWihHRysBohyl1SvRReq/uW18qdIXXBPUd6bTf1I9U+cI5Bz9GooEZeW9kzKs
	 hAvVWRsNu0D2w864ltq7bib/gkbuR+UEz7O39xSSayhn7aAp+9Za2hGY8IY0o3IhsZ5ik
	 InRN8sQoiag9ya8qxVys2T0wBkKTDQikEpiew/qDreSlEvQS4ddAVkZEh6Mw4eX0//lmd
	 cLCfNQ/vDpANth2/R8ya4gNpMTVpkZvL9bdfyxb0A0zzu4sOhH0F6jiwEPmRJHM2MyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916815;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Last-TLS-Session-Version;
	bh=nAVWujrxvg/0yceAz2/p9Cqvu4g5HWTz6qgaK/PJdNM=;
	b=giGMDPYZ4jCRREmVL1rA13nmz2Peby2T8p90EiyOfmJUxdtrPNocQDGG62TPocydhwX8
	 1h1nxrERJ4Er8CqUvNp5wyQ0thDMEjRkfyKUPuV/gkZa7q7nWGIwb0oh+Uw6KaALzzR0o
	 93CYoQfJgf25el0WmaQ5XWFL/oLXTQVZt80njpZWvhNgApI00b6N9KcCt4GaP03qpF65g
	 K+/MCzDc9Mlu44ONcsTgjBcRseCZERFyLFYu14NlLPsIgSsp4KkuYccEOtb588HVqdahw
	 BBUGAnOJlcFXgdn2c3MNv916PAe0JKzF19hbGOlUjx3ESAFSewMPSEEVIigijVTnD2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Qz0G+nsF;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44FA6606A31A;
	Thu, 10 Dec 2026 15:33:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44FA6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Qz0G+nsF
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 430804E4194C;
	Thu, 10 Dec 2026 15:33:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 11349604ED;
	Thu, 10 Dec 2026 15:33:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 21D4911ED1302;
	Thu, 10 Dec 2026 16:33:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796916806; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=nAVWujrxvg/0yceAz2/p9Cqvu4g5HWTz6qgaK/PJdNM=;
	b=Qz0G+nsF+1W7KccV3/WPJ3C3Do3NrrgO0m6iM3duxgHGmwOnvdT2Pi9LgVr7a63IeirxE5
	yH5IQwSYy1FfKEb2Ba8Cg4HfP9LKrU2I2J+Dva8QCau2Rix7mTwvHiXPsjXE0z5xmh7bmr
	J+UiDRbmkFmWq/KWlDS2RcYBhVhfXltzWE4Z4SUZdG6uPbCclQLec+Au5rLwzZ/WqmEGjJ
	yjN72HGo7/x+FZqhGnqK2SVRbYygfZxWCT1I9iK8hiieC2yHZ4k6szaIMu541OP4mqNyvZ
	m8mW84TTC+7bBcBKOONkkU5vsq1425HmnZE5eBkyeYwbCx8TSTwxC/42gmLELg==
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
Date: Thu, 10 Dec 2026 16:33:15 +0100
Message-ID: <_ao7WgY_SiibppvX0AKGQg@bootlin.com>
In-Reply-To: <0174bdcc48395c8365acaebda66e65ce240dcb8f.camel@pengutronix.de>
References:
 <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-12-2ccdd4be45dd@bootlin.com>
 <0174bdcc48395c8365acaebda66e65ce240dcb8f.camel@pengutronix.de>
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

On Thursday, December 10, 2026 at 4:20=E2=80=AFPM, Philipp Zabel wrote:
> On Do, 2026-12-10 at 15:57 +0100, Benjamin Robin wrote:
> > Retrieve clock and reset handles into local variables in tp_of_get_clk()
> > and tp_of_get_reset(), and store them in tp_data only after a successful
> > lookup. A failed lookup then leaves the corresponding zero-initialized
> > field NULL instead of storing an error pointer, simplifying subsequent
> > error handling.
> >=20
> > No functional change intended.
> >=20
> > Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
> > ---
> >  drivers/phy/cadence/phy-cadence-torrent.c | 42 +++++++++++++++++------=
=2D-------
> >  1 file changed, 23 insertions(+), 19 deletions(-)
> >=20
> > diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/ca=
dence/phy-cadence-torrent.c
> > index 05ebed86c5db..62fc47e15de7 100644
> > --- a/drivers/phy/cadence/phy-cadence-torrent.c
> > +++ b/drivers/phy/cadence/phy-cadence-torrent.c
> > @@ -2422,38 +2422,42 @@ static int tp_clk_register(struct tp_data *tp_d=
ata)
> >  static int tp_of_get_reset(struct tp_data *tp_data)
> >  {
> >  	struct device *dev =3D tp_data->dev;
> > +	struct reset_control *rst;
> > =20
> > -	tp_data->phy_rst =3D devm_reset_control_get_exclusive_by_index(dev, 0=
);
> > -	if (IS_ERR(tp_data->phy_rst)) {
> > -		dev_err(dev, "%s: failed to get reset\n",
> > -			dev->of_node->full_name);
> > -		return PTR_ERR(tp_data->phy_rst);
> > +	rst =3D devm_reset_control_get_exclusive_by_index(dev, 0);
>=20
> Is there a reason this reset control is not requested by its name
> "torrent_reset"?

Hello, yes, it is simply for compatibility reasons. In most device
trees, the reset has no name since it is the only reset. Only the device
trees with "torrent_reset" and "torrent_apb" resets have names specified.

=2D-=20
Benjamin Robin, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com



