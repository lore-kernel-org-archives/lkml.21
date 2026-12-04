Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384159;
	b=JQY/znq9iorNHEzaObLktbFQdL5Ikibk0j3ZuMh0nadY1xL0l9loDT1SW7PfCYqY2jFq
	 F40DGU8dEf9qqxaP3aTp4ealhI8cclVOlzGWw6AWAwc05tlZeztoeoXJVUokaOhz6L+e/
	 yPSnBgq/wwm0vfrvpxgVJ3FUqsJug3HBdgyXIuTBbe3fMmDLTdt9yUNRlRPdmcx/K7sZE
	 r8OItkUvOX03AgU/g6JvMbPnwSyVtiyMsjrldSnsjp/6lvc8d78e81rscwMU+q9jdDw1M
	 O8jQU5OAPF9cKALBa6f7qqm+unt+rCtsSd/KgY3D8q9ci3nlybVPDX0AonCVtH7cGJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384159;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=TVu6EeppMF5WywXaOiFsFnaQiQODKcg9K3nhn2KXVfo=;
	b=oPCX00Iz61mBzIb0DI/740vCeGMMnCuSZE6zswFK8n9MJGd8lsqZRW8Cv7SOozjHbRkb
	 NPNYbFhjs3WlipxRHRwE70Plpd+QBkRwoiSF0KO2MJFxuVR+X2Hb5DWVXAp0jbl1G/jUt
	 rctXzNZYPwnQb2poRkyvwyPUVZufFzl8PpJ3Sp1c1RE+8FTN1j71e9eUsDfnYRgZn/UPz
	 6aTTRttAC6zIeHkSn++CAbZRfBPVP+e7Qe3etrem9Ztw5Zh2UJgIDkB4HRyRjuH5fXAmg
	 fVRFztJw18jyanyCK50088RdhUKu2mRoboJ1+YtJovC4n2x213IhwHnKrUStlxHNf0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=l3P09vnU;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2B2D1606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:35:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B2D1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=l3P09vnU
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B31BC1655;
	Fri,  4 Dec 2026 03:35:55 -0800 (PST)
Received: from [10.0.128.193] (e122027.cambridge.arm.com [10.0.128.193])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 1A4423F632;
	Fri,  4 Dec 2026 03:35:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796384158; bh=HCQxPWxew80vb0n0w8CyfAvoWG68wLjG2Z8AwjvYtbU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=l3P09vnUaQ1d2ySR0KIh4CU8m8XHT5nTNrWM0wy7r8b3wxQfGvZXkvucLd3vFmVkG
	 k6ILj3i4425dEypD7Ox+EW71ukSezu2PjCMk0eK7Al+gnjVKoFXQFdROQnh1A9jZ+2
	 i16Vh64Kzh3gEqwTY9DSUIxRo5ckP9tQvRSqhcnI=
Message-ID: <5aec1d47-affd-4540-94f5-1b9c19257c1d@arm.com>
Date: Fri, 4 Dec 2026 11:35:49 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/panthor: Fix overflow in fdinfo engine time
 conversion
To: Haoming Gao <Naixumogu@whut.edu.cn>, boris.brezillon@collabora.com
Cc: adrian.larumbe@collabora.com, Liviu Dudau <liviu.dudau@arm.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261121152728.210765-1-Naixumogu@whut.edu.cn>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <20261121152728.210765-1-Naixumogu@whut.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 21/11/2026 15:27, Haoming Gao wrote:
> The timestamp counter accumulates GPU ticks per DRM client. Multiplying
> that counter by NSEC_PER_SEC in u64 can overflow before the division by
> the timer frequency, even when the result in nanoseconds fits in u64.
> 
> On an RK3588 with a 24 MHz timer, drm-engine-panthor dropped from
> 768569012750 ns to 422647638 ns between two reads of the same client's
> fdinfo. The GPU cycle counter continued to advance.
> 
> Use mul_u64_u64_div_u64_roundup() to preserve the full product and keep
> the existing rounding. The helper was checked against a 128-bit
> reference on the board, including at the first wrap boundary.
> 
> Fixes: e16635d88fa0 ("drm/panthor: add DRM fdinfo support")
> Signed-off-by: Haoming Gao <Naixumogu@whut.edu.cn>

Reviewed-by: Steven Price <steven.price@arm.com>

> ---
>  drivers/gpu/drm/panthor/panthor_drv.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/panthor/panthor_drv.c b/drivers/gpu/drm/panthor/panthor_drv.c
> index dc8d0191aef4..39b827a9b9cc 100644
> --- a/drivers/gpu/drm/panthor/panthor_drv.c
> +++ b/drivers/gpu/drm/panthor/panthor_drv.c
> @@ -8,6 +8,7 @@
>  #endif
>  
>  #include <linux/list.h>
> +#include <linux/math64.h>
>  #include <linux/module.h>
>  #include <linux/of_platform.h>
>  #include <linux/pagemap.h>
> @@ -1708,8 +1709,8 @@ static void panthor_gpu_show_fdinfo(struct panthor_device *ptdev,
>  	if (ptdev->profile_mask & PANTHOR_DEVICE_PROFILING_TIMESTAMP) {
>  #ifdef CONFIG_ARM_ARCH_TIMER
>  		drm_printf(p, "drm-engine-panthor:\t%llu ns\n",
> -			   DIV_ROUND_UP_ULL((pfile->stats.time * NSEC_PER_SEC),
> -					    arch_timer_get_cntfrq()));
> +			   mul_u64_u64_div_u64_roundup(pfile->stats.time, NSEC_PER_SEC,
> +						       arch_timer_get_cntfrq()));
>  #endif
>  	}
>  	if (ptdev->profile_mask & PANTHOR_DEVICE_PROFILING_CYCLES)
> 
> base-commit: 878c885830ef004a32e8974c4d1ae14e2ea30c5a

