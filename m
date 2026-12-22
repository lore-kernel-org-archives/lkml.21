Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958676;
	b=FOIeuRSgA5PZzsfrLQS6rqfpoAI0iVaoOcFIpCNeapYf1cjcWgqnMGDX1iGAWX/GoOO1
	 WuaQLXHMAmlWpShu0RkEZeoJYvnJYCAyTb4UsgYZhiHUFdaIQkr/cKIX09sXaGzD+d8gT
	 NkDTP+cR+I0jSh9a3MpNw4DzT/hz/dBbCxd9uv6uiVYtU9MR/EqlJjFXv+Wjcv5cKlMK5
	 hjtCl3Uxz/T+EmN85QCTT3DMlPjc12SVgpQeHsKHQXcoxcS6+uiHeHa8rUV+O+MbBq//4
	 OMr2GTBkBV+kSnQ5hqkg9tDSeMXnDIj5wu+D/uTSWTgCzkJ901VCGJJF7pLuTL6r1YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958676;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=M+dQwGFlfou7t9D3qv74O1QOnJXx3HsO7F5V00j9tps=;
	b=tcsAG87qjQqwcA/yuUusZJTz1S180yeaF8fnwqzsTvIT8wUN8WjPy7e5XrQ37UrOOFO5
	 g+7uCxxowufXCjGXNAug2TqunP39p9QCyXCXCAtAJv3PqaTdNpTBwTUo/++hhHre4ZUPP
	 M2mgY0omKUxNDFsByoJLxbRF6kuiXo2LeDWdDIOinge10fnNmRnZy4UCWUYvgiYFhJtvj
	 we6QJ++S1Nv+yzvuMFesc5zk/bfPehuNGqBf6DXH1MVTETrqNOdvFE2HwRfsIkMSC54Ru
	 QmXnsn+LPh06jKOVMDBW5aS79scco8Hif/e4yMZwJeph+ymRSPXrBYW9c8ZWQ5zHtrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=kDo8hvGv;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49465606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:57:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49465606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=kDo8hvGv
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 8DD3E1A19A1;
	Tue, 22 Dec 2026 16:57:53 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 60979602E5;
	Tue, 22 Dec 2026 16:57:53 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E6614103C1215;
	Tue, 22 Dec 2026 17:57:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797958668; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=M+dQwGFlfou7t9D3qv74O1QOnJXx3HsO7F5V00j9tps=;
	b=kDo8hvGvPJH8qpKN+eBd/CHIflLIiMCXDci4B7vEFw6+yMZEPVKBzHPJCz/uOjnyspRDES
	cNv7bArIabm8nTLWgROnTnBD8bt0IbrzAmjUZlrDG4wdr6fk3Q6rUox+Ox+kxhulXkiSxF
	X4rYHRAtacDNutNqbgciL94CGDXjiH55Yr1evpEFCOMlHC4E2kroKMKMfdQ803c1259P4U
	nqWc1OX6M/z4hh6TC40TtU9ils84NISGteFBG5eDzA7g3pqnjy9Gz1+q8yx9Fe5Yt7EvbQ
	zzgPq12E4PkTujl8ZYXN3cmPS15SssYAjN+DqzCFtFaZtiSzCIeqxZnH7QLj4Q==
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
Subject: Re: [PATCH v2 01/10] drm/dp: Move max DPRX link rate helper out of
 i915
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Kory Maincent <kory.maincent@bootlin.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>, 
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, 
 Louis Chauvet <louis.chauvet@bootlin.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Mark Yacoub <markyacoub@google.com>, Sean Paul <seanpaul@google.com>, 
 Manasi Navare <navaremanasi@google.com>, 
 Drew Davenport <ddavenport@google.com>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, intel-gfx@lists.freedesktop.org, 
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261125-feat_move_i915_helper-v2-1-aa04d39bc415@bootlin.com>
References: <20261125-feat_move_i915_helper-v2-0-aa04d39bc415@bootlin.com>
 <20261125-feat_move_i915_helper-v2-1-aa04d39bc415@bootlin.com>
