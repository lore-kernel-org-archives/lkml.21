Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537655;
	b=sR50rcdZIECMjHtOU/q9/IqeSU1pmOo1KR3FfbDNjJKzs1sC5tQhniVT0qB2bHbGZl2i
	 wKoM9N8OTCmlwx0OUBZHrv8ctijQO3FO1jLLN9DXZsY33IGhZRCWHnJQaB7ya9vgo9Pzt
	 9+jGBpoq/Z+FOR1OIcvEC79zPP+77657fnzWDV26pXbsRBakaCih1iwZ/N6b7Gq4AC/yf
	 vyzXjAdtfyiEz2tska4Uf06BtSSbDnCKU9ub8dzQXaGcZ+CIQyuFfBK/9XSnvMW/BQbSQ
	 R6FPufdsJDDlai833CzNM1iHob3r8BW/FA6ajwqWOMzHlSYMCAyjrkcAHHWtEcCBARg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537655;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=diXIxdeCDb3HU5kuzrS5y9wp8Lx5gfc74dzV9cZTJWE=;
	b=pW/VwzmV4Ts0XSa+207d84lC3yioLYvREtVRvATQLecZPQApYpAw6C8h7fjr8ViPC8Pu
	 o12OXFykJYWSzxOFDHUDHNeH6fNvihTRpo7gPvRW042DpYyArDcvA0J+uqcjFyx61BmdI
	 FQ+rjpKy9xU+4nsiCf0fRu2p9BKVY67dd7zCn3AAL1Uub/Lb6R16r4VDJUkD48GITDE3V
	 yZChkYGdUQnbwn8/P4Pa5uTl13CL8NUJIk74SKi7h7qnd0HV87DhRZ/ZD/VMg3rGEumQ4
	 fG3w2X6x1zGoDX4Ci+kXrn3x85XABkNtF2o2bm26x0H3l8kVZaCcTsIPtMnUt6OSOhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=nx1L1Dc0;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE791606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:47:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE791606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=nx1L1Dc0
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id BC6C34E41B1D;
	Tue, 29 Dec 2026 09:47:31 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 73EFE60772;
	Tue, 29 Dec 2026 09:47:31 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 31ECF11550051;
	Tue, 29 Dec 2026 10:47:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798537649; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=diXIxdeCDb3HU5kuzrS5y9wp8Lx5gfc74dzV9cZTJWE=;
	b=nx1L1Dc0ZrpEbQTS/HLySLb+3RgEh+xE46s0ioMksK8LaecXpWD4nppn0T5oc11DPvaTAo
	1ISvlfL2bMPNb5H+ZQH0oS6EyscAD3Dr8ug0j+mZXD4YgXHE8LuBh34XR0xosxd5ADgrJe
	nXrBjibXSKn6+F+6G5n8Jb4nAg+/GvPwRl1+IIB9KTwRWjCB5qooDbsfuQOnMt32bsUOKz
	/i91gGovv8+d6G+2bMInokmloPvIVPHBBgAayk0T86dHttna53b9c0kQqG0zJSRIkSrJAH
	cxm1HtKmmNjo7b5y+VB0P0dxe7JCuFIRE5/NV5Dvb+nZC4Ow9p4Fb8baEscJAQ==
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
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH] drm/bridge: dw-mipi-dsi: fix cmd mode transition when
 disabling
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Icenowy Zheng <zhengxingda@iscas.ac.cn>
Cc: Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Ondrej Jirman <megi@xff.cz>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <74dd76a7dd4fb3e627b22833b19fad70e52bf3e1.camel@iscas.ac.cn>
References: <20261030055806.4102994-1-zhengxingda@iscas.ac.cn>
 <74dd76a7dd4fb3e627b22833b19fad70e52bf3e1.camel@iscas.ac.cn>
Date: Tue, 29 Dec 2026 10:47:19 +0100
Message-Id: <179853763997.14885.7674216375363950372.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

