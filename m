Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031151;
	b=Ap0Rykh/U7YTA2t5z/I7/h6Ec5RpubyqoE8HTjihn36WiIjoft6kMN1h809IaAlinNxr
	 9o/rrC5G3SdRL6wv+VLgscJ3w/DpfKjD9zyjSvc5Tlc28/TL3uL3XAD4IPTpA73324QR+
	 x36OXEZZBCbFgpQlbS+AvLDZbX9G1SIaD/YffhrXpCjZcarEF3aNSBagRIy2quWLmhItJ
	 BQMggGh4tTs2oE6LBYDijIKybqEeheLxRUpMRfAeyLgrpH8Dtd5ZuSk73bHTbSbRL4y4R
	 g8zoWjfy3vn9vqDNFLrUGp+zbkYralEF6Adp0BRqplOcjgM2BkvGoXVz661NwiNvrBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031151;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=o0BRrbRWVZjqOu8KQ6WNvXlQ9Evbf/qSSN3E1raowfg=;
	b=PEpcdc4JmlIFc1UkBHSfNZUvxtyCPtG8LL4AuITCnXB06vGCNmJiUZsaEhro2PasPzMF
	 cFX/4QVanvzA1GsdERlbYiT9eS6nF6nCRg+Sl9vj2NnbFQznxTUD6XalNw5QthoTteznF
	 hOjIE4V9HPpsoiP7VsVySGEZD50G1LStl/XOMnMY0OhDi4fF9kEbBzElKnY1zGe15yjhf
	 qtZG8alftIzRkb9xFmj5U2W+TRO4UMZ0hn0UFyPLp9s+whieXAIe2oQYVHNfVoO3/KB5+
	 8CH7UnJHVpST8hxznm47Cx/kI70/4/DSkn9tgBG2wXVmmkHmP4saq4pvQ2Sj5VbCoRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=IckulyHy;
	arc=none smtp.remote-ip=113.46.200.221
