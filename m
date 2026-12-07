Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796662096;
	b=HP/YssZgBcj8SdAKWiI7a30WubF17KVAOwfECuiPtkv9YHX2JhRNviIJQg2eyBSdreSM
	 iQ6AxxiyuL6rfIwknDdjPVRB/mFKp9XeeosG9TSJfbVKZwCkh8II4LGEdLzaptMuSQHor
	 XF9tWzBTRVvzCyXp4nnptyCHMmLyF+NGVAtKtqK9SGi/jrOpAtupQXDrbVnk5MtZIn6ni
	 DYjfv5/TO4OjvvcgJQBOdcBU2+51qmuPsZILvWlumPj7/mGQkSdrMuN4GG0DdHUKCdX3x
	 4MQ6mqWkeGZ1FMFWCPdznfwJleIxGMSjGI9xZkR7Ilu6jjjesoMxk36EaTCemkQ+Z8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662096;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Zoho-Virus-Status:X-Zoho-AV-Stamp;
	bh=VcTh/kC2jiBuYn4fSpn2S2yVEGv7SwBQR5y3+cCg1F0=;
	b=evIpDSrYDuMiyPWMLVLVXnlAn0OzJ75hhjgRy9HeAA2f6v4BYc4M/8EoImFAHpo6WPrW
	 EbsztQh5kHBH6Ax78P3oABUBjjU2ilSRY2qcvYHC8lKWCVzJN9KgReHAdmYY7RXDgl7WM
	 SEf1g3SLqmFWSd+l+giIztyj5qz1G63Ac75MDDBMvLKsYxejUs4wpgLRQMn0BdpVbR+Eo
	 XwXURdpGCvonjxQrqmFAcqdQ1icwdihS1cLjjtLzYUj4Mu/DQdFrmdMnzrP7OHKrpf27d
	 6xtD2IrGM2QCPI2v2KKafD5QriHPY/exqtQz7yVhOmLr/DDFejRQQEW/wv9B3E5wjZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=TIHy2K2+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EEDF606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:48:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EEDF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=TIHy2K2+
ARC-Seal: i=1; a=rsa-sha256; t=1796662079; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=LBHYZA9YDgQlz94B8dXrdGCnML0r5O0oRA0JvnoeFF5TbV02wr/wzGD871aagKqkZhgi4X8qUs6qmx9qo72qF6S7Jv3W7UwFNOsZhNmHpx05yK8O+U8M5bOMy3kVui40Pj+IicrmpAg+bUD42QRMWW+kXlKAcx1+Fx+gOB7WWxw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796662079; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=VcTh/kC2jiBuYn4fSpn2S2yVEGv7SwBQR5y3+cCg1F0=; 
	b=cvBjyAqqwKOSzIT1a0Symu5d1MAIY59pTBh5PGcizm3fb2y8TgdOJ8JRk3SFNVEr7MMCTK0a2gdzF62gsDxMF3vQki2I7mQVFtaL+mxGKCS0g5P4VLjKx0lJTCQGtA15uzanVg8z3g+8yyCfhaCAodaVoV/ryztOS5AA/UjeD/o=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=adrian.larumbe@collabora.com;
	dmarc=pass header.from=<adrian.larumbe@collabora.com>
DKIM-Signature: a=rsa-sha256; b=TIHy2K2+cG+v5gbBtbAbp+5BJqfAu5frN4+hC+9tZxU9ozl8O47Zm7gs6iBHmVluwjv9Jz0R6D8tk+ClrV/e+yvYTCTFhDqhk3yiWS8M4aTERQVGXk8PvuXC0PzsxN+L7fa2NCUBsqf0hHA6ZI6Z6wLRVMqOTuOwQcAQerejiBo=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=VcTh/kC2jiBuYn4fSpn2S2yVEGv7SwBQR5y3+cCg1F0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796662077897709.2892752521539;
	Mon, 7 Dec 2026 08:47:57 -0800 (PST)
Date: Mon, 7 Dec 2026 16:47:54 +0000
From: Adrian Larumbe <adrian.larumbe@collabora.com>
To: Haoming Gao <Naixumogu@whut.edu.cn>
Cc: boris.brezillon@collabora.com, Steven Price <steven.price@arm.com>, 
	Liviu Dudau <liviu.dudau@arm.com>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/panthor: Fix overflow in fdinfo engine time
 conversion
Message-ID: <axbjKv7WAnV4-3n3@sobremesa>
References: <20261121152728.210765-1-Naixumogu@whut.edu.cn>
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
In-Reply-To: <20261121152728.210765-1-Naixumogu@whut.edu.cn>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/296.651.51

Queued to drm-misc-next.

On 21.11.2026 23:27, Haoming Gao wrote:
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
> -- 
> 2.43.0

Adrian Larumbe
