Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.79.60.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388890;
	b=YJUCAjKlnjiskQWCATEB54ragFeO2flme1e39DBqxqtcoqgRGn4lholkGqs/iJOso+lJ
	 rUA/Z+lIZsDmQ2JYn47hutAkD9S2L5jL4Q25gyC/9S04VV2DW9HBjr2qFJtZL2DZjM9Ou
	 BFEiuG4+kYgFma/UNcRvC9oo2bidYtdQwnyAhcKIVoe3KZS2M8xdBUoOaMc+UfAleKoqv
	 al4E8uL4FeRaO8fjn3POQCkb7kB4M1WncwMZTbMRl6JGDMFM2A3ZOGLo7H8OX1mUJaNPN
	 MXSA8FfGiZygfkvmAW6qi/X4DQDvVuocpFZ6YI1LIaRLnptRxM8z/8Nd3MUbLtopgSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388890;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=NXw8k0J2ewgWfWVWLsAX8cxHfgf5L/j2TAQr/JOo1N4=;
	b=jef0Nl1jfLFaYUxkOA0DlL0cwnNsZZwYkcliDisj7MP+6Yswjo8GF+nD5ZR0QRJLiBLw
	 NcIRkmQzn2NRzPG62LOmp71hPB+SNQCgm1h15tP/q0l0HnOArstlMj7pZgkJO2CRIBMiM
	 mDwhgcDavp/JM6JbLHuSCQhfrCRfFi4ASOOYlihKfbEgEVnkA5F/fYFWR4HNfq9FHa7Zb
	 7NXNNDqXsC3rZhKD0VihxA1U4i7jHWaTfzc7ZZAcV7xLtfIg+4esOryYdftMIlryRMwmY
	 S0z4gTAfMv4Mep3hO4jxePrNwPN94SzeGfC0xFiZb8hj/lLkeNomITK6zo7UjSujrLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=LwBTxut2;
	arc=none smtp.remote-ip=210.79.60.119
Received: from mail-m60119.netease.com (mail-m60119.netease.com [210.79.60.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5742D606A33B;
	Wed, 16 Dec 2026 02:41:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5742D606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=LwBTxut2
Received: from [172.16.12.90] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7114fa78a;
	Wed, 16 Dec 2026 10:41:17 +0800 (GMT+08:00)
Message-ID: <0be329f8-b7a3-4f67-ae94-af3343e85763@rock-chips.com>
Date: Wed, 16 Dec 2026 10:41:15 +0800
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
Subject: Re: [PATCH 04/15] accel: rocket: Reset the NPU before detaching
To: MidG971 <midgy971@gmail.com>
Cc: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, tomeu@tomeuvizoso.net, heiko@sntech.de,
 ogabbay@kernel.org, joro@8bytes.org, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org
References: <20261215104332.1959585-1-midgy971@gmail.com>
 <20261215104332.1959585-5-midgy971@gmail.com>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <20261215104332.1959585-5-midgy971@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa27cb9bef303a7kunm50190d8f8ccaf2
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHhkaVh1LSkhDSkNKTh1LSlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQkxVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=LwBTxut20yKKNKw1NWNn6pZjGuRJFk5zU1tDRgvVRNqNoibMjXZjPbAGR/LZ44SDR85odirbuYLiylbGpjH5JNu/6AJ/xtgHOv27QxMh0wpo+bD0hjhO9PeTbCTcCPLRTe8YBjDZQqPpCtsAPoJyEpd4Wdb7Bp+NfDwZb931pJs=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=NXw8k0J2ewgWfWVWLsAX8cxHfgf5L/j2TAQr/JOo1N4=;
	h=date:mime-version:subject:message-id:from;

On 12/15/2026 6:43 PM, MidG971 wrote:
> From: Midgy BALON <midgy971@gmail.com>
> 
>  the IOMMU on timeout

Hmmm. Broken subject...

> 
> On a job timeout the NPU AXI master can be left wedged with
> outstanding transactions. rocket_reset() detached the IOMMU group
> before resetting the hardware, so iommu_detach_group() ->
> __iommu_group_set_core_domain() asked the rk_iommu to stall and wait
> for the in-flight transactions to drain. They never did, the stall
> request timed out (-ETIMEDOUT) and the IOMMU core WARNed:
> 
>   WARNING: drivers/iommu/iommu.c:157 __iommu_group_set_core_domain
>     iommu_detach_group
>     rocket_reset
>     rocket_job_timedout
> 
> Assert the core reset first: it quiesces the AXI master so the
> following IOMMU detach completes cleanly. Move the detach after
> rocket_core_reset() and out of the job_lock (it does not touch
> in_flight_job).
> 
> Signed-off-by: Midgy BALON <midgy971@gmail.com>
> ---
>  drivers/accel/rocket/rocket_job.c | 12 +++++++++---
>  1 file changed, 9 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
> index 454d465a3..10ed89725 100644
> --- a/drivers/accel/rocket/rocket_job.c
> +++ b/drivers/accel/rocket/rocket_job.c
> @@ -424,14 +424,20 @@ rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
>  	scoped_guard(mutex, &core->job_lock) {
>  		put_job_ref = core->in_flight_job;
>  
> -		iommu_detach_group(NULL, core->iommu_group);
> -
>  		core->in_flight_job = NULL;
>  	}
>  
> -	/* Proceed with reset now. */
> +	/*
> +	 * Reset the NPU hardware before detaching the IOMMU. A timed-out job
> +	 * leaves the NPU AXI master wedged; detaching the IOMMU then issues a
> +	 * stall request that never drains and times out (warning in the IOMMU
> +	 * core). Asserting the core reset first quiesces the master so the
> +	 * detach completes cleanly.
> +	 */
>  	rocket_core_reset(core);
>  
> +	iommu_detach_group(NULL, core->iommu_group);
> +

This is correct, because the IOMMU may still be active, and it should
not be detached in this case. I think you could further shorten the 
comment here.

And if you do that, feel free to add:

Reviewed-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>

>  	if (put_job_ref)
>  		pm_runtime_put_autosuspend(core->dev);
>  

-- 
Best, 
Chaoyi
