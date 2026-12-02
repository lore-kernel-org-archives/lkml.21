Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796194879;
	b=sY2gqWW8zUBcwfVgLTJqS+KEMzIVs6DvbJg3Zgkrta0WJY5gkQ1KbIodP+ghNjCZCvMn
	 WZrNzsRiMOpGl2o+uxO5zchBnYeL/00fRoXvqFCiO+mfnfTo0/1PI71UX545dZ7rN/ak5
	 k0Yl/qos16Avsbn3eyDiU1pwowl50ZY70vsrOQxbgTHMDrTcdMIM5tlnuObpB6oQ1jaas
	 OwcnPybwCPgFv6fmZnNLJNUm45Oi/zpgRCArodrGwsJp3+4reFWiapFaPJclhzuEs+s6h
	 e5RZAtJMxowCghL6x59aSoGZ06j3226U/22zwsAFOFMbYZkxwG+gwpbAZh5vhJ62ESw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796194879;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=P0rxjLAuGCiDsgOrmWP9NcIBUyI3RVHMQOcySVefzF4=;
	b=BsKMYYhY+uI5cvyj68kFhtKSCRvCWs1nArpBazJP6GBO70jLJHIlhlGgfmpP8tbia5q0
	 UuHGJ6bYGcRoBMNcXaQV85yqTQQePDOVpohkZQPctKowI2IiaCiB8rnoFg6fdA2iHF/tU
	 Veq1/ID9MLzKKuiCwNNo+WpWCM/RlQzrhqhDUROhh8dmWdEKamEqq54pGpXnE+udjs47Y
	 NCCXQuTBoeu+n9wcdv6NlcmRshkkA27Hnw4JIJEEq+RoB+HMdtWiPRgcpes0gwuMarqgl
	 9kUewzvj41MHuUD8ZtXNAM6sM0nDCAAF1rvR1R0JS3mjb9hFdrEfOhQk84GgDuusqsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=6uXUW6hk;
	arc=none smtp.remote-ip=113.46.200.218
