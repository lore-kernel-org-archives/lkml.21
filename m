Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059838;
	b=w9xc05zX4My8vhMj2FpirxDcLFDsqHqTYaiEQoWQ5J4r+/P4lenYKTXFjNqSFb98I85A
	 AlpPLo6/2VPNVHlohNA5hFHHrvo0Fjeonk3EmnVuIb2vbni3T+X+PzxZVFL/2QolOAg+I
	 R+ZhRwwQW6ESTRCVyajNQRpGx8ddjtuOXa31mLMGEk7/GkIaPHfKpEiA8VmwNsIxG2uvm
	 zzVkBv5vmyQYmAzOrcc8aIpW/IHLxwukJy/CnTn7D9awpUcZGAae5JTYNethXmPeDB8l4
	 WFoma993a8JmcgJ9Taf9SdK81HBiN20HDz0y8Zms95OBc+J2GSDY4j10Sj0KTjf6uZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059838;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=yzFyPbxJ6UmOmHLw86Jj80qi2959/J7Vx1FNdTJBURg=;
	b=AMncUXc6l6KuiY/RveY06pUcC7pncxyN9n+dYJImxcpebMUiP0djFqJlJtruyZWkbHkq
	 XgjA/cNv9xFg8w/u5v1c6pmLSin60XywKQXCgx0hMv222fgWTrFxOYVM/iTWuWCE6I8xe
	 n+g8Rx4/kanw/bnBtJLPxESmBEQ8emGmwsrDjzFuPuBVZU+9gDpUFvKRxmNbDoxcWPFUr
	 4/y9cpDQ7E0GIyiePT66tH46H/Hozlaw5Pnq0kNw8V62FBVoUFqpskprH2/9Hyy6Y/YhL
	 7eLg+yivvvgZ1DGV5znT7nKuWIJP2EZFWNVINX16mXERuAZUww0qfPIy8bkFmBmv5fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1DaKhth4;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12A99606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:30:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12A99606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1DaKhth4
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 111B5C2AC6A;
	Mon, 30 Nov 2026 17:30:44 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D1B236007C;
	Mon, 30 Nov 2026 17:30:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 877E811EA01E3;
	Mon, 30 Nov 2026 18:30:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796059828; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=yzFyPbxJ6UmOmHLw86Jj80qi2959/J7Vx1FNdTJBURg=;
	b=1DaKhth4Qa6jqIuwU5NjN7IBcNHPKDEQhPvgbikfEvwGPf6yxMTl74WFOc7Mh6okDGgo2W
	gsbZzTbxp0/tkIHfRJhHYqUmdn7a35/kY804tdswAA4Oi/mjw3RiCW9NlCC6tMPIQOIrgE
	H6HRw97Fs5J9ZRPf031AxBzFryV8uEyFz+TOk74r01uoqCiRXaSm1KVEjglzemroDCuGiV
	0xWNardDy7baY6qzZ2iKdqAzXcxK4F6YJ83R6em3zQN0G1J7Sl1tuGn+9Pkwnt98DUdP1q
	LrXLInWZQxILKQI1lmAVUDOdk4p6l7dfyF29ddDx6lxt8F2VokV/onHd1ShXnA==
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
Subject: Re: [PATCH v5 1/2] drm/komeda: Use the bridge connector
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Luo Liu <Luo.Liu@cixtech.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Liviu Dudau <liviu.dudau@arm.com>, Russell King <linux@armlinux.org.uk>, 
 dri-devel@lists.freedesktop.org, Ayan Halder <Ayan.Halder@arm.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Kory Maincent <kory.maincent@bootlin.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, linux-kernel@vger.kernel.org, 
 cix-kernel-upstream@cixtech.com, Wuyi.Shen@cixtech.com
In-Reply-To: <20261130115213.843515-2-Luo.Liu@cixtech.com>
References: <20261130115213.843515-1-Luo.Liu@cixtech.com>
 <20261130115213.843515-2-Luo.Liu@cixtech.com>
Date: Mon, 30 Nov 2026 18:30:14 +0100
Message-Id: <179605981489.15431.7423904477627385419.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

Hello Luo,

> Bridges following the new DRM bridge model no longer create a connector
> themselves: the display driver has to attach them with
> DRM_BRIDGE_ATTACH_NO_CONNECTOR and create one connector for the whole
> chain with drm_bridge_connector_init().
>
> Convert komeda to that model, so it keeps working with bridges that
> have moved to the new one. The bridges komeda binds to in mainline
> support connector-less attach, so boards using them are unaffected.

You say all those bridges support connector-less attach. But I only found
one such bridge bound in mainline dts files, that's the tda998x, and v4
patch 4 (which you are correctly sending separately now) is "tda998x: fix
DRM_BRIDGE_ATTACH_NO_CONNECTOR support". So does this patch depend on the
tda998x fix patch?

> Select DRM_BRIDGE_CONNECTOR for drm_bridge_connector_init() and
> DRM_DISPLAY_HELPER, as the bridge connector is only visible when the
> display helper is enabled.
>
> Signed-off-by: Luo Liu <Luo.Liu@cixtech.com>

...

> --- a/drivers/gpu/drm/arm/display/komeda/komeda_crtc.c
> +++ b/drivers/gpu/drm/arm/display/komeda/komeda_crtc.c
> @@ -15,6 +15,7 @@
>  #include <drm/drm_print.h>
>  #include <drm/drm_vblank.h>
>  #include <drm/drm_bridge.h>
> +#include <drm/drm_bridge_connector.h>
>  #include <drm/drm_panel.h>
>
>  #include "komeda_dev.h"
> @@ -617,6 +618,7 @@ static int komeda_attach_bridge(struct device *dev,
>  				struct drm_encoder *encoder)
>  {
>  	struct drm_device *drm = encoder->dev;
> +	struct drm_connector *connector;
>  	struct drm_bridge *bridge;
>  	int err;
>
> @@ -626,12 +628,22 @@ static int komeda_attach_bridge(struct device *dev,
>  		return dev_err_probe(dev, PTR_ERR(bridge), "remote bridge not found for pipe: %s\n",
>  				     of_node_full_name(pipe->of_node));
>
> -	err = drm_bridge_attach(encoder, bridge, NULL, 0);
> -	if (err)
> +	err = drm_bridge_attach(encoder, bridge, NULL,
> +				DRM_BRIDGE_ATTACH_NO_CONNECTOR);
> +	if (err) {
>  		drm_err(drm, "bridge_attach() failed for pipe: %s\n",
>  			of_node_full_name(pipe->of_node));
> +		return err;
> +	}

Please add a patch to switch to dev_err_probe() before this one, in the
same series. As I see this function is only called by the probe function,
through a fairly long call chain.

> +       connector = drm_bridge_connector_init(drm, encoder);
> +       if (IS_ERR(connector)) {
> +               drm_err(drm, "bridge connector init failed for pipe: %s\n",
> +                       of_node_full_name(pipe->of_node));
> +               return PTR_ERR(connector);
> +       }

Here too, use dev_err_probe().

Otherwise looks good.

Luca

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

