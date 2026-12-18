Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599629;
	b=WwDGF5pUdKM64EM5nj0otYy/C9R42xzuVK7T6jv6RbOR0MrrWiXAPV7srdVYOfBGpaIB
	 eK9SwivZenoiS0tolNF/a/yAw09nbbuP4hO8ugcya4BgT0EWJxM8w/y0L2/uPNN7Xgclq
	 9Z2cLjXq/Uf6XkqekzVnpXHaa1xwmwZhdfLnMbP6rkjQnkt0joDq6iWhPzs9cwEwFtFoy
	 HXIM8MgO2/x7IHfPc5nAYhVf9+Q/XZGjiSl/Xdz46YsKUQYxibs6/Enk/gtlpOuXcLdlC
	 l8P6srYSjFnnX3ks4UDs3PGIa9QL3quUMK1YgUZNGXX6esubr3GJFLfhUhtg7i3l32g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599629;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=4UVVuUmAh/ou0db1BkXHjGDb7cHpLNgfgbbuc2f5JAI=;
	b=u/kMtInqd/fHLRNCosKY+NvZEvYDgDrUBPZxoaeYOLPfMkRjajwWMjXUXX5vpOVhGMlg
	 0fnj6XaivtXTphcV5cE7z1Pwn190AlkcXrRxFP7gJfvZd+epDuBIOzt9+1YzJrdRRPT6i
	 vPjIXtyNOdvR6mCMORkaaiztLCQxldJMtD85hceyd9NZNkMeHFDYdB6XDrGH03wUiDr3q
	 9razqosgQ1kaE5w/cmWJJUXhexbt4phQQyh77S96bBK77K3lqQKvNl0gcTCeUTX4xNl+B
	 B0facxPj8Uo0G7ly5ZEpdkfzEFtJG1kYaZ4rJPklHmCPulr20ZMzf4hJZ/tL3Sa7E1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=L3mfSuzJ;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 61BC2606A333
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:13:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61BC2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=L3mfSuzJ
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id CB3F41476;
	Fri, 18 Dec 2026 05:13:44 -0800 (PST)
Received: from [10.57.34.167] (unknown [10.57.34.167])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id B41233F632;
	Fri, 18 Dec 2026 05:13:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797599627; bh=A2GzcOcvFd0NPwSrldseGFZkFyTgljTelH8dVBohlvY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=L3mfSuzJyFNXhPuFgNFSaDQ5SPnCm/owNR7OBGN4AR7WPqEqkDr5EQegYCxOkP7VY
	 srwJAs6L7/6h4ENEt0jXp2c85WA+7vmetphTxaVE1jhrgo9hLdWRb3v2M5hAMBlgoJ
	 AjsM2q9MjtSstkD5NyRA8+gT85YVvC9VZ9TwbpAg=
Message-ID: <1cd58bdd-88f1-4838-b78c-37972f8b5624@arm.com>
Date: Fri, 18 Dec 2026 13:13:44 +0000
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
Subject: Re: [PATCH] iommu/dma: honor lazy TLB invalidation in
 dma_iova_destroy()
To: Roman Stingler <roman.stingler@gmail.com>, Joerg Roedel
 <joro@8bytes.org>, iommu@lists.linux.dev
Cc: Will Deacon <will@kernel.org>, linux-kernel@vger.kernel.org
References: <20261217212441.12268-1-roman.stingler@gmail.com_quarantine>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <20261217212441.12268-1-roman.stingler@gmail.com_quarantine>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 2026-12-17 9:24 pm, Roman Stingler wrote:
> The dma_iova_state API always does a synchronous iommu_iotlb_sync() in
> dma_iova_unlink(), even when the domain is using DMA-FQ (lazy)
> invalidation.  Unlike __iommu_dma_unmap(), which sets
> iotlb_gather.queued from cookie->fq_domain and hands the range and its
> freelist to queue_iova(), the dma_iova_state path never reaches the
> flush queue.
> 
> Every dma_iova_destroy() on a DMA-FQ domain therefore still pays a
> synchronous TLBI.  On arm-smmu-v3 with a slow CMD_SYNC this is
> measurable: a 128 KiB NVMe read at QD1 spent ~170 us per I/O in the
> completion handler, in dma_iova_destroy() -> arm_smmu_iotlb_sync() ->
> arm_smmu_cmdq_issue_cmdlist(), limiting throughput to ~480 MiB/s while
> the same device reaches ~4.4 GiB/s once the invalidation is deferred.
> 
> Make dma_iova_destroy() use the same path as __iommu_dma_unmap() when
> the domain is DMA-FQ: set iotlb_gather.queued, skip the synchronous
> sync, and pass the gather into iommu_dma_free_iova() so queue_iova()
> defers the invalidation, the IOVA reuse and the freed page-table pages
> together.  Standalone dma_iova_unlink() stays synchronous because the
> IOVA remains owned by the caller and cannot be queued there.
> 
> Strict-mode behaviour is unchanged.
> 
> Tested on a Snapdragon X2 Elite laptop (arm-smmu-v3, PCIe Gen5 NVMe):
> 128 KiB QD1 read 478 -> 4352 MiB/s, clat median 194 -> 20 us, and a
> full kernel compile stays AER-clean in DMA-FQ mode.

