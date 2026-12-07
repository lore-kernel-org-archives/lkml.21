Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608043;
	b=BCtZqN37rmQw1o8OMAjjR6a+QjHC/iaKb9lciYPJA2TjIbQJtxc8CJ5ND0aEQBlHJRci
	 n0jadViYidxcpJRBB26uxtilhdSp+k2S9Ga4RLsJze8zXrA6/jK8xIPo/4Sdb4g47nfNY
	 P22UEOfWIwPUK59W7juiyzIVx/UdMyefWBelxkdxMYwUymE16OdxVMmbcCTl8+Bkkciac
	 UrRpi4kjlkal54SI6YGCRF5/i+hiU7TwXqYyOzUr+bdsmqldN8OrFmZVgZZbNWN9G3+62
	 CenBuLYXLrihq4OtDuxf/5C4dBriAtdEeMhL1XXLZeBbZK2+0N/eVChQFOCbnwC8wGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608043;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=V3tuIeXPO5TOpTtejCyz4AuvjK82T+t3XZBYDzYeEvY=;
	b=uWhMthj1eo9RYn+tTgJDo6AZkrMutz2CQQCre8PL2NdXOc6gKj1nZct9pMSNTBOKv77A
	 sl4uliK6+bEiu4dlkIm7gB4RrlxTiUqYWUJ1ZokXzao5LbcXHtEGhfYfDVaC70q6qqfuu
	 yR1VXViK+phb/uphf3E7bK1ZfaXFewhVdZs6WOAwUhf0MC4F+a0Jfb6qtBfiUfo2srOUA
	 R7fOUWo1PZAIaigkKAfc52TG2BCtXdZXcXmzLfnQ5ByRleqJEL5m8eH8sJKJcpJrG/WoZ
	 zQjWHTMbVPinSJQocaOZlvF1EojCjKYD/kN9TBfMriKrMIED4/gP0izKOS9YR7V/M2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b="0G0/H8NP";
	arc=none smtp.remote-ip=113.46.200.220
