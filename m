Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123204;
	b=ANweHSjt7msurY2MFHszVGIg718t4cWYozCDLkfZx/Yjs1nxYwrnJODOlaMWfQygvPDk
	 i5HVBImluqDky4iHXHCy42O3RnnyL07dMp6NCaG18lrAnZfEofg6sBGpOEM7zlH73Ui84
	 mDQF/eNrfLfaomTfdUbRMRjwIztrzgyZO3P3aJ7qfk0L0myGu9dJl6Uus7DrC88Etwnac
	 plSM975WmfTDcytkucQcB7tKHMj5imTNH30ainBgT0TyTWiRRE9qqUGRyeDJLu0HBMjA4
	 9K3wtZSzqbxjZNK5REBPBLLaLowN+wWJAvWWMfjr9cIODzeP7LVzc914ox9T8NDCxMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123204;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=IFTsbLEtHnVjv3AOzQKy2v7e6kiBnFAI0Y0g3tcwGfg=;
	b=EX8v6gUSdX8QmKbRKk+L1heZOUJqVSsJ+rVzxPFIOWcLLNjFdn0D6Tiki/xgyUm0yDtc
	 3CjJ7cBUKnS1xH5UVieC5lDDepGQWeqN+4oUHZelGsSjhg8fLjlU6/cPCKIQXpM8p6uKK
	 9X7VY/ZWNTQOXF7mwnLNBrbgc/T7YFWysmxaSQM5wM0QWY/uLFNDxs2f+XfRZwQKusMJk
	 cO0XyDDARStMAUj8GZo8M7CI9qTo+D2YA7ITgEDfW60f9Q1rUlsHkqTuaviS6sfIlMM7Q
	 oaQolJLY1JdNRIHhIcnOM0+rxF6/p2HHxeEEdwSL9JYbNc9kyJhyoA2mCAfazZVmrnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=SZAeOijh;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CC800606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 11:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC800606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=SZAeOijh
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 2A9E51575
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 03:06:40 -0800 (PST)
Received: from [10.2.11.19] (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id B9E1F3F7D8
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 03:06:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796123203; bh=ShPFZQBfzI3/64q/T2Rs2+itavopD/LreLBTixKn/FA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=SZAeOijhBoKm7hK9/CIczq3rjUECgf9H7EU+1s2cYcFayQeMrGAY2yfj+IyE7KOiS
	 QQkzIRi+/NTv2nVm3gnBsDomWkzj5p9pbpeJjplcEVu2sj+uWiztQsTxM1G+DEz49n
	 CTdjVHVa6Tdht2c11de78c1FYHlw79qhxulh7jZk=
Date: Tue, 1 Dec 2026 11:06:36 +0000
From: Liviu Dudau <liviu.dudau@arm.com>
To: Karunika Choo <karunika.choo@arm.com>
Cc: dri-devel@lists.freedesktop.org, nd@arm.com,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Steven Price <steven.price@arm.com>, linux-kernel@vger.kernel.org,
	Akash Goel <akash.goel@arm.com>,
	Lukas Zapolskas <lukas.zapolskas@arm.com>,
	Chris Diamand <chris.diamand@arm.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Subject: Re: [PATCH v5 7/9] drm/panthor: Skip devfreq when explicitly disabled
Message-ID: <aw6qPBfKsIJ77KS6@e142607>
References: <20261124161952.1053586-1-karunika.choo@arm.com>
 <20261124161952.1053586-8-karunika.choo@arm.com>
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
In-Reply-To: <20261124161952.1053586-8-karunika.choo@arm.com>

On Tue, Nov 24, 2026 at 04:19:45PM +0000, Karunika Choo wrote:
> On Mali v15 AM systems, frequency scaling is handled outside panthor by
> the AM_GOVERNOR block, so the GPU DT node may not provide an OPP table.
> 
> Add generic devfreq_disabled field to panthor_soc_data to allow
> disabling of devfreq for other use GPUs and make panthor_devfreq_init()
> return early when this flag is set. Ensure frequency can be queried
> without devfreq instance and omit drm-maxfreq-panthor from fdinfo when
> the maximum frequency is unknown.
> 
> Reviewed-by: Boris Brezillon <boris.brezillon@collabora.com>
> Signed-off-by: Karunika Choo <karunika.choo@arm.com>

Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>

Best regards,
Liviu

> ---
> v5:
> - Picked up R-b from Boris.
> v4:
> - Use panthor_soc_data flags instead of compatible to allow earlier GPUs
>   to also disable devfreq. Resetting R-bs as a result.
> v3:
> - Omit drm-maxfreq-panthor from fdinfo when the maximum frequency
>   is unknown, as on AM systems without an OPP table.
> v2:
> - Directly call functions instead of storing function pointers.
> - Picked up R-b from Liviu
> v1:
> - Only skip panthor_devfreq init when OPP lookup returns -ENODEV instead
>   of direct DT-property check.
> - Support frequency query without devfreq.
> 
>  drivers/gpu/drm/panthor/panthor_devfreq.c |  9 +++++++--
>  drivers/gpu/drm/panthor/panthor_device.h  |  3 +++
>  drivers/gpu/drm/panthor/panthor_drv.c     |  5 ++++-
>  drivers/gpu/drm/panthor/panthor_hw.h      | 10 ++++++++++
>  4 files changed, 24 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/panthor/panthor_devfreq.c b/drivers/gpu/drm/panthor/panthor_devfreq.c
> index 2249b41ca4afe..8b215e24b02c3 100644
> --- a/drivers/gpu/drm/panthor/panthor_devfreq.c
> +++ b/drivers/gpu/drm/panthor/panthor_devfreq.c
> @@ -12,6 +12,7 @@
>  
>  #include "panthor_devfreq.h"
>  #include "panthor_device.h"
> +#include "panthor_hw.h"
>  
>  /**
>   * struct panthor_devfreq - Device frequency management
> @@ -154,6 +155,9 @@ int panthor_devfreq_init(struct panthor_device *ptdev)
>  
>  	ptdev->devfreq = pdevfreq;
>  
> +	if (panthor_hw_is_devfreq_disabled(ptdev))
> +		return 0;
> +
>  	/*
>  	 * The power domain associated with the GPU may have already added an
>  	 * OPP table, complete with OPPs, as part of the platform bus
> @@ -324,9 +328,10 @@ unsigned long panthor_devfreq_get_freq(struct panthor_device *ptdev)
>  	int ret;
>  
>  	if (!pdevfreq->devfreq)
> -		return 0;
> +		ret = panthor_devfreq_get_cur_freq(ptdev->base.dev, &freq);
> +	else
> +		ret = pdevfreq->devfreq->profile->get_cur_freq(ptdev->base.dev, &freq);
>  
> -	ret = pdevfreq->devfreq->profile->get_cur_freq(ptdev->base.dev, &freq);
>  	if (ret)
>  		return 0;
>  
> diff --git a/drivers/gpu/drm/panthor/panthor_device.h b/drivers/gpu/drm/panthor/panthor_device.h
> index f0a96ff0f13da..31f9341b5aeda 100644
> --- a/drivers/gpu/drm/panthor/panthor_device.h
> +++ b/drivers/gpu/drm/panthor/panthor_device.h
> @@ -45,6 +45,9 @@ struct panthor_soc_data {
>  
>  	/** @asn_hash: ASN_HASH values when asn_hash_enable is true. */
>  	u32 asn_hash[3];
> +
> +	/** @devfreq_disabled: True if devfreq is handled external to Panthor */
> +	bool devfreq_disabled;
>  };
>  
>  /**
> diff --git a/drivers/gpu/drm/panthor/panthor_drv.c b/drivers/gpu/drm/panthor/panthor_drv.c
> index dc8d0191aef42..b4d3d339b04b4 100644
> --- a/drivers/gpu/drm/panthor/panthor_drv.c
> +++ b/drivers/gpu/drm/panthor/panthor_drv.c
> @@ -1715,7 +1715,10 @@ static void panthor_gpu_show_fdinfo(struct panthor_device *ptdev,
>  	if (ptdev->profile_mask & PANTHOR_DEVICE_PROFILING_CYCLES)
>  		drm_printf(p, "drm-cycles-panthor:\t%llu\n", pfile->stats.cycles);
>  
> -	drm_printf(p, "drm-maxfreq-panthor:\t%lu Hz\n", ptdev->fast_rate);
> +	/* Omit the maximum frequency when it is unknown */
> +	if (ptdev->fast_rate)
> +		drm_printf(p, "drm-maxfreq-panthor:\t%lu Hz\n", ptdev->fast_rate);
> +
>  	drm_printf(p, "drm-curfreq-panthor:\t%lu Hz\n",
>  		   panthor_devfreq_get_freq(ptdev));
>  }
> diff --git a/drivers/gpu/drm/panthor/panthor_hw.h b/drivers/gpu/drm/panthor/panthor_hw.h
> index 4cb603a3acef6..f93a6b16df2af 100644
> --- a/drivers/gpu/drm/panthor/panthor_hw.h
> +++ b/drivers/gpu/drm/panthor/panthor_hw.h
> @@ -95,4 +95,14 @@ static inline bool panthor_hw_has_neural(struct panthor_device *ptdev)
>  		ptdev->gpu_info.gpu_features & GPU_FEATURES_NX);
>  }
>  
> +static inline bool panthor_hw_is_devfreq_disabled(struct panthor_device *ptdev)
> +{
> +	const struct panthor_soc_data *data = ptdev->soc_data;
> +
> +	if (!data)
> +		return false;
> +
> +	return data->devfreq_disabled;
> +}
> +
>  #endif /* __PANTHOR_HW_H__ */
> -- 
> 2.43.0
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
