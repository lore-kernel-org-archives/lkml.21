Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.224.83.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797390946;
	b=lAIkK3gZmVGpWwEpH0yotxHvBc2gayOO28/fR6pZcZu9GFbhvdRu2gZTiQ6NrYo93QMo
	 gWWwRiiVNQtpZqGBfAHXXBh0Rm8VpjhZKuU4uSOBloFWC5cO87C/gJBTAvHUIk6PwGOZB
	 YoCvtndXED8AWa1YgSPq0+1BvpPgstX2tyXzPwTojiqbiVt00z/cOzXKpAXiK4NCdK7/v
	 g5XbV0ASvmhqblmnVcWfM3W//MnZ+GIMtb9IaTx6CkLQN8GNzXWD07SZp/njyzs8RBcbB
	 cYvusYjhf66i1JJOpLbBcq5CSkGnWLLPlSp6K+q2OtRbeGg2THFOovlc2Pjbxyrk2Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390946;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=k/4BIm5hsmKS5UWdXXvGZXqrl9ryuF7/s4jryjORbPs=;
	b=LfPmEnEJdr/olbgCZY0lXg0nNvuR+lNaVTkjbzcMY/J+rHG+2dR6qXhkrd4SqxUWhKZ2
	 pqiFk+tnT33FJrv8zrZGBEXw3gtP83zWXIVtbx+XVHD7qVk1bVvqhVaiEZm9kPmrX8W4B
	 6kt6LOm+QPVgvjfZYvpe9ZzqQghfoLBO/FFmpprSYFAfDJSuXbQrR+hYDDMIH9+uV7v1i
	 RtQ1Bj/iOf08aK5E8KmacKHVv4y5YoCbSzJoOnd+oaVs235ZLKgZhdnmzNaFCCsISjsIu
	 Lo29KenOVBd7b7Hbj27FcXQjPj7pwcLlOa1Ve6oDNNVLY6MGQskU5f8sBcq+Z3im0zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b="EQLp/DjE";
	arc=none smtp.remote-ip=156.224.83.104
