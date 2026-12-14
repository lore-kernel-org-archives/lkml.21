Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270752;
	b=5tFhwNepiZ9JCb0BXi0wlVHR5qmqOqnDp4QBH3MCd8LgLIDo7ZsP2ODbGw4wkJNls+QJ
	 JkKHb4kv043wM9WRSB199hlsl1v1SBPHt4zqiCk2fbIK7YsEK61MsOFwb08gMiR01sePa
	 ipMV9kaBEyKAN+928J0ThNkJsdoMh8NEN/Os1qZ3OHF0BUWhjcsKrtVoeFtrMtxlB8ee8
	 Rqsa3JKL41jm5pkElBa/J8I3jQf4vJ8asqOGXtVC1bzDdoiywEPrbnDIe/dC0viFkX2sw
	 ZzkrEzy0AOtA+FGSmtNcRjHNXzah3VMykosEPlWc77L9QqlUrpJOXxoKtNmkdCWH4ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270752;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=I1HfUAK7SfpZ3HNFJm5a/3Prr59AiKjOUapO4xox6QM=;
	b=T0bWh0JpeXCE75d+HxFhVWU85aJk5bK6wlD5sobJqyR0aqg7tqjvDuz0SU/HndD1lmU2
	 JNtfJr2tY2vNwrVk1H37c6007QJ2LGatGXhtY7nB+GjZbCxsyixUygkL0IbkAaCwlhoE/
	 otlpXXkOCc0R5IA/WCOUMpH31oB03lP9o5vJB3TLfZ3T83jN0DEBUvukiuG/mwlMnM/5j
	 Ex4FxztnzKPEWouSlwzTYuw1IYtbAl61PX3yoP4O50uecHPB3lJn3kWs+8N7FQB8C+UpZ
	 gwLUcZ0p1HyVEkuzEuEEohls56ZG6r/bi92LyqFinOfyEfhepxVsJ4kVQLdDt0LDVeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=gw+TLmMm;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8392C606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8392C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=gw+TLmMm
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 80B154E419B3;
	Mon, 14 Dec 2026 17:52:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3855460223;
	Mon, 14 Dec 2026 17:52:29 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3FCCA103C1ACA;
	Mon, 14 Dec 2026 18:52:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797270743; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=I1HfUAK7SfpZ3HNFJm5a/3Prr59AiKjOUapO4xox6QM=;
	b=gw+TLmMm9A6+CIl7tsZSBCOml2r7/L6U3PVQDQTnQLfF7O3h5yWYxbmX45kjFeI/lQ1+UC
	AhmYa0MBcOQJVEQbIiblT81cFFVgM95ETJWrcMX5a9ayMRUdwyhVW8qHsfpEfvDin2BO97
	xmsBGNJFCN2M6HS+1pCGFRHsg7IODPGjrQGxZ4EDMAMAfGQ5dM1UThHAlYh6F2ZL0cKF/e
	7RwhW59EjwPkoP/K2boJjlw7hS5BIwACiBcpleo7ECgLygHiC3ZH58k4zFaXOBPqREFnGt
	iTumiFVtSd0X2mSqYZ0Px/VmWWrvQQ6EwAkeXiVpi3U1svLLkU6XZLC5knLiJA==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v18 2/2] drm/bridge: Add Lontium LT9611C(EX/UXD) MIPI
 DSI to HDMI driver
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Mohit Dsor <mohit.dsor@oss.qualcomm.com>
Cc: Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, venkata.valluru@oss.qualcomm.com, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sunyun Yang <syyang@lontium.com>
In-Reply-To: <awNGzbNgIvPVe99r@hu-mdsor-hyd.qualcomm.com>
References: <20261021-lt9611c-v7-v18-0-4978b94896f1@oss.qualcomm.com>
 <20261021-lt9611c-v7-v18-2-4978b94896f1@oss.qualcomm.com>
 <179312387051.631593.2688359681409940856.b4-review@b4>
 <awNGzbNgIvPVe99r@hu-mdsor-hyd.qualcomm.com>
Date: Mon, 14 Dec 2026 18:52:12 +0100
Message-Id: <179727073298.265576.18304638759878635869.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

On 2026-11-23 01:17 +0530, Mohit Dsor wrote:
> On Tue, Oct 27, 2026 at 06:57:50PM +0100, Luca Ceresoli wrote:
> > Hello,
> >
> > > LT9611C(EX/UXD) is an I2C-controlled chip that receives single or dual
> > > port MIPI DSI and outputs HDMI. Differences in hardware features:
> > > - LT9611C:   supports 1-port MIPI DSI to HDMI 1.4
> > > - LT9611EX:  supports 2-port MIPI DSI to HDMI 1.4
> > > - LT9611UXD: supports 2-port MIPI DSI to HDMI 1.4/2.0
> > >
> > > The driver supports:
> > > - EDID read and mode filtering via custom MCU command protocol
> > > - HPD detection and interrupt handling
> > > - HDMI audio output via I2S
> > > - Firmware upgrade via sysfs
> > > - Dual DSI bonded mode for LT9611EX and LT9611UXD variants
> > >
> > > Signed-off-by: Sunyun Yang <syyang@lontium.com>
> > > Co-developed-by: Mohit Dsor <mohit.dsor@oss.qualcomm.com>
> > > Signed-off-by: Mohit Dsor <mohit.dsor@oss.qualcomm.com>
> > >
> > > diff --git a/Documentation/ABI/testing/sysfs-lontium-firmware b/Documentation/ABI/testing/sysfs-lontium-firmware
> > > new file mode 100644
> > > index 000000000000..8700933ba0f0
> > > --- /dev/null
> > > +++ b/Documentation/ABI/testing/sysfs-lontium-firmware
> > > @@ -0,0 +1,10 @@
> > > +What:		/sys/bus/i2c/drivers/<driver>/.../firmware
> > > +Date:		July 2026
> > > +KernelVersion:	7.3
> >
> > This should be 7.5 now.
> Will be fixed in v19
> >
> > > +Contact:	Mohit Dsor <mohit.dsor@oss.qualcomm.com>
> > > +Description:
> > > +		Read: Returns the current firmware version loaded on the
> > > +		Lontium bridge chip in hex format (e.g. "0x0105").
> > > +
> > > +		Write: Triggers a firmware upgrade of the chip using the
> > > +		firmware file loaded via the firmware loader.
> >
> > Other then debugging, what is the use case for triggering a firmware
> > upgrade? It seems to creates lots of complications in the code and exposes
> > and race conditions (see sashiko-reported issues). Maybe starting with a
> > simpler driver which loads only at probe time would help reviewing.
> >
> > In case that was discussed previously: sorry, I didn't find the discussion
> > after a quick look at the (many!) previous iterations, can you point me to
> > the exact thread?
> The LT9611UXD ships with factory-flashed firmware that may contain bugs fixed in later Lontium releases. The sysfs trigger allows platform integrators to upgrade
> firmware post-deployment (e.g. via a distro package shipping a new .bin file).

Sorry about the delay, but I'm still not sure about the use case.

Can't the probe function just get the firmware from /lib/firmware as usual
and send it to the device, at probe time, before the device starts being
used?

The distros do take care of upgrading the linux-firmware packages.

What am I missing here?

Luca

