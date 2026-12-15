Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343175;
	b=lsatFYry+47tuffGB7shPnpPIiTtgGcI0aMCYfQ8KV9lGih0Urw0ilIpBnDh33tWM4/W
	 PeWvB3EBTnss213aQHSZ5s28bz+lRVJEsElAC9YqAy2GY6+YhSTPvJDTdE62KL1inOICV
	 jiVYi5w0AoeZbJwSyXOjks5evt/uPefZwmPzS170XlRORng2M4SwdnhPwcyqbjAZ8/SKD
	 A2VcG2Sx8v3MucKD35wMcqHdwBzHeuWdiht+rA3xN0OI3XEw+vRVAvBNd6+CCVoH2MwF5
	 B0ML9XttU/6Z2x0c9r5nvyoveBGdixLUwS2Mkao25bEIr+KkDK1hkNFr2F6qG8qkYcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343175;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=xHbGd+nGYe0IxsslxiUV+N7YX9HSwg3WW1vt1vFtTIE=;
	b=ciuZ9hP8fVWtVH3VZlLLmP7tXQ62gGDH56fQ0ihxGZVjtpnY8xKoXH7lDY3Gitia0YOO
	 Hkqrp2UsZaXYV81Phr35EQxT7bwQAh1bMSXlP2c2VUqhh5adV/fR252ZCkO55dNS3JBcg
	 3087BLhJ8fJ7/yZ7vaPFYqLiSD9GCbtsvOPnwhbKh1RRDdqpyI8YbTJKYblYlNj1hGGhx
	 P0xNrfj+4TZlDtrQzfxScKjK4o+K8QHpNhlxQDZqGsselDQeApINsAjUjjQK/OXCwRxAK
	 fYYmUsyUgDjfY0FMIJbaluGRkIpjgEd7Wvv4oVfRcE7ce5nSrgs7ZrQn6c6pCmddpGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=hyr4PA2o;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CFACD606A339
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:59:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFACD606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=hyr4PA2o
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 31F57497
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:59:31 -0800 (PST)
Received: from [10.2.11.19] (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id A43D83F632
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:59:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797343173; bh=DjT7IlaiaaU/oDnljd26LA58c3RMkTGLobk4s51O88U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=hyr4PA2oDA8y/L34kQkzp8YLoWDiHhWt8mKMEv+utYGcNxEXtyHdolAeraP6BGh5L
	 g3Nz1jBAJgfkzFJh8XqT5W+yhLKZj43WlJuKxJNk5n638YIMM82tRPcCnh6hlMdCqR
	 7OtDDUpz53j8MA0zLunmjAFnMtyf1HrqnXK1Imew=
Date: Tue, 15 Dec 2026 13:59:25 +0000
From: Liviu Dudau <liviu.dudau@arm.com>
To: Alex Guo <alexguo1023@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/malidp: Reject AFBC SPLIT modifiers on hardware
 without SPLIT support
Message-ID: <ayFHvcpkBEh9Z29a@e142607>
References: <179707868623.2589857.9992492716752404063@gmail.com>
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
In-Reply-To: <179707868623.2589857.9992492716752404063@gmail.com>

On Sat, Dec 12, 2026 at 12:31:26PM +0000, Alex Guo wrote:
> malidp_format_mod_supported() checks a modifier against the global
> malidp_format_modifiers list, which includes the SPLIT variants, and never
> looks at the device's MALIDP_DEVICE_AFBC_SUPPORT_SPLIT feature. The
> driver already removes the SPLIT modifiers from the list it advertises for
> devices without that feature (malidp_de_planes_init()), but
> drm_plane_has_format() relies only on this callback.
> 
> On a DP500, which has no SPLIT support, userspace can therefore create an
> AFBC framebuffer with the SPLIT bit and attach it to a plane. The display
> engine is then programmed with block-split AFBC it cannot decode, and the
> plane scans out corrupted data.
> 
> Return false for SPLIT modifiers when the device does not have the
> feature.
> 
> Fixes: 25570b5e333f ("drm/arm/malidp: Added support for AFBC modifiers for all layers except DE_SMART")
> Signed-off-by: Alex Guo <alexguo1023@gmail.com>

Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>

Thanks for the fix!

Best regards,
Liviu

> ---
> 
>     Evidence that the bug can trigger:
>       DRM_IOCTL_MODE_ADDFB2 / atomic commit -> drm_atomic_plane_check() ->
>       drm_plane_has_format() (drm_plane.c:926) ->
>       malidp_format_mod_supported_per_plane() -> malidp_format_mod_supported()
>       (drivers/gpu/drm/arm/malidp_planes.c:141) accepts SPLIT modifiers on DP500
>       (features only LV_HAS_3_STRIDES, malidp_hw.c:984) ->
>       malidp_de_set_plane_afbc() sets MALIDP_AD_BS (:774).
>     
>     Similar fixes: same driver, malidp_de_planes_init() (:942-955) already drops
>     SPLIT modifiers for devices without MALIDP_DEVICE_AFBC_SUPPORT_SPLIT; the
>     callback was the part left out. The YUV420 10-bit SPLIT test just below uses the
>     same map->features style.
> 
>  drivers/gpu/drm/arm/malidp_planes.c | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/drivers/gpu/drm/arm/malidp_planes.c b/drivers/gpu/drm/arm/malidp_planes.c
> index 38db3d192773..974f7b4bbe8c 100644
> --- a/drivers/gpu/drm/arm/malidp_planes.c
> +++ b/drivers/gpu/drm/arm/malidp_planes.c
> @@ -217,6 +217,11 @@ bool malidp_format_mod_supported(struct drm_device *drm,
>  	}
>  
>  	if (modifier & AFBC_SPLIT) {
> +		if (!(map->features & MALIDP_DEVICE_AFBC_SUPPORT_SPLIT)) {
> +			DRM_DEBUG_KMS("SPLIT is not supported by this device\n");
> +			return false;
> +		}
> +
>  		if (!info->is_yuv) {
>  			if (info->cpp[0] <= 2) {
>  				DRM_DEBUG_KMS("RGB formats <= 16bpp are not supported with SPLIT\n");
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