Received: from mail-m83104.xmail.ntesmail.com (mail-m83104.xmail.ntesmail.com [156.224.83.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6617E606A32F;
	Wed, 16 Dec 2026 03:15:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6617E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=EQLp/DjE
Received: from [172.16.12.90] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71166b994;
	Wed, 16 Dec 2026 11:15:33 +0800 (GMT+08:00)
Message-ID: <52910b9b-4eb8-4da8-ab4b-dd5870b81399@rock-chips.com>
Date: Wed, 16 Dec 2026 11:15:31 +0800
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
Subject: Re: [PATCH 05/15] accel: rocket: Keep the IOMMU domain attached
 across jobs
To: MidG971 <midgy971@gmail.com>
Cc: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, tomeu@tomeuvizoso.net, heiko@sntech.de,
 ogabbay@kernel.org, joro@8bytes.org, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org
References: <20261215104332.1959585-1-midgy971@gmail.com>
 <20261215104332.1959585-6-midgy971@gmail.com>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <20261215104332.1959585-6-midgy971@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa27cd91ed403a7kunm83c951008d5e3d
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaHUwZVkkdGE0aTR1OHk5NTFYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQkxVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=EQLp/DjE6Mj2NEcGklgK2Ni36wB1hK6HCWf3UZ7dLKJ4C8wdOkbvwl7GFb+scVzPZN9z2OKalxqFstAkNVA1t9V90F0kRAXyPrmYCLgCu95oDHbj5mnvSIpNaTevzr2SdVVGBUFwFnZdplPvmrfGjzsCAt1bvBNpEzSwWEMqcUU=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=k/4BIm5hsmKS5UWdXXvGZXqrl9ryuF7/s4jryjORbPs=;
	h=date:mime-version:subject:message-id:from;

Hi,

On 12/15/2026 6:43 PM, MidG971 wrote:
> From: Midgy BALON <midgy971@gmail.com>
> 
> Attach the job's IOMMU domain only when it differs from the one already
> attached. Re-attaching per job toggles the rk_iommu stall/reset
> handshake on an idle NPU MMU, which is slow and noisy; keep the domain
> attached across jobs instead. On reset, drop the attached domain to
> force the next job to re-attach and reprogram the page-table base.
> 
> Adapted to v7.4-rc4's job->vm->domain (struct iommu_domain *) instead
> of v4's rocket_iommu_domain wrapper.
> 
> Signed-off-by: Midgy BALON <midgy971@gmail.com>
> ---
>  drivers/accel/rocket/rocket_core.c | 13 ++++++++++++-
>  drivers/accel/rocket/rocket_core.h |  1 +
>  drivers/accel/rocket/rocket_job.c  | 30 +++++++++++++++++++++++++-----
>  3 files changed, 38 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
> index 336354524..c8cbb96e0 100644
> --- a/drivers/accel/rocket/rocket_core.c
> +++ b/drivers/accel/rocket/rocket_core.c
> @@ -13,6 +13,7 @@
>  #include <linux/reset.h>
>  
>  #include "rocket_core.h"
> +#include "rocket_drv.h"
>  #include "rocket_job.h"
>  
>  int rocket_core_init(struct rocket_core *core)
> @@ -116,9 +117,19 @@ void rocket_core_fini(struct rocket_core *core)
>  {
>  	pm_runtime_dont_use_autosuspend(core->dev);
>  	pm_runtime_disable(core->dev);
> +
> +	/*
> +	 * Stop the scheduler before tearing down the IOMMU so an in-flight
> +	 * job can no longer touch the (about to be detached) domain.
> +	 */
> +	rocket_job_fini(core);
> +
> +	if (core->attached_domain) {
> +		iommu_detach_group(NULL, core->iommu_group);
> +		core->attached_domain = NULL;
> +	}
>  	iommu_group_put(core->iommu_group);
>  	core->iommu_group = NULL;
> -	rocket_job_fini(core);
>  }
>  
>  void rocket_core_reset(struct rocket_core *core)
> diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
> index db5f9a8a0..5a600bec2 100644
> --- a/drivers/accel/rocket/rocket_core.h
> +++ b/drivers/accel/rocket/rocket_core.h
> @@ -68,6 +68,7 @@ struct rocket_core {
>  	struct reset_control_bulk_data resets[2];
>  
>  	struct iommu_group *iommu_group;
> +	struct iommu_domain *attached_domain;
>  
>  	struct mutex job_lock;
>  	struct rocket_job *in_flight_job;
> diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
> index 10ed89725..ccd46ad59 100644
> --- a/drivers/accel/rocket/rocket_job.c
> +++ b/drivers/accel/rocket/rocket_job.c
> @@ -11,6 +11,7 @@
>  #include <linux/interrupt.h>
>  #include <linux/overflow.h>
>  #include <linux/iommu.h>
> +#include <linux/kref.h>
>  #include <linux/platform_device.h>
>  #include <linux/pm_runtime.h>
>  
> @@ -349,9 +350,22 @@ static struct dma_fence *rocket_job_run(struct drm_sched_job *sched_job)
>  	if (ret < 0)
>  		goto err_put_fences;
>  
> -	ret = iommu_attach_group(job->vm->domain, core->iommu_group);
> -	if (ret < 0)
> -		goto err_put_pm;
> +	/*
> +	 * Attach the job's IOMMU domain only when it differs from the one
> +	 * already attached. Re-attaching per job toggles the rk_iommu
> +	 * stall/reset handshake on an idle NPU MMU, which is slow and
> +	 * noisy; keep the domain attached across jobs instead.
> +	 */

Drop this comment.

> +	if (core->attached_domain != job->vm->domain) {
> +		if (core->attached_domain)
> +			iommu_detach_group(NULL, core->iommu_group);
> +
> +		ret = iommu_attach_group(job->vm->domain, core->iommu_group);
> +		if (ret < 0)
> +			goto err_put_pm;

I think you should set core->attached_domain to NULL in error path.

> +
> +		core->attached_domain = job->vm->domain;
> +	}
>  
>  	scoped_guard(mutex, &core->job_lock) {
>  		core->in_flight_job = job;
> @@ -388,7 +402,6 @@ static void rocket_job_handle_irq(struct rocket_core *core)
>  				return;
>  			}
>  
> -			iommu_detach_group(NULL, core->iommu_group);
>  			dma_fence_signal(core->in_flight_job->done_fence);
>  			pm_runtime_put_autosuspend(core->dev);
>  			core->in_flight_job = NULL;
> @@ -436,7 +449,14 @@ rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
>  	 */
>  	rocket_core_reset(core);
>  
> -	iommu_detach_group(NULL, core->iommu_group);
> +	/*
> +	 * The reset wipes the IOMMU page-table base, so drop the attached
> +	 * domain to force the next job to re-attach and reprogram it.
> +	 */

Drop this comment.

> +	if (core->attached_domain) {
> +		iommu_detach_group(NULL, core->iommu_group);
> +		core->attached_domain = NULL;
> +	}
>  
>  	if (put_job_ref)
>  		pm_runtime_put_autosuspend(core->dev);

-- 
Best, 
Chaoyi
