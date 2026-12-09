Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805496;
	b=MFfZ5GZVsAKpy2wks0bqt+W3heY2QSUg+L41Dh7nb1ycJQ+rzqR2dk8DiqvTWF2rb/Y3
	 u3LAEhyrlG7FicDV8bdgsBjjBWzLoPYfVsL7fuZb4bY/prQEih3BF4rJMnARNR/9x8SFS
	 rrt/XNBLhVhCW30XuvYgTR3UgBj3UHw7Lhl33lI3jUd1/4oi7T/NLIgO6RxlR3cw6hkWo
	 BUxrR58bHJT6OX+ixCJ2zZkKps0N2wDoHxjkVmIzl88Hj+aajCufRg2Ajo8YZdnkqe9yh
	 H0oKSqwblR8tK4l1ltnVX5t5V/qR9L3QSgpjusIoo9RXK5jD1U1TKuwqqH1Ubkb6qeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805496;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Last-TLS-Session-Version;
	bh=fmZnETiT83F3SLxybP33JVY+t4St0MdXDGlDVPLWKhQ=;
	b=AoqizvZac1THkAlN0UaiG+TyjKpZlbZ/YN9Y15qaZIoAbiCcaezDwvLgIvrOMiEXs2ZF
	 vTn9MHZlgX+UARll5VuyA6OCbYjiZ6+5J7CIhUiovNGXoraa9ippArSdjY16uxm1GVxKM
	 y09X9LnGBZkfy1qOOAfxAbkIPkeidvIfaBxtHawCV1G2G5ZfjCK/i8oG365WB9m8aWmD7
	 /DQPTcXEDsgRuRARZNiXp/r1embhy10TOhz1BDDS7r2IY3xdVyJI/4Zak8p8SXq2BRS1s
	 91RuUYI2774Go++g+z8Hii78BpOFxFTAEi3qV/e/M4uAHWokk9rIQHA/0SYGrk/Es4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OgCm5THG;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 699FE606A32D;
	Wed,  9 Dec 2026 08:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 699FE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OgCm5THG
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id EFBFD4E4184E;
	Wed,  9 Dec 2026 08:38:08 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B5892601DE;
	Wed,  9 Dec 2026 08:38:08 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B2DB911ED065C;
	Wed, 09 Dec 2026 09:37:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796805486; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=fmZnETiT83F3SLxybP33JVY+t4St0MdXDGlDVPLWKhQ=;
	b=OgCm5THGQiwMFALrHn6fsV1Uz+z+2Qh7iQ+flTR9+l65b9Ej/cRWblxOFOalFBjNHy5Alv
	iysC57HIZFq0vr1S230jMv9MQ7adULmy/HQdSnW9aZldPk3xoFM2qxT0IAZvui1au1m+Gq
	nDINftGCXzTb7hHpIUhxz+eIF6R6Di0OP5Jhb6xRY2NTVyoj9g6ors2XaaAkN1s5CKuApT
	fiE4EG00hXtzsTwmKqdiM6Ja0XO5LYtm+YE92vSwA27XspA2N5eVHLQbr4oa/n33uzSPN6
	AwBWYzFlFkU5OkiyNGLKZkP+rD4GxTMAj5rjaQ+vtogn+8hkOWy+bgK3XU/jSQ==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: Rob Herring <robh@kernel.org>
Cc: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>,
 Tero Kristo <kristo@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Siddharth Vadapalli <s-vadapalli@ti.com>,
 Andrew Davis <afd@ti.com>, Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Swapnil Jakhade <sjakhade@cadence.com>, Yuti Amonkar <yamonkar@cadence.com>,
 Philipp Zabel <p.zabel@pengutronix.de>, thomas.petazzoni@bootlin.com,
 Chintan Vankar <c-vankar@ti.com>, Abhash Kumar Jha <a-kumar2@ti.com>,
 Thomas Richard <thomas.richard@bootlin.com>,
 Gregory CLEMENT <gregory.clement@bootlin.com>,
 =?UTF-8?B?VGjDqW8=?= Lebrun <theo.lebrun@bootlin.com>,
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, stable@vger.kernel.org
Subject:
 Re: [PATCH v2 03/22] dt-bindings: phy: cadence-torrent: make cdns,num-lanes
 optional again
Date: Wed, 09 Dec 2026 09:37:55 +0100
Message-ID: <vu8NViMlRySeCKjr0_25CQ@bootlin.com>
In-Reply-To: <20261208171801.GA972052-robh@kernel.org>
References:
 <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
 <20261202-phy-cadence-torrent-ng-v2-3-0b493387347b@bootlin.com>
 <20261208171801.GA972052-robh@kernel.org>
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

On Tuesday, December 8, 2026 at 6:18=E2=80=AFPM, Rob Herring wrote:
> On Wed, Dec 02, 2026 at 04:08:48PM +0100, Benjamin Robin wrote:
> > Make the cdns,num-lanes property optional again by defaulting to 4 lanes
> > when it is absent from the PHY node, restoring the behavior before it
> > was made mandatory in a previous commit.
>=20
> Why?

I am confused. Because you clearly confirmed to go that way:
https://lore.kernel.org/all/20261201205904.GA3870511-robh@kernel.org/

Or do you mean that the commit message should be improved?
=20
> > Fixes: 074e99153594 ("dt-bindings: phy: cadence-torrent: Update Torrent=
 PHY bindings for generic use")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
> > ---
> >  Documentation/devicetree/bindings/phy/phy-cadence-torrent.yaml | 1 -
> >  1 file changed, 1 deletion(-)
> >=20
> > diff --git a/Documentation/devicetree/bindings/phy/phy-cadence-torrent.=
yaml b/Documentation/devicetree/bindings/phy/phy-cadence-torrent.yaml
> > index 9af39b33646a..827f76e5edba 100644
> > --- a/Documentation/devicetree/bindings/phy/phy-cadence-torrent.yaml
> > +++ b/Documentation/devicetree/bindings/phy/phy-cadence-torrent.yaml
> > @@ -129,7 +129,6 @@ patternProperties:
> >        - resets
> >        - "#phy-cells"
> >        - cdns,phy-type
> > -      - cdns,num-lanes
> > =20
> >      additionalProperties: false
> > =20
> >=20
>=20


=2D-=20
Benjamin Robin, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com