Date: Tue, 22 Dec 2026 17:57:35 +0100
Message-Id: <179795865565.362218.9987237846579725559.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

Hi Kory,

> Move the drm_dprx_max_rate() helper from the i915 driver into the
> generic DRM helpers. It returns the maximum DPRX link rate, either from
> the DP tunnel capabilities when bandwidth allocation is enabled or from
> the DPCD DP_MAX_LINK_RATE register.
>
> Keep the Intel eDP HBR2 limitation quirk handling in the driver.
>
> Signed-off-by: Kory Maincent <kory.maincent@bootlin.com>
>
> diff --git a/drivers/gpu/drm/display/drm_dp_helper.c b/drivers/gpu/drm/display/drm_dp_helper.c
> index c22a62169920..b090769071a4 100644
> --- a/drivers/gpu/drm/display/drm_dp_helper.c
> +++ b/drivers/gpu/drm/display/drm_dp_helper.c
> @@ -37,6 +37,7 @@
>
>  #include <drm/display/drm_dp_helper.h>
>  #include <drm/display/drm_dp_mst_helper.h>
> +#include <drm/display/drm_dp_tunnel.h>

Looks like this patch is making drm_dp_helper depend on drm_dp_tunnel in
the code, but not in Kconfig. Did you try an allmodconfig build?

Also, there is already the reverse dependency in Kconfig:

  config DRM_DISPLAY_DP_TUNNEL
          bool
          select DRM_DISPLAY_DP_HELPER

So I think this patch would create a circular dependency, no?

>  #include <drm/drm_edid.h>
>  #include <drm/drm_fixed.h>
>  #include <drm/drm_print.h>
> @@ -4912,3 +4913,13 @@ int drm_dp_max_dprx_data_rate(int max_link_rate, int max_lanes)
>  				  1000000 * 8);
>  }
>  EXPORT_SYMBOL(drm_dp_max_dprx_data_rate);
> +
> +int drm_dprx_max_rate(const struct drm_dp_tunnel *tunnel,
> +		      const u8 dpcd[DP_RECEIVER_CAP_SIZE])
> +{
> +	if (tunnel && drm_dp_tunnel_bw_alloc_is_enabled(tunnel))
> +		return drm_dp_tunnel_max_dprx_rate(tunnel);
> +	else
> +		return drm_dp_bw_code_to_link_rate(dpcd[DP_MAX_LINK_RATE]);
> +}
> +EXPORT_SYMBOL_GPL(drm_dprx_max_rate);
> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
> index ef164a797618..96379c18b8cd 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -159,28 +159,6 @@ int intel_dp_link_symbol_clock(int rate)
>  	return DIV_ROUND_CLOSEST(rate * 10, intel_dp_link_symbol_size(rate));
>  }
>
> -static int max_dprx_rate(struct intel_dp *intel_dp)
> -{
> -	struct intel_display *display = to_intel_display(intel_dp);
> -	int max_rate;
> -
> -	if (intel_dp_tunnel_bw_alloc_is_enabled(intel_dp))
> -		max_rate = drm_dp_tunnel_max_dprx_rate(intel_dp->tunnel);
> -	else
> -		max_rate = drm_dp_bw_code_to_link_rate(intel_dp->dpcd[DP_MAX_LINK_RATE]);
> -
> -	/*
> -	 * Some platforms + eDP panels may not reliably support HBR3
> -	 * due to signal integrity limitations, despite advertising it.
> -	 * Cap the link rate to HBR2 to avoid unstable configurations for the
> -	 * known machines.
> -	 */
> -	if (intel_dp_is_edp(intel_dp) && intel_has_quirk(display, QUIRK_EDP_LIMIT_RATE_HBR2))
> -		max_rate = min(max_rate, 540000);
> -
> -	return max_rate;
> -}

It would be nice to split this in two: move the code to dp_helper with
minimal changes to intel_dp.c, then inline max_dprx_rate() into the
caller. This would make the diff more readable.

Otherwise looks good.

Luca

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

