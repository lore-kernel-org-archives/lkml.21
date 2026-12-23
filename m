Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016048;
	b=x7TPsOrdAemyUOSpUCPMsnXtNAOHjVImaZDDPETgGWOMXNvxbJnf3oOJYzluhjzpw7Z9
	 XsFRgNijYvILAZHGiVqAee3G4ZycB9E0rDvuuHLli41jNLKW/IaybwjaaqcMYkVLgEWmI
	 JmTi6Fem/zJzrjwI42CrEel7M/MTOP2uIIjknCTmFGWek+p4HtLpOdzXFXg59ug5Y3qKZ
	 3NK+a0tvdjwYsYWHoLV0MCN17DgHUuh0U1OEJWSCxqJIuJL8yduGUFIqs0YmMorePgmg8
	 sxGzzDo0+Hg8IOmvo35SMOBkOP+RDDNbEOG21rYLHGaVRcnjE3jipGv3AHzqQMAzF1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016048;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=aVCDzZfdubTMrazAULn99l2QPoEGNsN+rlwQ8/4NI0o=;
	b=iYe85R8vywZZoqtwdcK1FmPoX3MxwCCYqUqInVsKO8mL+UJ8W7nyjv0ScsyHGG2QW5O1
	 96r+K8QwHQjbhhJjjP9cRLxRS8d5t9dJpEt0XXDJbzgqegbBcCPMUAg9lQATnzs3V8OA2
	 S2y4AoaF21VfEUBu+QJy+M3OepmP9rTnUxNQPtJgKOQaoeQ2yga4pmyE/bu4tGgrEPAXZ
	 8dOLMOnv5zzM7Ihex0yBNshFeAZERliJhJsjZBssmTQNIoBCc6oL9fgKKXOt7HXrS6szk
	 P///FJjMgTfnvXn/BnL2fRc5Tf4iozqjOHYfKusypJ1mwvsMgsiPfyl/MegF7fKX3TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=aa23I6+z;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C1C7606A681;
	Wed, 23 Dec 2026 08:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C1C7606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=aa23I6+z
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id C3F6D4E41A8C;
	Wed, 23 Dec 2026 08:54:06 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8F15E6088F;
	Wed, 23 Dec 2026 08:54:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id F10CE103C1306;
	Wed, 23 Dec 2026 09:53:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798016044; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=aVCDzZfdubTMrazAULn99l2QPoEGNsN+rlwQ8/4NI0o=;
	b=aa23I6+zH/+my6mGhsmtGjJ0gNeCV0ytX1xUtm+UsKbS0L7WpkwFztnTIOEF/TyEN0Q1xH
	aa24jlz4LgVXr+W/OiFuSl1ThSI775v152ogOAFkfRvVn8eqCNcxY5fIY9JKqPmZLVaQU6
	ShESU2+9Ph6trb0s08XPI/w0CPG+azpP0So0FE5KFsDhZJWe2j4r/zBMZkKmdUkzrtswIf
	Aw+OQpVG5/hlQADJ4v94BQHZ7TGJpVUrxdyqkcFEJZZ/a8jMWr3okXOMnvYiqpgReHBJhe
	Khd9e5SAUnV0owIVW3XP0GUDBk20KPVlWSRctymAsYIaqqtMALh/6h9vRpEAAg==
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
Subject: Re: [PATCH v2 4/4] ARM: dts: imx6ull-colibri-emmc: Add Toradex
 Capacitive Touch Display 10" LVDS
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Francesco Dolcini <francesco@dolcini.it>
Cc: Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Francesco Dolcini <francesco.dolcini@toradex.com>, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261005095006.20290-5-francesco@dolcini.it>
References: <20261005095006.20290-1-francesco@dolcini.it>
 <20261005095006.20290-5-francesco@dolcini.it>
Date: Wed, 23 Dec 2026 09:53:25 +0100
Message-Id: <179801600546.362218.14065403140750118829.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

On Mon, 05 Oct 2026 11:50:04 +0200, Francesco Dolcini <francesco@dolcini.it> wrote:
> Add a device tree overlay for the Toradex Capacitive Touch Display 10.1"
> LVDS connected through the DPI to LVDS transmitter on the Iris v2 carrier
> board. The panel is a LogicTechno LT170410-2WHC 10.1" WXGA IPS LCD and
> the touch input is provided by an Atmel MaxTouch capacitive touch
> controller.
> 
> The LVDS transmitter, panel, backlight and LCDIF description is shared
> with the Colibri iMX7 overlay, only the LVDS transmitter control GPIOs
> and the Atmel MaxTouch controller wiring are SoC specific.
> 
> [...]

Acked-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

