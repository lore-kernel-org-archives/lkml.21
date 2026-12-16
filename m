Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440499;
	b=LH/1OtVy0QTA+qnrwGW0isKGT1pLd5g5BL/PLVX2uZ9BOsEQ+yy+A2VPkZNg8wKkF/z2
	 fSbpWYZ9AHTT02x77RGVezE3lDkj9dXQ0tt55xolqJtrTYpQUA6ujE6fyPtpi4zu6/5VT
	 4fD2irkTdbInqlPjnUGMty7BMMqTpCDXzWLmJr6hzB4Qg6YsX2yLyfTVtlDEq0dOYF2Yv
	 0/9DITV7SuPs9YFmsetzLW4pBmiGDlWRQXL6DjzGgyf3bIHPbCjQAsxJx/RzWaq6iHMPo
	 ARTkBBoypz22wcEumld3K9CHVOujvKZ6CR0raD++1SY2Uz1VAocN0HI1ENMkj4kVW+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440499;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Last-TLS-Session-Version;
	bh=Qy/pGK8CIk/A7d2YtnRr+44U/3KBmtOgtKtYOp+MMcY=;
	b=uR7tVfgY+t8+v8hqcR5wNkYroRJ+xkBYL52QVasYr2rUob9kUWXfpZePJ6wlOZo3qOLm
	 j1eYpt9bJHGPi16+Q7sYdZVLthaJQThs9BSfmDQmHJdSeLuLN99OEH8QeayHFB5OtS35O
	 XXoGe35kg5jTnLr1v7uB/FbJUz6Iotq6IQbYA9Kvdr6+RNiqPBFC4KsPTmWEJ6v8Ki9aT
	 PQcltqfMQ32sSbJWOn74oIxH2waIQ6xt9MXofrwcnXdn1ua/op0JbbJGFv2xQVcf1+94i
	 5pGoTEMHsnpj//UdbpHHbbKUxSWvQKV+qk0E9x2VHPbtSsgdKdY+PZGn7JGaX7BmwXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CF0tiGZw;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FD3E606A31D;
	Wed, 16 Dec 2026 17:01:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FD3E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CF0tiGZw
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 5AF724E419EC;
	Wed, 16 Dec 2026 17:01:36 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 21C0E60887;
	Wed, 16 Dec 2026 17:01:36 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CA925103C1F9F;
	Wed, 16 Dec 2026 18:01:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797440493; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Qy/pGK8CIk/A7d2YtnRr+44U/3KBmtOgtKtYOp+MMcY=;
	b=CF0tiGZwHWkUI9imjcoTJThMw/U1Asl6G/VEKLPB2s/bTIx5407HgD9oxM2P1UbWVUT/P8
	LJekl/56u8CgKhAEtkTaSeshLXFjtBGe2I8LUTQf8K4+TrThVKNPDXS6X+Yx33W3xA6GZZ
	oirsPkj+KZYkq9OyN+BDv1pk+d3bpMVvF/2gAzGCOmSryzAdQePtSoHVybQ2wFDrg6yOci
	kV2OgvtNAGm3ouJrHWuOS+eZkwgS29WA7wGp/2aPbDEqMcx7s9MwcwbMXO1tS9JPsKO63F
	agsi0LU1EcgaULHDWD3Li7V3n4OASrHMJXM1CBVF7UcCSAQe3X0a+Em9H1eJUQ==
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
Date: Wed, 16 Dec 2026 18:01:19 +0100
Message-ID: <q4AqVlWFShyPT7omRhD7xg@bootlin.com>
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

I may have spoken too soon: I was convinced that `reset-names` was
optional in the past.

In v5.10, commit 4feac940ec14 ("dt-bindings: phy: cdns,torrent-phy: add
reset-names") made reset-names a required property, and every Torrent PHY
node in the upstream device trees, all added after this commit, declares
the "torrent_reset" reset.

So I will get the reset by name in v4 since it is cleaner and it is not
going to break any user.

=2D-=20
Benjamin Robin, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com



