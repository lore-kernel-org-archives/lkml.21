Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310587;
	b=SX9RVU/a3S7g+4vEQK/8bLMTBdAeaFi+QPtcVEOKfT3AThS1s0Ro0Ajio25p/+Rv5MK/
	 DgrtbHvt6hx+LBKowZbMr1Z9X60CoDipvdpZ9Dgidd6r7gEXHCqaq5l7xpSMlXjQOrz3U
	 ngrIoDumC2Bu/AUNDkaGWfPHugtAn5E8XSxtTFPdZbb3dVeqJxiU8wUJqw7QdFpYEPhoL
	 KQcEll9V6hJICV0+O87xhZr35RT5bXMRO1U21htnrHjxd8fIcWBOq/dJwrVQtP59GrJ7q
	 p0N0BZ5+xpf4OBnHl6KLkpCGZbjFcuZ7HOIZ9TY8y5SAJYsSYAmaf7MJrVffHD4V3Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310587;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=c3iule5eUIeM2HplaCPivi6jlJrA7XsbgpoocETtd+I=;
	b=lQmNN08ZNjJg0yyb6krmm+mvzZ/OL9pT5YuvaZ7LSDvAD/zWmXPXlE1RHcXIWLUhvgmu
	 kLDBVYkPabUZhpUA/2dK3Af1kBbFHSb6gHPN2woL6NXRDwlCeimtyXwQ+bt26IQ4F53Zl
	 WYWjsSs3LW/DzlH+F3LZjwOUqC7o8ppCrQrU7DYZIYw2EaCb24/fImym99Vwg4ZYb/IGS
	 wLv+0+lGPB9iWk1b07vnFUErJ/LbixgnmDd+wo9buNMai9KQF7T3mxyVjLC2PlnnxFmVC
	 aKWG8FPdlHmeo6fcAsqyHrn+Cchlou4RMIlOXPdlWmCoAoTk8ddvyZ8629qpLYnNnVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=EFwEX3iA;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4156E606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:09:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4156E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=EFwEX3iA
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D2FA3152B
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 07:09:43 -0800 (PST)
Received: from [10.2.11.19] (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 6A71D3F7D8
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 07:09:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796310586; bh=b8wuVKcKIT5rVamSqXe/ZlsHZ2HAwFoJPfZxlEqwfsc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=EFwEX3iA7CivSTrgAnU61mVdTVM65ArwtQAYj4er/qn49Ejt7YePAiBeWOU/HhvgF
	 0/H5RnHcGR4exNN4lGoc/x4tM2mhEA87l0BiZ98n4pMWWBK+kv4YtUSdE1HEn/Q5U4
	 wwRR+3E7+LJ1s6sAPFQaHMXPky6sa2gIVI/3AFmQ=
Date: Thu, 3 Dec 2026 15:09:24 +0000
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
Subject: Re: [PATCH v7 1/4] drm/komeda: Use dev_err_probe() when attaching a
 bridge
Message-ID: <axGGJKVjGqAxUWL9@e142607>
References: <20261201092432.387696-1-Luo.Liu@cixtech.com>
 <20261201092432.387696-2-Luo.Liu@cixtech.com>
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
In-Reply-To: <20261201092432.387696-2-Luo.Liu@cixtech.com>

On Tue, Dec 01, 2026 at 05:24:29PM +0800, Luo Liu wrote:
> komeda_attach_bridge() is called from the probe path, through the
> pipeline setup in komeda_kms_attach(). Report a failure of
> drm_bridge_attach() with dev_err_probe(), which also keeps
> -EPROBE_DEFER silent.
> 
> Signed-off-by: Luo Liu <Luo.Liu@cixtech.com>

Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>

Best regards,
Liviu

> ---
>  drivers/gpu/drm/arm/display/komeda/komeda_crtc.c | 7 +++----
>  1 file changed, 3 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpu/drm/arm/display/komeda/komeda_crtc.c b/drivers/gpu/drm/arm/display/komeda/komeda_crtc.c
> index 21445385b245..fad278d6ec18 100644
> --- a/drivers/gpu/drm/arm/display/komeda/komeda_crtc.c
> +++ b/drivers/gpu/drm/arm/display/komeda/komeda_crtc.c
> @@ -616,7 +616,6 @@ static int komeda_attach_bridge(struct device *dev,
>  				struct komeda_pipeline *pipe,
>  				struct drm_encoder *encoder)
>  {
> -	struct drm_device *drm = encoder->dev;
>  	struct drm_bridge *bridge;
>  	int err;
>  
> @@ -628,10 +627,10 @@ static int komeda_attach_bridge(struct device *dev,
>  
>  	err = drm_bridge_attach(encoder, bridge, NULL, 0);
>  	if (err)
> -		drm_err(drm, "bridge_attach() failed for pipe: %s\n",
> -			of_node_full_name(pipe->of_node));
> +		return dev_err_probe(dev, err, "bridge_attach() failed for pipe: %s\n",
> +				     of_node_full_name(pipe->of_node));
>  
> -	return err;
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
