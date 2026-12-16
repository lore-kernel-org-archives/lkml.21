Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.52.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392673;
	b=qv66jI01IWNlOps5fw6kZ6kj3gQQPHD0iCehmXNR8zrCMOq8A4tN6B2hDD8eCVQNfoSA
	 nzNVfNy1Y+zlZF+Y538hEhlykjEoxIhaBJEOXl4iWNb/TCFeul1kXz50CwfeFd0zXVo8w
	 ztVtIQJmWk4Kd9wTU2CFaABA7hM8nRcpw+FqKkHZPIjVSDE1FCYuSMWtwpmq9SQ9DuoyJ
	 5/zKbydPgg2dIdsIg/1mxV9YSiByJjchjGsn1Pwq6rcOpeAp7tZyq7QTT1U8Wr5WLz5z9
	 2uEfZoBPVpufcmI2bUt/XdSmnbWiaZznRR253fLJMl88V8ooFObVP/Z3BcCxZreT3Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392673;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=UThh684DHQywWTVICwj8nFiarPIzRXmCB/pvexaG9LQ=;
	b=dLqZTO5UV10Msnj9eOMFua8VbCyWMxZ4EcXA4yI+D7i7QqVt3zJibUf5HBwLwiAvAZsp
	 gx2O5Y1rhHJ1WbkdCo6j1h7yAfoOYH9WjZhz8Bnu8LrHPI7hMKxzP4KAtCRzJtrwdT1Cp
	 ddIHYLzFouRq/XNRZN2Czo/hxgcdxxRk4OlDllRUOK5Gc8KCphZcfjXWpDv68cgstbTeT
	 SgHQ/D5kEkH+1gSdNrzKlNrRwnPjzKM8yOyByD8qZjfo/ntBugK7IrJ0XOgihD6Y8DCDc
	 vGsmur4VD8Vow0orH/nMH+RvRqN2Aj8pM+DkuCjfFIDT9HSEyVl8WpZtrIeMo5bAJEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=X07Uioov;
	arc=none smtp.remote-ip=160.236.52.124
Received: from mail-m16023652124.xmail.ntesmail.com (mail-m16023652124.xmail.ntesmail.com [160.236.52.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E5FE606A31F;
	Wed, 16 Dec 2026 03:44:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E5FE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=X07Uioov
Received: from [172.16.12.90] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71178f279;
	Wed, 16 Dec 2026 11:44:19 +0800 (GMT+08:00)
Message-ID: <8c3175d2-6161-44ee-bf70-15544c8adaa6@rock-chips.com>
Date: Wed, 16 Dec 2026 11:44:17 +0800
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
Subject: Re: [PATCH 14/15] iommu: rockchip: Use a 32-bit DMA mask for RK3568
 v2 IOMMUs
To: MidG971 <midgy971@gmail.com>
Cc: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, Simon Xue <xxm@rock-chips.com>,
 tomeu@tomeuvizoso.net, heiko@sntech.de, ogabbay@kernel.org, joro@8bytes.org,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
References: <20261215104332.1959585-1-midgy971@gmail.com>
 <20261215104332.1959585-15-midgy971@gmail.com>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <20261215104332.1959585-15-midgy971@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa27cf373c103a7kunme649320c8dd830
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTE4ZVhhMQx1LSUxLS01IH1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQkxVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=X07UioovTzHpQY3FXaU2Wwdeo7NS/cUqXeQc1xmmzkGIZausxnqTji4ch93uYOancu2R8w8KD4VqkPPS8lhrH3y1xI7ExbvoiAyarxU2pHhXu/eCYIyks3n2Omvfbc7iV9yhYB36JHhVTl4oveTgfvvYa8Yfc3oqqAH3y7DFTzE=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=UThh684DHQywWTVICwj8nFiarPIzRXmCB/pvexaG9LQ=;
	h=date:mime-version:subject:message-id:from;

Hi,

On 12/15/2026 6:43 PM, MidG971 wrote:
> From: Midgy BALON <midgy971@gmail.com>
> 
> The RK3568 MMU page walkers are 32-bit AXI masters. With the generic
> v2 ops (40-bit DMA mask, no GFP_DMA32) the page table is allocated
> above 4 GiB on boards with more than 4 GiB of RAM and the walker cannot
> fetch the DTE, so the first translation faults (BUS_ERROR). Select
> 32-bit ops on RK3568 machines; RK3576/RK3588 keep the 40-bit v2 ops.
> 
> Signed-off-by: Midgy BALON <midgy971@gmail.com>
> ---
>  drivers/iommu/rockchip-iommu.c | 25 +++++++++++++++++++++++++
>  1 file changed, 25 insertions(+)
> 
> diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
> index 1fa3110b1..c967d4b64 100644
> --- a/drivers/iommu/rockchip-iommu.c
> +++ b/drivers/iommu/rockchip-iommu.c
> @@ -1214,6 +1214,9 @@ static const struct iommu_ops rk_iommu_ops = {
>  	}
>  };
>  
> +static struct rk_iommu_ops iommu_data_ops_v2;
> +static struct rk_iommu_ops iommu_data_ops_v2_rk3568;
> +
>  static int rk_iommu_probe(struct platform_device *pdev)
>  {
>  	struct device *dev = &pdev->dev;
> @@ -1233,6 +1236,13 @@ static int rk_iommu_probe(struct platform_device *pdev)
>  	iommu->num_mmu = 0;
>  
>  	iommu->rk_ops = of_device_get_match_data(dev);
> +
> +	/* The RK3568's MMU page walkers are 32-bit; keep their page tables
> +	 * below 4 GiB so the walker can fetch the DTE on >4 GiB boards. */
> +	if (iommu->rk_ops == &iommu_data_ops_v2 &&
> +	    of_machine_is_compatible("rockchip,rk3568"))
> +		iommu->rk_ops = &iommu_data_ops_v2_rk3568;
> +
>  	if (!iommu->rk_ops)
>  		return -ENOENT;
>  
> @@ -1370,6 +1380,21 @@ static struct rk_iommu_ops iommu_data_ops_v2 = {
>  	.gfp_flags = 0,
>  };
>  
> +/*
> + * RK3568 variant: the MMU page walkers are 32-bit AXI masters, so the
> + * page table itself must live below 4 GiB.  On boards with more than
> + * 4 GiB of RAM the generic v2 ops allocate the DTE above 4 GiB and the
> + * walker cannot fetch it, so the first translation faults (BUS_ERROR at
> + * the faulting IOVA).
> + */
> +static struct rk_iommu_ops iommu_data_ops_v2_rk3568 = {
> +	.pt_address = &rk_dte_pt_address_v2,
> +	.mk_dtentries = &rk_mk_dte_v2,
> +	.mk_ptentries = &rk_mk_pte_v2,
> +	.dma_bit_mask = DMA_BIT_MASK(32),
> +	.gfp_flags = GFP_DMA32,
> +};
> +

Simon told me that although the DTE is 32bit, you can still use a 40bit PA.

Perhaps he has a better way to help you handle this:

Cc: Simon Xue <xxm@rock-chips.com>

>  static const struct of_device_id rk_iommu_dt_ids[] = {
>  	{	.compatible = "rockchip,iommu",
>  		.data = &iommu_data_ops_v1,

-- 
Best, 
Chaoyi

