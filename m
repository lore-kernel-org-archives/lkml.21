Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045006;
	b=fntZUi74TgMthiUjyO8Ons9EG/cSB96+5a0l10YgGrbmCMjTTGv16W0yhliR0yv+fRoU
	 jF7IzBu3oydzEcKPAByZmwa2BO5GsplplutQSkeV0VOvJDRkEyb8/hZg10mQrRxPPJAnC
	 jfefNACRjnKdDZIZKqoDZ41+sz2+kdzdFu0QOv3kEe7Qve0nS2QRqwSoXKOczm8uPulei
	 bkFrEm39hquzjVdoDsdaOIF0DlhSUPPveWD6SOUScHSvaKjtz8JZxYnYR1tKteius4mlx
	 9Gsip1HBEDRJImU2SbOVjc064ao+kNLiozM8gGAQ5nEBZFS6hSbBaA+AMz8ePnoN0kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045006;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=1VHwW3TU4YWwQvEvLLJewehsi1jpw7nXvQQlSC7HjC0=;
	b=xvP2l1I1xmxw7NbgWmSauBJly4XD+Is9ceaEPSW+io9dXyWmwlHfuON+4l/KvA1pSmRS
	 X0CTzZqN/932WNW9nWHRdirrfKaJm45VcsF8JW6xnjQ3SWvAtlAyREjelK7UFmjtxaRLr
	 jzYkAODmOBFaKBF6kBvxQiA1/TL09HM/O/TMZm01vaCjHE6foypiM17QK/o5sk/jkJh4y
	 j4DKV9oS1KUyXd5145Y7GFcxPzUxG/DCXmd6cVyNdhlamMJG/tbJcXfjoqn9agciVrRvd
	 k3b9ZSsNTIUKSDReBFDnUgqNiSNDmqumeve4fcVm3p2iCpch8x+0tDloe3DUTFKaTMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=JM1H8Sau;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C4B5B606A32A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:23:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4B5B606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=JM1H8Sau
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 39C76169C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:23:22 -0800 (PST)
Received: from [10.2.11.19] (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id CBA673F944
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:23:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796045005; bh=SeX67eTNTZBunhZ8WHDrpQLHVVJRdtC3VvwGeUtMNd8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=JM1H8Sau8sCHnrUoZ7HMkE4ZbBMESsPfpa5pj5+SeNBimA+r4iI7dtZEiUPL+axW5
	 IY7J6WMGF06bTO4RTMV7wtykmQYAWmcXN47bc9B1RqkJq4AwU4PH9B0h5c6gAbiY1D
	 2RcLdYmY+KgKsFPPhuErWt8is4TvZg4UjY7SL8as=
Date: Mon, 30 Nov 2026 13:23:04 +0000
From: Liviu Dudau <liviu.dudau@arm.com>
To: Luo Liu <Luo.Liu@cixtech.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Russell King <linux@armlinux.org.uk>,
	dri-devel@lists.freedesktop.org, Ayan Halder <Ayan.Halder@arm.com>,
	Andrzej Hajda <andrzej.hajda@intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Kory Maincent <kory.maincent@bootlin.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	linux-kernel@vger.kernel.org, cix-kernel-upstream@cixtech.com,
	Wuyi.Shen@cixtech.com
Subject: Re: [PATCH v4 1/4] drm/komeda: Use the bridge connector
Message-ID: <aw14uGb2u1oPJKTQ@e142607>
References: <20261130025520.766762-1-Luo.Liu@cixtech.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261130025520.766762-1-Luo.Liu@cixtech.com>

On Mon, Nov 30, 2026 at 10:55:17AM +0800, Luo Liu wrote:
> Bridges following the new DRM bridge model no longer create a connector
> themselves: the display driver has to attach them with
> DRM_BRIDGE_ATTACH_NO_CONNECTOR and create one connector for the whole
> chain with drm_bridge_connector_init().
> 
> Convert komeda to that model, so it keeps working with bridges that
> have moved to the new one. The bridges komeda binds to in mainline
> support connector-less attach, so boards using them are unaffected.
> 
> Select DRM_BRIDGE_CONNECTOR for drm_bridge_connector_init() and
> DRM_DISPLAY_HELPER, as the bridge connector is only visible when the
> display helper is enabled.
> 
> Signed-off-by: Luo Liu <Luo.Liu@cixtech.com>

Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>

Best regards,
Liviu

> ---
>  drivers/gpu/drm/arm/display/Kconfig            |  2 ++
>  .../gpu/drm/arm/display/komeda/komeda_crtc.c   | 18 +++++++++++++++---
>  2 files changed, 17 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/arm/display/Kconfig b/drivers/gpu/drm/arm/display/Kconfig
> index 415c10a6374b..d88fdd3808be 100644
> --- a/drivers/gpu/drm/arm/display/Kconfig
> +++ b/drivers/gpu/drm/arm/display/Kconfig
> @@ -6,6 +6,8 @@ config DRM_KOMEDA
>  	select DRM_CLIENT_SELECTION
>  	select DRM_KMS_HELPER
>  	select DRM_GEM_DMA_HELPER
> +	select DRM_DISPLAY_HELPER
> +	select DRM_BRIDGE_CONNECTOR
>  	select VIDEOMODE_HELPERS
>  	help
>  	  Choose this option if you want to compile the ARM Komeda display
> diff --git a/drivers/gpu/drm/arm/display/komeda/komeda_crtc.c b/drivers/gpu/drm/arm/display/komeda/komeda_crtc.c
> index 0fd069fc3386..3d5f06e085fa 100644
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
>  
> -	return err;
> +	connector = drm_bridge_connector_init(drm, encoder);
> +	if (IS_ERR(connector)) {
> +		drm_err(drm, "bridge connector init failed for pipe: %s\n",
> +			of_node_full_name(pipe->of_node));
> +		return PTR_ERR(connector);
> +	}
> +
> +	return 0;
>  }
>  
>  static const struct drm_encoder_funcs komeda_encoder_funcs = {
> -- 
> 2.25.1
> 

-- 
====================
| I would like to |
| fix the world,  |
| but they're not |
| giving me the   |
 \ source code!  /
  ---------------
    ¯\_(ツ)_/¯