Received: from canpmsgout03.his.huawei.com (canpmsgout03.his.huawei.com [113.46.200.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85905606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 07:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85905606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=6uXUW6hk
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=P0rxjLAuGCiDsgOrmWP9NcIBUyI3RVHMQOcySVefzF4=;
	b=6uXUW6hk0w89endp38EAs1Ebgk9AiNiHKWY4tmBKat/sYPHF+OusvWjz0Pk+LXqPWLhsG7Ip2
	EH7e8GYbxoB40dLKGjYtwNIlZiYkWtrcz0Y4o50muunWjMC4TE5wsbmhmA72Ah6IU/iYSp6l+Ch
	LL/Cf7ozSD6LIrCzPNmYQ0s=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jfTCZ63XdzpTTR;
	Wed,  2 Dec 2026 14:59:54 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 751CD40561;
	Wed,  2 Dec 2026 15:01:09 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 2 Dec
 2026 15:01:08 +0800
Message-ID: <f8e01142-fd3a-4867-b95d-382b8fa3ba46@huawei.com>
Date: Wed, 2 Dec 2026 15:01:08 +0800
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
Subject: Re: [PATCH v4] irqchip/gic-v3-its: Size the collection table for
 nr_cpu_ids
To: <maz@kernel.org>, <tglx@kernel.org>, <radu@rendec.net>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<zenghui.yu@linux.dev>
References: <20261119075405.774417-1-ruanjinjie@huawei.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <20261119075405.774417-1-ruanjinjie@huawei.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemk200008.china.huawei.com (7.202.194.74)



在 2026/11/19 15:54, Jinjie Ruan 写道:
> The collection table is currently sized at a single ITS page size,
> while the driver allocates one collection per CPU indexed by logical
> CPU number. On systems with more CPUs than fit in a single page, no LPI
> can be routed to the excess CPUs and the system grinds to a halt.
> 
> Change the allocation policy to size the collection table for nr_cpu_ids
> entries and allow two-level tables, matching the device and VCPU tables.
> 
> Because Level-2 tables of an indirect table are normally allocated on
> demand and nothing calls its_alloc_table_entry() for collections,
> populate all Level-2 tables upfront in its_alloc_collections() while
> sleepable allocations are still permitted, and free them in
> its_free_tables().
> 
> Suggested-by: Marc Zyngier <maz@kernel.org>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> ---
> v4:
> - Size the table from nr_cpu_ids, not num_possible_cpus().
> - Populate the Level-2 tables of an indirect collection table, and
>   free them alongside the Level-1 one.
> - Link to v3: https://lore.kernel.org/all/20261118025106.623070-1-ruanjinjie@huawei.com/

Hi, Marc,

Any new suggestions or ideas?

Thanks,
Jinjie


> v3:
> - Bail out on a BASER type the architecture does not define.
> - Add Suggested-by.
> - Link to v2: https://lore.kernel.org/all/20261117123116.591621-1-ruanjinjie@huawei.com/
> v2:
> - Cleanup the similar calls of its_parse_indirect_baser() (Marc).
> - Simplfy the commit message (Marc).
> - Drop fix tag and comment (Marc).
> - Link to v1: https://lore.kernel.org/all/20261116022330.273840-1-ruanjinjie@huawei.com/
> ---
>  drivers/irqchip/irq-gic-v3-its.c   | 74 ++++++++++++++++++++++++------
>  include/linux/irqchip/arm-gic-v3.h |  2 +
>  2 files changed, 63 insertions(+), 13 deletions(-)
> 
> diff --git a/drivers/irqchip/irq-gic-v3-its.c b/drivers/irqchip/irq-gic-v3-its.c
> index c952c069f937..50308af8936f 100644
> --- a/drivers/irqchip/irq-gic-v3-its.c
> +++ b/drivers/irqchip/irq-gic-v3-its.c
> @@ -67,6 +67,9 @@ static u32 lpi_id_bits;
>  
>  static u8 __ro_after_init lpi_prop_prio;
>  static struct its_node *find_4_1_its(void);
> +static struct its_baser *its_get_baser(struct its_node *its, u32 type);
> +static bool its_alloc_table_entry(struct its_node *its,
> +				  struct its_baser *baser, u32 id);
>  
>  /*
>   * Collection structure - just an ID, and a redistributor address to
> @@ -2601,16 +2604,43 @@ static struct its_node *find_sibling_its(struct its_node *cur_its)
>  	return NULL;
>  }
>  
> +static void its_free_l1_entries(struct its_baser *baser)
> +{
> +	__le64 *table = baser->base;
> +	u32 i, nr_entries;
> +
> +	if (!(baser->val & GITS_BASER_INDIRECT))
> +		return;
> +
> +	nr_entries = PAGE_ORDER_TO_SIZE(baser->order) / GITS_LVL1_ENTRY_SIZE;
> +
> +	for (i = 0; i < nr_entries; i++) {
> +		u64 entry = le64_to_cpu(table[i]);
> +
> +		if (entry & GITS_LVL1_ENTRY_VALID)
> +			its_free_pages(phys_to_virt(entry & GITS_LVL1_ENTRY_ADDR),
> +				       get_order(baser->psz));
> +		table[i] = 0;
> +	}
> +}
> +
>  static void its_free_tables(struct its_node *its)
>  {
>  	int i;
>  
>  	for (i = 0; i < GITS_BASER_NR_REGS; i++) {
> -		if (its->tables[i].base) {
> -			if (!its->tables[i].shared)
> -				its_free_pages(its->tables[i].base, its->tables[i].order);
> -			its->tables[i].base = NULL;
> +		struct its_baser *baser = &its->tables[i];
> +		u64 type = GITS_BASER_TYPE(baser->val);
> +
> +		if (!baser->base)
> +			continue;
> +
> +		if (!baser->shared) {
> +			if (type == GITS_BASER_TYPE_COLLECTION)
> +				its_free_l1_entries(baser);
> +			its_free_pages(baser->base, baser->order);
>  		}
> +		baser->base = NULL;
>  	}
>  }
>  
> @@ -2682,7 +2712,7 @@ static int its_alloc_tables(struct its_node *its)
>  		u64 val = its_read_baser(its, baser);
>  		u64 type = GITS_BASER_TYPE(val);
>  		bool indirect = false;
> -		u32 order;
> +		u32 order, nr_ids;
>  
>  		if (type == GITS_BASER_TYPE_NONE)
>  			continue;
> @@ -2696,8 +2726,7 @@ static int its_alloc_tables(struct its_node *its)
>  
>  		switch (type) {
>  		case GITS_BASER_TYPE_DEVICE:
> -			indirect = its_parse_indirect_baser(its, baser, &order,
> -							    device_ids(its));
> +			nr_ids = device_ids(its);
>  			break;
>  
>  		case GITS_BASER_TYPE_VCPU:
> @@ -2713,11 +2742,21 @@ static int its_alloc_tables(struct its_node *its)
>  				}
>  			}
>  
> -			indirect = its_parse_indirect_baser(its, baser, &order,
> -							    ITS_MAX_VPEID_BITS);
> +			nr_ids = ITS_MAX_VPEID_BITS;
>  			break;
> +
> +		case GITS_BASER_TYPE_COLLECTION:
> +			nr_ids = order_base_2(nr_cpu_ids);
> +			break;
> +
> +		default:
> +			pr_err("ITS@%pa: BASER%d has invalid type 0x%llx\n",
> +			       &its->phys_base, i, type);
> +			its_free_tables(its);
> +			return -ENXIO;
>  		}
>  
> +		indirect = its_parse_indirect_baser(its, baser, &order, nr_ids);
>  		err = its_setup_baser(its, baser, cache, shr, order, indirect);
>  		if (err < 0) {
>  			its_free_tables(its);
> @@ -2885,7 +2924,7 @@ static bool allocate_vpe_l2_table(int cpu, u32 id)
>  		if (!(val & GICR_VPROPBASER_SHAREABILITY_MASK))
>  			gic_flush_dcache_to_poc(page_address(page), psz);
>  
> -		table[idx] = cpu_to_le64(page_to_phys(page) | GITS_BASER_VALID);
> +		table[idx] = cpu_to_le64(page_to_phys(page) | GITS_LVL1_ENTRY_VALID);
>  
>  		/* Flush Lvl1 entry to PoC if hw doesn't support coherency */
>  		if (!(val & GICR_VPROPBASER_SHAREABILITY_MASK))
> @@ -3025,6 +3064,7 @@ static int allocate_vpe_l1_table(void)
>  
>  static int its_alloc_collections(struct its_node *its)
>  {
> +	struct its_baser *baser;
>  	int i;
>  
>  	its->collections = kzalloc_objs(*its->collections, nr_cpu_ids);
> @@ -3034,6 +3074,15 @@ static int its_alloc_collections(struct its_node *its)
>  	for (i = 0; i < nr_cpu_ids; i++)
>  		its->collections[i].target_address = ~0ULL;
>  
> +	baser = its_get_baser(its, GITS_BASER_TYPE_COLLECTION);
> +	if (!baser || !(baser->val & GITS_BASER_INDIRECT))
> +		return 0;
> +
> +	for (i = 0; i < nr_cpu_ids; i++) {
> +		if (!its_alloc_table_entry(its, baser, i))
> +			return -ENOMEM;
> +	}
> +
>  	return 0;
>  }
>  
> @@ -3395,7 +3444,7 @@ static bool its_alloc_table_entry(struct its_node *its,
>  		if (!(baser->val & GITS_BASER_SHAREABILITY_MASK))
>  			gic_flush_dcache_to_poc(page_address(page), baser->psz);
>  
> -		table[idx] = cpu_to_le64(page_to_phys(page) | GITS_BASER_VALID);
> +		table[idx] = cpu_to_le64(page_to_phys(page) | GITS_LVL1_ENTRY_VALID);
>  
>  		/* Flush Lvl1 entry to PoC if hw doesn't support coherency */
>  		if (!(baser->val & GITS_BASER_SHAREABILITY_MASK))
> @@ -5305,7 +5354,7 @@ static int __init its_probe_one(struct its_node *its)
>  
>  	err = its_alloc_collections(its);
>  	if (err)
> -		goto out_free_tables;
> +		goto out_free_collection;
>  
>  	baser = (virt_to_phys(its->cmd_base)	|
>  		 GITS_CBASER_RaWaWb		|
> @@ -5356,7 +5405,6 @@ static int __init its_probe_one(struct its_node *its)
>  
>  out_free_collection:
>  	kfree(its->collections);
> -out_free_tables:
>  	its_free_tables(its);
>  out_free_cmd:
>  	its_free_pages(its->cmd_base, get_order(ITS_CMD_QUEUE_SZ));
> diff --git a/include/linux/irqchip/arm-gic-v3.h b/include/linux/irqchip/arm-gic-v3.h
> index ea5fd2374ebe..9792d2052d6d 100644
> --- a/include/linux/irqchip/arm-gic-v3.h
> +++ b/include/linux/irqchip/arm-gic-v3.h
> @@ -493,6 +493,8 @@
>  #define GITS_BASER_TYPE_RESERVED7	7
>  
>  #define GITS_LVL1_ENTRY_SIZE           (8UL)
> +#define GITS_LVL1_ENTRY_VALID          (1ULL << 63)
> +#define GITS_LVL1_ENTRY_ADDR           GENMASK_ULL(51, 12)
>  
>  /*
>   * ITS commands