Hello,

On 2026-11-19 22:37:27+08:00, Icenowy Zheng wrote:
> 在 2026-10-30五的 13:58 +0800，Icenowy Zheng写道：
>
> > With pre_enable_prev_first flag set, the atomic_post_disable hook of the
> > next bridge (which should be the DSI panel bridge and calls panel
> > unprepare hook) is called before the hook of the DSI controller bridge,
> > which leads to the switch to command mode happening after the panel
> > unprepare. In this case some panels' unprepare hooks sliently fails
> > because they expect the DSI controller to be in command mode.
> >
> > As the DSI controller atomic_disable hook happens after panel bridge
> > atomic_disable but before panel bridge atomic_post_disable, it seems to
> > be a good position for the transition to the command mode.
> >
> > Move the mode transition from the atomic_post_disable hook to a newly
> > created atomic_disable hook.
> >
> > Fixes: 05aa61334592 ("drm: bridge: dw-mipi-dsi: Fix enable/disable of DSI controller")
> > Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
>
> Ping, would anyone take a look at this patch?
>
> > ---
> > Tested on Lichee Console 4A with a pending glue driver for T-Head TH1520
> > DW MIPI DSI. This device has a always-powered panel (no switchable
> > supply and no reset pin), so correct execution of unprepare commands is
> > critical.
> >
> >  drivers/gpu/drm/bridge/synopsys/dw-mipi-dsi.c | 23 ++++++++++++-------
> >  1 file changed, 15 insertions(+), 8 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/bridge/synopsys/dw-mipi-dsi.c b/drivers/gpu/drm/bridge/synopsys/dw-mipi-dsi.c
> > index 5dd475fcaacf8..49b6228ca69e5 100644
> > --- a/drivers/gpu/drm/bridge/synopsys/dw-mipi-dsi.c
> > +++ b/drivers/gpu/drm/bridge/synopsys/dw-mipi-dsi.c
> > @@ -944,14 +944,6 @@ static void dw_mipi_dsi_bridge_post_atomic_disable(struct drm_bridge *bridge,
> >  	struct dw_mipi_dsi *dsi = bridge_to_dsi(bridge);
> >  	const struct dw_mipi_dsi_phy_ops *phy_ops = dsi->plat_data->phy_ops;
> >
> > -	/*
> > -	 * Switch to command mode before panel-bridge post_disable &
> > -	 * panel unprepare.
> > -	 * Note: panel-bridge disable & panel disable has been called
> > -	 * before by the drm framework.
> > -	 */
> > -	dw_mipi_dsi_set_mode(dsi, 0);
> > -
> >  	if (phy_ops->power_off)
> >  		phy_ops->power_off(dsi->plat_data->priv_data);
> >
> > @@ -1058,6 +1050,20 @@ static void dw_mipi_dsi_bridge_atomic_enable(struct drm_bridge *bridge,
> >  		dw_mipi_dsi_set_mode(dsi->slave, MIPI_DSI_MODE_VIDEO);
> >  }
> >
> > +static void dw_mipi_dsi_bridge_atomic_disable(struct drm_bridge *bridge,
> > +					      struct drm_atomic_commit *state)
> > +{
> > +	struct dw_mipi_dsi *dsi = bridge_to_dsi(bridge);
> > +
> > +	/*
> > +	 * Switch to command mode before panel-bridge post_disable &
> > +	 * panel unprepare.
> > +	 * Note: panel-bridge disable & panel disable has been called
> > +	 * before by the drm framework.
> > +	 */
> > +	dw_mipi_dsi_set_mode(dsi, 0);
>
> Sashiko says that the secondary controller needs to be put into command
> mode too, is it the case?

I don't know. But you are just moving one action to an earlier moment, so I
think the remark by sashiko, if applicable, should is an unrelated issue
and does not need to be changed by this patch.

Acked-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

Luca