Received: from canpmsgout06.his.huawei.com (canpmsgout06.his.huawei.com [113.46.200.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34D4A606A68C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:32:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34D4A606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=IckulyHy
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=o0BRrbRWVZjqOu8KQ6WNvXlQ9Evbf/qSSN3E1raowfg=;
	b=IckulyHyXPKbQHjjWQIOii9KA0Q3EYmq8/xpABwkErfWyNx8eL9kbJlC905PyIFjE/U4b64vk
	ifKUXsUCvK2hGf5GI9ojxCz4Fwo0i8YhIwqOjiOfsXXfNtAvTc20a0JIlIAeE87gf5yZS/Njjgr
	NG/fncDy7CNE2LyBXI4krQQ=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jdJgt4GPwzRhVF;
	Mon, 30 Nov 2026 17:31:54 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 3E7B140590;
	Mon, 30 Nov 2026 17:32:16 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 17:32:15 +0800
Message-ID: <0ea1c7d3-d461-4b20-8f00-cb4b133ce3a6@huawei.com>
Date: Mon, 30 Nov 2026 17:32:15 +0800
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
Subject: Re: [PATCH v4] arm_mpam: resctrl: Use the domain's counter ID
To: <james.morse@arm.com>, <ben.horgan@arm.com>, <reinette.chatre@intel.com>,
	<fenghuay@nvidia.com>, <jic23@kernel.org>, <will@kernel.org>,
	<tan.shaopeng@jp.fujitsu.com>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>
References: <20261124074552.1701376-1-ruanjinjie@huawei.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <20261124074552.1701376-1-ruanjinjie@huawei.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemk200008.china.huawei.com (7.202.194.74)



在 2026/11/24 15:45, Jinjie Ruan 写道:
> resctrl assigns MBM counters per domain: mbm_L3_assignments takes a
> domain ID, a group can have a counter in one domain and none in
> another, and resctrl_arch_cntr_read() and resctrl_arch_reset_cntr()
> are given the counter to use.
> 
> The driver ignores that counter and looks the monitor up in
> mbwu_idx_to_mon[], indexed by CLOSID and RMID.
> resctrl_arch_config_cntr() fills that array without looking at the
> domain, so each group has one monitor for the whole resource.
> Whichever assignment is written last selects the monitor the group
> reads in every domain.
> 
> For example, with the counter ID each group uses for mbm_total_bytes
> on each domain and "_" for none:
> 
>                                 domain 0         domain 1
>   mount, mkdir g1               default=0 g1=1   default=0 g1=1
>   unassign both on domain 1     default=0 g1=1   default=_ g1=_
>   assign g1 on domain 1         default=0 g1=1   default=_ g1=0
> 
> g1 is assigned the lowest free counter on domain 1, counter 0. That
> assignment is the last one written for g1, so it selects the monitor
> g1 reads in every domain. On domain 0, g1 uses counter 1, but reads
> the monitor of counter 0:
> 
>                       counter whose monitor is read on domain 0
>                       default      g1
>   expected            0            1
>   actual              0            0
> 
> That is the default group's monitor.
> 
> Translate the counter ID with assigned_counters[], which maps a counter
> ID to a monitor of the class and is valid in every domain.
> 
> mbwu_idx_to_mon[] is left alone: resctrl_arch_config_cntr() still fills
> it, but the read and reset paths no longer consult it, and a future
> default mbm_assign_mode may use the array, so removing it can be
> considered separately. Unassigning a counter now resets its monitor,
> where before the lookup made the reset a no-op; the monitor is reset
> again when the counter is next assigned.
> 
> Fixes: a5ff6ef2d73e ("arm_mpam: resctrl: Add resctrl_arch_cntr_read() & resctrl_arch_reset_cntr()")
> Suggested-by: Ben Horgan <ben.horgan@arm.com>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> Cc: <stable@vger.kernel.org>
> ---
> v4:
> - Rename: mon_for_cntr() -> mon_idx_from_cntr_id(), and drop the comment. (Ben)
> - Add is_cntr parameter to make read_mon_cdp_safe() and
>   reset_mon_cdp_safe() the same pattern. (Ben)
> - v3: https://lore.kernel.org/all/20261118125417.671859-1-ruanjinjie@huawei.com/

Hi Ben

Is this version what you were expecting?

It seems that many new feature implementations depend on this patch. Can
this fix be merged into this version or some fix branch?

Thanks,
Jinjie

> v3:
> - Keep mbwu_idx_to_mon[] and remove the cleanup. (Ben)
> - Split out as a mpam seperate patch.
> - Remove unnessary stable version.
> - v2: https://lore.kernel.org/all/20261113083506.4129060-2-ruanjinjie@huawei.com/
> ---
>  drivers/resctrl/mpam_resctrl.c | 49 ++++++++++++++++++++++++++--------
>  1 file changed, 38 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
> index 8e9d5c68c2c1..a81adb1b1bfc 100644
> --- a/drivers/resctrl/mpam_resctrl.c
> +++ b/drivers/resctrl/mpam_resctrl.c
> @@ -463,6 +463,14 @@ void resctrl_arch_mon_ctx_free(struct rdt_resource *r,
>  	resctrl_arch_mon_ctx_free_no_wait(evtid, mon_idx);
>  }
>  
> +static int mon_idx_from_cntr_id(struct mpam_resctrl_mon *mon, int cntr_id,
> +			enum resctrl_conf_type cdp_type)
> +{
> +	u32 idx = resctrl_get_config_index(cntr_id, cdp_type);
> +
> +	return mon->assigned_counters[idx];
> +}
> +
>  static int __read_mon(struct mpam_resctrl_mon *mon, struct mpam_component *mon_comp,
>  		      enum mpam_device_features mon_type,
>  		      int mon_idx,
> @@ -500,19 +508,25 @@ static int __read_mon(struct mpam_resctrl_mon *mon, struct mpam_component *mon_c
>  }
>  
>  static int read_mon_cdp_safe(struct mpam_resctrl_mon *mon, struct mpam_component *mon_comp,
> -			     enum mpam_device_features mon_type,
> +			     enum mpam_device_features mon_type, bool is_cntr,
>  			     int mon_idx, u32 closid, u32 rmid, u64 *val)
>  {
>  	if (cdp_enabled) {
> +		int code_idx = mon_idx, data_idx = mon_idx;
>  		u64 code_val = 0, data_val = 0;
>  		int err;
>  
> -		err = __read_mon(mon, mon_comp, mon_type, mon_idx,
> +		if (is_cntr) {
> +			code_idx = mon_idx_from_cntr_id(mon, mon_idx, CDP_CODE);
> +			data_idx = mon_idx_from_cntr_id(mon, mon_idx, CDP_DATA);
> +		}
> +
> +		err = __read_mon(mon, mon_comp, mon_type, code_idx,
>  				 CDP_CODE, closid, rmid, &code_val);
>  		if (err)
>  			return err;
>  
> -		err = __read_mon(mon, mon_comp, mon_type, mon_idx,
> +		err = __read_mon(mon, mon_comp, mon_type, data_idx,
>  				 CDP_DATA, closid, rmid, &data_val);
>  		if (err)
>  			return err;
> @@ -521,6 +535,9 @@ static int read_mon_cdp_safe(struct mpam_resctrl_mon *mon, struct mpam_component
>  		return 0;
>  	}
>  
> +	if (is_cntr)
> +		mon_idx = mon_idx_from_cntr_id(mon, mon_idx, CDP_NONE);
> +
>  	return __read_mon(mon, mon_comp, mon_type, mon_idx,
>  			  CDP_NONE, closid, rmid, val);
>  }
> @@ -552,13 +569,13 @@ int resctrl_arch_rmid_read(struct rdt_resource *r, struct rdt_domain_hdr *hdr,
>  
>  	mon_type = mpam_feat_msmon_csu;
>  
> -	return read_mon_cdp_safe(mon, mon_comp, mon_type, mon_idx,
> +	return read_mon_cdp_safe(mon, mon_comp, mon_type, false, mon_idx,
>  				 closid, rmid, val);
>  }
>  
>  /* MBWU counters when in ABMC mode */
>  int resctrl_arch_cntr_read(struct rdt_resource *r, struct rdt_l3_mon_domain *d,
> -			   u32 closid, u32 rmid, int mon_idx,
> +			   u32 closid, u32 rmid, int cntr_id,
>  			   enum resctrl_event_id eventid, u64 *val)
>  {
>  	struct mpam_resctrl_mon *mon = &mpam_resctrl_counters[eventid];
> @@ -574,8 +591,8 @@ int resctrl_arch_cntr_read(struct rdt_resource *r, struct rdt_l3_mon_domain *d,
>  	l3_dom = container_of(d, struct mpam_resctrl_dom, resctrl_mon_dom);
>  	mon_comp = l3_dom->mon_comp[eventid];
>  
> -	return read_mon_cdp_safe(mon, mon_comp, mpam_feat_msmon_mbwu,
> -				 USE_PRE_ALLOCATED, closid, rmid, val);
> +	return read_mon_cdp_safe(mon, mon_comp, mpam_feat_msmon_mbwu, true,
> +				 cntr_id, closid, rmid, val);
>  }
>  
>  static void __reset_mon(struct mpam_resctrl_mon *mon, struct mpam_component *mon_comp,
> @@ -603,12 +620,22 @@ static void __reset_mon(struct mpam_resctrl_mon *mon, struct mpam_component *mon
>  }
>  
>  static void reset_mon_cdp_safe(struct mpam_resctrl_mon *mon, struct mpam_component *mon_comp,
> -			       int mon_idx, u32 closid, u32 rmid)
> +			       bool is_cntr, int mon_idx, u32 closid, u32 rmid)
>  {
>  	if (cdp_enabled) {
> -		__reset_mon(mon, mon_comp, mon_idx, CDP_CODE, closid, rmid);
> -		__reset_mon(mon, mon_comp, mon_idx, CDP_DATA, closid, rmid);
> +		int code_idx = mon_idx, data_idx = mon_idx;
> +
> +		if (is_cntr) {
> +			code_idx = mon_idx_from_cntr_id(mon, mon_idx, CDP_CODE);
> +			data_idx = mon_idx_from_cntr_id(mon, mon_idx, CDP_DATA);
> +		}
> +
> +		__reset_mon(mon, mon_comp, code_idx, CDP_CODE, closid, rmid);
> +		__reset_mon(mon, mon_comp, data_idx, CDP_DATA, closid, rmid);
>  	} else {
> +		if (is_cntr)
> +			mon_idx = mon_idx_from_cntr_id(mon, mon_idx, CDP_NONE);
> +
>  		__reset_mon(mon, mon_comp, mon_idx, CDP_NONE, closid, rmid);
>  	}
>  }
> @@ -631,7 +658,7 @@ void resctrl_arch_reset_cntr(struct rdt_resource *r, struct rdt_l3_mon_domain *d
>  	l3_dom = container_of(d, struct mpam_resctrl_dom, resctrl_mon_dom);
>  	mon_comp = l3_dom->mon_comp[eventid];
>  
> -	reset_mon_cdp_safe(mon, mon_comp, USE_PRE_ALLOCATED, closid, rmid);
> +	reset_mon_cdp_safe(mon, mon_comp, true, cntr_id, closid, rmid);
>  }
>  
>  /*