This is already fixed by a0aa8306adbb ("iommu/dma: restore flush queue 
use in dma_iova_destroy()") in linux-next.

Thanks,
Robin.

> Signed-off-by: Roman Stingler <roman.stingler@gmail.com>
> ---
>   drivers/iommu/dma-iommu.c | 51 ++++++++++++++++++++++++++++++---------
>   1 file changed, 39 insertions(+), 12 deletions(-)
> 
> diff --git a/drivers/iommu/dma-iommu.c b/drivers/iommu/dma-iommu.c
> index 78742aeba932..c86d9e7dc79c 100644
> --- a/drivers/iommu/dma-iommu.c
> +++ b/drivers/iommu/dma-iommu.c
> @@ -1869,7 +1869,8 @@ EXPORT_SYMBOL_GPL(dma_iova_try_alloc);
>    * which unlinks all ranges and frees the IOVA space in a single efficient
>    * operation.
>    */
> -void dma_iova_free(struct device *dev, struct dma_iova_state *state)
> +static void __dma_iova_free(struct device *dev, struct dma_iova_state *state,
> +		struct iommu_iotlb_gather *gather)
>   {
>   	struct iommu_domain *domain = iommu_get_dma_domain(dev);
>   	struct iommu_dma_cookie *cookie = domain->iova_cookie;
> @@ -1878,7 +1879,12 @@ void dma_iova_free(struct device *dev, struct dma_iova_state *state)
>   	size_t size = dma_iova_size(state);
>   
>   	iommu_dma_free_iova(domain, state->addr - iova_start_pad,
> -			iova_align(iovad, size + iova_start_pad), NULL);
> +			iova_align(iovad, size + iova_start_pad), gather);
> +}
> +
> +void dma_iova_free(struct device *dev, struct dma_iova_state *state)
> +{
> +	__dma_iova_free(dev, state, NULL);
>   }
>   EXPORT_SYMBOL_GPL(dma_iova_free);
>   
> @@ -2108,16 +2114,16 @@ static void iommu_dma_iova_unlink_range_slow(struct device *dev,
>    *
>    * Unlink a range of IOVA space for the given IOVA state.
>    */
> -void dma_iova_unlink(struct device *dev, struct dma_iova_state *state,
> +static void __dma_iova_unlink(struct device *dev, struct dma_iova_state *state,
>   		size_t offset, size_t size, enum dma_data_direction dir,
> -		unsigned long attrs)
> +		unsigned long attrs, bool defer,
> +		struct iommu_iotlb_gather *iotlb_gather)
>   {
>   	struct iommu_domain *domain = iommu_get_dma_domain(dev);
>   	struct iommu_dma_cookie *cookie = domain->iova_cookie;
>   	struct iova_domain *iovad = &cookie->iovad;
>   	dma_addr_t addr = state->addr + offset;
>   	size_t iova_start_pad = iova_offset(iovad, addr);
> -	struct iommu_iotlb_gather iotlb_gather;
>   	size_t unmapped;
>   
>   	if ((state->__size & DMA_IOVA_USE_SWIOTLB) ||
> @@ -2125,14 +2131,27 @@ void dma_iova_unlink(struct device *dev, struct dma_iova_state *state,
>   	     !(attrs & (DMA_ATTR_SKIP_CPU_SYNC | DMA_ATTR_MMIO))))
>   		iommu_dma_iova_unlink_range_slow(dev, addr, size, dir, attrs);
>   
> -	iommu_iotlb_gather_init(&iotlb_gather);
> +	iommu_iotlb_gather_init(iotlb_gather);
> +	if (defer)
> +		iotlb_gather->queued = READ_ONCE(cookie->fq_domain);
>   
>   	size = iova_align(iovad, size + iova_start_pad);
>   	addr -= iova_start_pad;
> -	unmapped = iommu_unmap_fast(domain, addr, size, &iotlb_gather);
> +	unmapped = iommu_unmap_fast(domain, addr, size, iotlb_gather);
>   	WARN_ON(unmapped != size);
>   
> -	iommu_iotlb_sync(domain, &iotlb_gather);
> +	if (!iotlb_gather->queued)
> +		iommu_iotlb_sync(domain, iotlb_gather);
> +}
> +
> +void dma_iova_unlink(struct device *dev, struct dma_iova_state *state,
> +		size_t offset, size_t size, enum dma_data_direction dir,
> +		unsigned long attrs)
> +{
> +	struct iommu_iotlb_gather iotlb_gather;
> +
> +	__dma_iova_unlink(dev, state, offset, size, dir, attrs, false,
> +			  &iotlb_gather);
>   }
>   EXPORT_SYMBOL_GPL(dma_iova_unlink);
>   
> @@ -2152,14 +2171,22 @@ void dma_iova_destroy(struct device *dev, struct dma_iova_state *state,
>   		size_t mapped_len, enum dma_data_direction dir,
>   		unsigned long attrs)
>   {
> +	struct iommu_iotlb_gather iotlb_gather;
> +
>   	if (mapped_len)
> -		dma_iova_unlink(dev, state, 0, mapped_len, dir, attrs);
> +		__dma_iova_unlink(dev, state, 0, mapped_len, dir, attrs, true,
> +				  &iotlb_gather);
> +	else
> +		iommu_iotlb_gather_init(&iotlb_gather);
>   
>   	/*
> -	 * We can be here if the first call to dma_iova_link() failed and
> -	 * there is nothing to unlink, so let's be more clear.
> +	 * With DMA-FQ (lazy) invalidation the unmapped range, the freed page
> +	 * table pages in @iotlb_gather.freelist and the IOVA range itself are
> +	 * handed to the flush queue, so none of them can be reused before the
> +	 * deferred invalidation is flushed.  In strict mode @queued is false
> +	 * and the IOVA is freed immediately.
>   	 */
> -	dma_iova_free(dev, state);
> +	__dma_iova_free(dev, state, &iotlb_gather);
>   }
>   EXPORT_SYMBOL_GPL(dma_iova_destroy);
>   

