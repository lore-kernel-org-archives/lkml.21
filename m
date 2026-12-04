Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382595;
	b=r563+6hoKjLarKK3z9ohfEmzgqeKcQXySY9FhjnGZMAW/gT+kS5z9dVRwPXfBF30dEkb
	 YwNLLrz8wFy25eoZ6vbFxWuyiH4QzApnYom1TZBHN5rKNO/kH7nuVbxbVb51tTglZ76lC
	 KcECp1dvcBJeCzb1CW7SeoKkc1jl5JbcjbomH+XVqf/Q19Dk4QeAA71hOtvNfNpEodxwd
	 FJtnfl5p5p0st27EGvpG5kwpIHa11dnxSWinsOUClU2NkxbPoquC6HHw+jmxYuVZeAbcf
	 bOved1UZWtNP6aZiuVhzgypF90f+VYF5jdck0UCjll8soTWlFm/PkQWWNNyde8VBANA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382595;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=6EBee3hfsczw/45m2C1GDnPDuop+AkjIqqwaTsfT4Ds=;
	b=mz8B5q8y07TzgTCz5gooG9ZQFRF5Txg8D+p/lUJh79voQeIPDO80RSw3A2vKyWstPI/Z
	 jMbmQfBcYQLKdxF3cuOtSL7IvrGooVWg6aoZFklFLGmJ8LA+mRKCrcPYAASzHnOlWub0k
	 FX2i6vO/acbCnG2oZ/Vz7L4lcsyuzpiINuLd9xlhx7We6Vk7P+fBwJUGlun99ID8PcHYP
	 s3OlrQnOe5Y1h8w77F5+khc8RFBsPwpK7t9SXRMEY4iwHAQRVMtpeUv/aaAQmlg6xKPS1
	 cS7HSecWBsgmncsOEWcnDVXa7cWKWWQpNfj9mNyms3IER68o9VzT/8sqVAWjk+woDTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ubdmYopX;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A6A17606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6A17606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ubdmYopX
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0B30614BF;
	Fri,  4 Dec 2026 03:09:50 -0800 (PST)
Received: from [10.0.128.193] (e122027.cambridge.arm.com [10.0.128.193])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 72B573F632;
	Fri,  4 Dec 2026 03:09:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796382592; bh=a+Uis4e0AyW6YX1ZD0kXHkddx5TaLyTLov6MkgPzpWM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=ubdmYopXNvl0qBfKBmV6NcQhNzGAiyW7sYeYIt5zjUfjQwR+tehxugeCG551o+8oC
	 ZX570FccFocsbqorKTXTb+Mgh/fFm3qqgc0Bc4RodoaLeTW1oBDvKfuZXL5aXD0TGV
	 MOUlfGssN1ZBZxOdtZZRe3W2LDtb5DepGJhlKpbc=
Message-ID: <a1df9f81-0e30-40e0-b9d3-f94a1bcd3416@arm.com>
Date: Fri, 4 Dec 2026 11:09:49 +0000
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
Subject: Re: [PATCH] drm/panfrost: fix stuck reset.pending on JOB_BUS_FAULT
To: pedro@performanc.org, dri-devel@lists.freedesktop.org
Cc: Boris Brezillon <boris.brezillon@collabora.com>,
 Rob Herring <robh@kernel.org>, =?UTF-8?Q?Adri=C3=A1n_Larumbe?=
 <adrian.larumbe@collabora.com>, linux-kernel@vger.kernel.org
References: <a3b7a3f3-4da6-4a41-b842-cf9778dd7ba1@performanc.org>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <a3b7a3f3-4da6-4a41-b842-cf9778dd7ba1@performanc.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 19/11/2026 19:10, ThePedroo wrote:
> From: Pedro Olímpio <pedro@performanc.org>
> 
> panfrost_job_handle_err() signals job->done_fence and then calls
> drm_sched_fault(), which just queues the scheduler timeout work.
> panfrost_job_timedout() bails with DRM_GPU_SCHED_STAT_NO_HANG when it
> sees the already-signaled fence:
> 
> 	if (dma_fence_is_signaled(job->done_fence))
> 		return DRM_GPU_SCHED_STAT_NO_HANG;
> 
> so the reset never runs and reset.pending stays stuck at 1. Every
> later job is then enqueued in pfdev->jobs but never started ian
> panfrost_job_hw_submit(), until it hits the 500ms timeout.
> 
> Queue the existing ordered reset work instead, which runs
> panfrost_reset() unconditionally (when pending is set), even though
> the fence was already signaled.
> 
> Fixes: 030761e097b4 ("drm/panfrost: Queue jobs on the hardware")
> Signed-off-by: Pedro Olímpio <pedro@performanc.org>

Reviewed-by: Steven Price <steven.price@arm.com>

> ---
>  drivers/gpu/drm/panfrost/panfrost_job.c | 6 ++----
>  1 file changed, 2 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpu/drm/panfrost/panfrost_job.c b/drivers/gpu/drm/panfrost/panfrost_job.c
> index d59b4863b8ad..8c45ffec1107 100644
> --- a/drivers/gpu/drm/panfrost/panfrost_job.c
> +++ b/drivers/gpu/drm/panfrost/panfrost_job.c
> @@ -497,10 +497,8 @@ static void panfrost_job_handle_err(struct panfrost_device *pfdev,
>  
>  	pm_runtime_put_autosuspend(pfdev->base.dev);
>  
> -	if (panfrost_exception_needs_reset(pfdev, js_status)) {
> -		atomic_set(&pfdev->reset.pending, 1);
> -		drm_sched_fault(&pfdev->js->queue[js].sched);
> -	}
> +	if (panfrost_exception_needs_reset(pfdev, js_status))
> +		panfrost_device_schedule_reset(pfdev);
>  }
>  
>  static void panfrost_jm_handle_done(struct panfrost_device *pfdev,