Received: from canpmsgout05.his.huawei.com (canpmsgout05.his.huawei.com [113.46.200.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95B83606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 01:47:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95B83606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=0G0/H8NP
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=V3tuIeXPO5TOpTtejCyz4AuvjK82T+t3XZBYDzYeEvY=;
	b=0G0/H8NPpIr6bYmpxOymh79P2++KhoA7OUMijx2LpYtW+4Cccd8ikIynUP+/gMG5TGupZOPIx
	CG48FtO/JMl4VrpXb0ImZ7fJHFKu8ntWglhBSk04BnXR1q66BWHVAUkkn60vswtNq3+iGEytMCK
	PV1nh4AeIYEjZBFNQJxcBhA=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jjQ1d6dlXz12LD2;
	Mon,  7 Dec 2026 09:46:29 +0800 (CST)
Received: from kwepemk300003.china.huawei.com (unknown [7.202.195.93])
	by mail.maildlp.com (Postfix) with ESMTPS id 4AC5E4057F;
	Mon,  7 Dec 2026 09:47:11 +0800 (CST)
Received: from [10.174.177.243] (10.174.177.243) by
 kwepemk300003.china.huawei.com (7.202.195.93) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 09:47:10 +0800
Message-ID: <bc41f99b-b52f-4ce9-9448-32cfb320abd5@huawei.com>
Date: Mon, 7 Dec 2026 09:47:08 +0800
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
Subject: Re: [PATCH v4 06/18] hugetlb: Optimize bootmem folios that were not
 pre-HVOed
To: James Houghton <jthoughton@google.com>, Will Deacon <will@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>, Muchun Song
	<muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, Andrew Morton
	<akpm@linux-foundation.org>
CC: Nikos Nikoleris <nikos.nikoleris@arm.com>, Linu Cherian
	<linu.cherian@arm.com>, Mark Rutland <mark.rutland@arm.com>, David
 Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, Nanyong
 Sun <sunnanyong@huawei.com>, Yu Zhao <yuzhao@google.com>, Frank van der
 Linden <fvdl@google.com>, David Rientjes <rientjes@google.com>,
	<linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-mm@kvack.org>
References: <20261201150801.2239894-1-jthoughton@google.com>
 <20261201150801.2239894-7-jthoughton@google.com>
Content-Language: en-US
From: Kefeng Wang <wangkefeng.wang@huawei.com>
In-Reply-To: <20261201150801.2239894-7-jthoughton@google.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 kwepemk300003.china.huawei.com (7.202.195.93)



On 12/1/2026 11:07 PM, James Houghton wrote:
> Boot-time gigantic folios are expected to be pre-HVOed through the
> section-based vmemmap optimization, so the bulk optimization pass for
> bootmem folios was dropped.
> 
> However, arch_supports_vmemmap_remap() may not yet
> return true when bootmem folios are allocated (e.g. on arm64, where
> support depends on a system-wide CPU capability), while it does return
> true by the time the bootmem folios are gathered. Such architectures
> disable the section-based vmemmap optimization in their vmemmap
> population path (see section_vmemmap_optimization_disable()), so the
> folios are not pre-HVOed and would never be optimized.
> 
> Optimize such folios when gathering bootmem folios. Their tail struct
> pages have all been initialized by memmap_init_compound_page(),
> as they were not pre-HVOed. Pre-HVOed folios are skipped by
> vmemmap_should_optimize_folio().
> 
> Also restore the early return in hugetlb_vmemmap_optimize_folios() when
> no folio needs to be optimized, so that systems where all bootmem
> folios were optimized through the section-based optimization (or where
> HVO is disabled) do not take vmemmap_remap_rwsem for write and flush the
> TLB twice for nothing.
> 
> Signed-off-by: James Houghton <jthoughton@google.com>
> ---
>   mm/hugetlb.c         |  7 +++++++
>   mm/hugetlb_vmemmap.c | 15 ++++++++++++++-
>   2 files changed, 21 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/hugetlb.c b/mm/hugetlb.c
> index 6a4af46ddded..54c1dd955a29 100644
> --- a/mm/hugetlb.c
> +++ b/mm/hugetlb.c
> @@ -3364,6 +3364,13 @@ static void __init prep_and_add_bootmem_folios(struct hstate *h,
>   	unsigned long flags;
>   	struct folio *folio, *tmp_f;
>   
> +	/*
> +	 * Some architectures do not support section-based vmemmap optimization,
> +	 * so their bootmem folios should be optimized here with folio-based
> +	 * optimization.
> +	 */
> +	hugetlb_vmemmap_optimize_folios(h, folio_list);

This could lead to NULL pointer dereference of hstate if folio_list is
empty, eg, without hugepages= or can't alloc bootmem huge page on some
node.

diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 08e278c398b3..acd82aa7a702 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -639,10 +639,10 @@ void hugetlb_vmemmap_optimize_folios(struct hstate 
*h, struct list_head *folio_l
         if (!READ_ONCE(vmemmap_optimize_enabled))
                 return;

-       if (!hugetlb_vmemmap_optimizable(h))
+       if (list_empty(folio_list))
                 return;

-       if (list_empty(folio_list))
+       if (!hugetlb_vmemmap_optimizable(h))
                 return;

         down_write(&vmemmap_remap_rwsem);




> +
>   	list_for_each_entry_safe(folio, tmp_f, folio_list, lru) {
>   		/* Subdivide locks to achieve better parallel performance */
>   		spin_lock_irqsave(&hugetlb_lock, flags);
> diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
> index 8ec80f450123..df145776aa6b 100644
> --- a/mm/hugetlb_vmemmap.c
> +++ b/mm/hugetlb_vmemmap.c
> @@ -610,6 +610,7 @@ static int hugetlb_vmemmap_pteify_folio(const struct hstate *h, struct folio *fo
>   void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list_head *folio_list)
>   {
>   	struct folio *folio;
> +	unsigned long nr_to_optimize = 0;
>   	LIST_HEAD(vmemmap_pages);
>   	unsigned long flags = VMEMMAP_DEFER_TLB_FLUSH;
>   
> @@ -618,7 +619,14 @@ void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list_head *folio_l
>   
>   	down_write(&vmemmap_remap_rwsem);
>   	list_for_each_entry(folio, folio_list, lru) {
> -		int ret = hugetlb_vmemmap_pteify_folio(h, folio, flags);
> +		int ret;
> +
> +		if (!vmemmap_should_optimize_folio(h, folio))
> +			continue;
> +
> +		nr_to_optimize++;
> +
> +		ret = hugetlb_vmemmap_pteify_folio(h, folio, flags);
>   
>   		/*
>   		 * Splitting the PMD requires allocating a page, thus let's fail
> @@ -630,6 +638,11 @@ void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list_head *folio_l
>   			break;
>   	}
>   
> +	if (!nr_to_optimize) {
> +		up_write(&vmemmap_remap_rwsem);
> +		return;
> +	}
> +
>   	flush_tlb_all();
>   	downgrade_write(&vmemmap_remap_rwsem);
>   

