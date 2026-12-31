Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798741059;
	b=tE/JnzLlDE3v9r2pXEgxppbfER7M0n7PbZBCMtFFORQAKaPQwdJ/SVhfPU2Ze5djtNLw
	 IO+cT5podKoyjJUZzYgKKlSxhS/8/ybo0F0fLEv+fK9DRwjzweywl0TZvavJOI8HJjgTB
	 C+1a5kAQ6Lsrw09vFUw3i8zP+DRIg0H9ifsSJkGPngorV7+jmticB3AxrpM1P9AtyiMV/
	 H2OKXorpUa84rar6Hv8ZPPxRFy0inn5aehOS4dD1og7psuW52kyZEdMZPEXt/32cRBS+U
	 vhQ0ygaks82E2KIkB2dyiRQ6hSoUqjmUhFU1wNVcbOfdrgbR6JdOmhIY1ptFgpc3l4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798741059;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=i/UfHNTEscR8RJ5bHFj9p7vYqIb8568oIYOh4QuVSOg=;
	b=uIcCVBdRV2z/nylbcJ2zLPXoBzqT3uRVjI5CxgLIJjLYSB9PC6pl4p0niYLmS964oOgm
	 E4mdia0gZtQ3KV8np61Oifd/p69OKitKhsyMlQflJQH1fz8Ja5RKzPI2tqr0k5x0N/uah
	 YTbSOmkSsOYeJ5gcvavhN12YHtD+XvL2q/a/LdHOumje7VGMlkjShzzmauEZdMq/W8RMx
	 R8z0xSbzcoDVIFTgKzJTy7aEFGqcQQkIwA4Gyv+xiAzPfVD5OQWePWlProNBgKwLRkZ5b
	 wx72+WVuh0r7kj1D8GH4fZkihbHaEibl+707pcGCHN+72csjxMdXRDK7OJzW3oNjN1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="qc/cnmMt";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7CD21606A683;
	Thu, 31 Dec 2026 18:17:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CD21606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=qc/cnmMt
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 9FD41497;
	Thu, 31 Dec 2026 10:17:34 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.83.112])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id BF8A43F673;
	Thu, 31 Dec 2026 10:17:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798741057; bh=XYykuk7dExaikx9RwDJFqJ1Na20G+/DfHHjrPhPmEiA=;
	h=Date:Subject:To:References:From:In-Reply-To:From;
	b=qc/cnmMtHoZwthZ6VAddvnGBDBHjQRIHHm/mNmIHwgvtem9m42P2P42tHiNWDLp/G
	 LGDddNdTUvyhje4zVBqdTqIoyE0hazi3c1nmK9NvuZ67cD4CshjN0eqIx3hibcqdMi
	 l70pWYzQTqAwJhZqjPAME+1q/H3QxVd97ZgTq2tg=
Message-ID: <baeee12d-5df3-4441-a0ac-b760f0b6c626@arm.com>
Date: Thu, 31 Dec 2026 18:17:30 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Thunderbird Daily
Subject: Re: [RFC PATCH v2 6/6] arm_mpam: resctrl: Expose the MBWU read/write
 bandwidth filter
To: Jinjie Ruan <ruanjinjie@huawei.com>, james.morse@arm.com,
 reinette.chatre@intel.com, fenghuay@nvidia.com, catalin.marinas@arm.com,
 will@kernel.org, mark.rutland@arm.com, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, tony.luck@intel.com,
 Dave.Martin@arm.com, babu.moger@amd.com, fustini@kernel.org,
 tglx@kernel.org, mingo@redhat.com, bp@alien8.de,
 dave.hansen@linux.intel.com, hpa@zytor.com, gshan@redhat.com,
 tan.shaopeng@jp.fujitsu.com, jic23@kernel.org, x86@kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261225091534.2823633-1-ruanjinjie@huawei.com>
 <20261225091534.2823633-7-ruanjinjie@huawei.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <20261225091534.2823633-7-ruanjinjie@huawei.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Jinjie,

On 25/12/2026 09:15, Jinjie Ruan wrote:
> MBWU monitors can count all traffic, only reads, or only writes when
> MPAMF_MBWUMON_IDR.HAS_RWBW is set. The driver probes this feature but
> always programs RWBW as 0b00 (count both) and does not expose the filter
> to resctrl.
> 
> Mark assignable counters configurable when the MSMON supports RWBW so
> that event_filter becomes writable for mbm_total_bytes, with reads and
> writes as the supported transactions. Program the selected filter when
> configuring counters and when reading counters so a filter update applies
> immediately.
> 
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> ---
>  Documentation/arch/arm64/mpam.rst     |  4 ++
>  Documentation/filesystems/resctrl.rst | 16 ++++-
>  drivers/resctrl/mpam_resctrl.c        | 84 ++++++++++++++++++++++-----
>  3 files changed, 88 insertions(+), 16 deletions(-)
> 
> diff --git a/Documentation/arch/arm64/mpam.rst b/Documentation/arch/arm64/mpam.rst
> index e445f4078ee1..a218f7f8278e 100644
> --- a/Documentation/arch/arm64/mpam.rst
> +++ b/Documentation/arch/arm64/mpam.rst
> @@ -82,6 +82,10 @@ The supported features are:
>    have a corresponding L3 cache. 'mbm_local_bytes' is not exposed as MPAM
>    cannot distinguish local traffic from global traffic.
>  
> +  If the MBWU monitors support the read/write bandwidth filter (HAS_RWBW),
> +  the 'event_filter' file for 'mbm_total_bytes' allows selecting whether
> +  read bandwidth, write bandwidth, or both are counted.

With this setup we can only ever monitor read or write bandwidth at any one time. I think it would be better to allow
choosing per monitor group domain what we want to monitor and also allow monitoring both read and write at the same
time. Does it work to introduce new monitor events, "mbm_total_read_bytes" and "mbm_total_write_bytes"?

Thanks,

Ben

> +
>    All these restrictions based on L3 cache are due to resctrl, currently, only
>    supporting monitoring at the L3 scope. It is expected that going forward more
>    MBWU monitors can be exposed to the user after support for more monitoring
> diff --git a/Documentation/filesystems/resctrl.rst b/Documentation/filesystems/resctrl.rst
> index 2750f2eabf70..01c84f1eaeab 100644
> --- a/Documentation/filesystems/resctrl.rst
> +++ b/Documentation/filesystems/resctrl.rst
> @@ -445,7 +445,7 @@ with the following files:
>  	is configured with. The file is accessible only when "mbm_event" counter
>  	assignment mode is enabled.
>  
> -	List of memory transaction types supported:
> +	List of memory transaction types supported on x86:
>  
>  	==========================  ========================================================
>  	Name			    Description
> @@ -459,6 +459,20 @@ with the following files:
>  	local_reads                 Reads to memory in the local NUMA domain
>  	==========================  ========================================================
>  
> +	On Arm MPAM systems that support the read/write bandwidth filter the
> +	supported transaction types are:
> +
> +	==========================  ========================================================
> +	Name			    Description
> +	==========================  ========================================================
> +	reads                       Reads only
> +	writes                      Writes only
> +	==========================  ========================================================
> +
> +	Selecting both "reads" and "writes" counts all bandwidth. On such
> +	systems the default is to count both, and an empty configuration is
> +	rejected.
> +
>  	For example::
>  
>  	  # cat /sys/fs/resctrl/info/L3_MON/event_configs/mbm_total_bytes/event_filter
> diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
> index 6c00ebd86abb..80013d28d509 100644
> --- a/drivers/resctrl/mpam_resctrl.c
> +++ b/drivers/resctrl/mpam_resctrl.c
> @@ -48,11 +48,33 @@ static struct mpam_resctrl_res mpam_resctrl_controls[RDT_NUM_RESOURCES];
>  #define MPAM_MAX_EVENT QOS_L3_MBM_TOTAL_EVENT_ID
>  static struct mpam_resctrl_mon mpam_resctrl_counters[MPAM_MAX_EVENT + 1];
>  
> +/* Bits describing the MPAM MSMON_CFG_MBWU_FLT.RWBW filter in evt_cfg. */
> +#define MPAM_MBM_FILTER_READ	BIT(0)
> +#define MPAM_MBM_FILTER_WRITE	BIT(1)
> +
> +static const struct resctrl_mbm_transaction mpam_mbm_transactions[] = {
> +	{ "reads", MPAM_MBM_FILTER_READ },
> +	{ "writes", MPAM_MBM_FILTER_WRITE },
> +};
> +
>  const struct resctrl_mbm_transaction *
>  resctrl_arch_mbm_transactions(unsigned int *num)
>  {
> -	*num = 0;
> -	return NULL;
> +	*num = ARRAY_SIZE(mpam_mbm_transactions);
> +	return mpam_mbm_transactions;
> +}
> +
> +static enum mon_filter_options mpam_evt_cfg_to_opts(u32 evt_cfg)
> +{
> +	switch (evt_cfg) {
> +	case MPAM_MBM_FILTER_READ:
> +		return COUNT_READ;
> +	case MPAM_MBM_FILTER_WRITE:
> +		return COUNT_WRITE;
> +	default:
> +		/* RWBW 0b00 counts all traffic. */
> +		return COUNT_BOTH;
> +	}
>  }
>  
>  #define for_each_mpam_resctrl_mon(mon, eventid)					\
> @@ -482,8 +504,9 @@ static int mon_idx_from_cntr_id(struct mpam_resctrl_mon *mon, int cntr_id,
>  
>  static int __read_mon(struct mpam_resctrl_mon *mon, struct mpam_component *mon_comp,
>  		      enum mpam_device_features mon_type,
> -		      int mon_idx,
> -		      enum resctrl_conf_type cdp_type, u32 closid, u32 rmid, u64 *val)
> +		      int mon_idx, enum resctrl_conf_type cdp_type,
> +		      u32 closid, u32 rmid,
> +		      enum resctrl_event_id eventid, u64 *val)
>  {
>  	struct mon_cfg cfg;
>  
> @@ -513,12 +536,19 @@ static int __read_mon(struct mpam_resctrl_mon *mon, struct mpam_component *mon_c
>  		.pmg = rmid,
>  	};
>  
> +	if (mon_type == mpam_feat_msmon_mbwu) {
> +		u32 evt_cfg = resctrl_get_mon_evt_cfg(eventid);
> +
> +		cfg.opts = mpam_evt_cfg_to_opts(evt_cfg);
> +	}
> +
>  	return mpam_msmon_read(mon_comp, &cfg, mon_type, val);
>  }
>  
>  static int read_mon_cdp_safe(struct mpam_resctrl_mon *mon, struct mpam_component *mon_comp,
>  			     enum mpam_device_features mon_type, bool is_cntr,
> -			     int mon_idx, u32 closid, u32 rmid, u64 *val)
> +			     int mon_idx, u32 closid, u32 rmid,
> +			     enum resctrl_event_id eventid, u64 *val)
>  {
>  	if (cdp_enabled) {
>  		int code_idx = mon_idx, data_idx = mon_idx;
> @@ -531,16 +561,19 @@ static int read_mon_cdp_safe(struct mpam_resctrl_mon *mon, struct mpam_component
>  		}
>  
>  		err = __read_mon(mon, mon_comp, mon_type, code_idx,
> -				 CDP_CODE, closid, rmid, &code_val);
> +				 CDP_CODE, closid, rmid, eventid,
> +				 val ? &code_val : NULL);
>  		if (err)
>  			return err;
>  
>  		err = __read_mon(mon, mon_comp, mon_type, data_idx,
> -				 CDP_DATA, closid, rmid, &data_val);
> +				 CDP_DATA, closid, rmid, eventid,
> +				 val ? &data_val : NULL);
>  		if (err)
>  			return err;
>  
> -		*val = code_val + data_val;
> +		if (val)
> +			*val = code_val + data_val;
>  		return 0;
>  	}
>  
> @@ -548,7 +581,7 @@ static int read_mon_cdp_safe(struct mpam_resctrl_mon *mon, struct mpam_component
>  		mon_idx = mon_idx_from_cntr_id(mon, mon_idx, CDP_NONE);
>  
>  	return __read_mon(mon, mon_comp, mon_type, mon_idx,
> -			  CDP_NONE, closid, rmid, val);
> +			  CDP_NONE, closid, rmid, eventid, val);
>  }
>  
>  /* MBWU when not in ABMC mode (not supported), and CSU counters. */
> @@ -579,7 +612,7 @@ int resctrl_arch_rmid_read(struct rdt_resource *r, struct rdt_domain_hdr *hdr,
>  	mon_type = mpam_feat_msmon_csu;
>  
>  	return read_mon_cdp_safe(mon, mon_comp, mon_type, false, mon_idx,
> -				 closid, rmid, val);
> +				 closid, rmid, eventid, val);
>  }
>  
>  /* MBWU counters when in ABMC mode */
> @@ -601,7 +634,7 @@ int resctrl_arch_cntr_read(struct rdt_resource *r, struct rdt_l3_mon_domain *d,
>  	mon_comp = l3_dom->mon_comp[eventid];
>  
>  	return read_mon_cdp_safe(mon, mon_comp, mpam_feat_msmon_mbwu, true,
> -				 cntr_id, closid, rmid, val);
> +				 cntr_id, closid, rmid, eventid, val);
>  }
>  
>  static void __reset_mon(struct mpam_resctrl_mon *mon, struct mpam_component *mon_comp,
> @@ -1226,6 +1259,9 @@ void resctrl_arch_config_cntr(struct rdt_resource *r, struct rdt_l3_mon_domain *
>  			      u32 cntr_id, bool assign)
>  {
>  	struct mpam_resctrl_mon *mon = &mpam_resctrl_counters[evtid];
> +	struct mpam_resctrl_dom *l3_dom;
> +	struct mpam_component *mon_comp;
> +	int err;
>  
>  	if (evtid != QOS_L3_MBM_TOTAL_EVENT_ID) {
>  		pr_debug("unexpected event id\n");
> @@ -1244,7 +1280,24 @@ void resctrl_arch_config_cntr(struct rdt_resource *r, struct rdt_l3_mon_domain *
>  		__config_cntr(mon, cntr_id, CDP_NONE, closid, rmid, assign);
>  	}
>  
> -	resctrl_arch_reset_cntr(r, d, closid, rmid, cntr_id, QOS_L3_MBM_TOTAL_EVENT_ID);
> +	resctrl_arch_reset_cntr(r, d, closid, rmid, cntr_id, evtid);
> +
> +	if (!assign)
> +		return;
> +
> +	l3_dom = container_of(d, struct mpam_resctrl_dom, resctrl_mon_dom);
> +	mon_comp = l3_dom->mon_comp[evtid];
> +	if (!mon_comp)
> +		return;
> +
> +	/*
> +	 * Program the monitor with the new configuration now instead of
> +	 * waiting for the next read.
> +	 */
> +	err = read_mon_cdp_safe(mon, mon_comp, mpam_feat_msmon_mbwu, true,
> +				cntr_id, closid, rmid, evtid, NULL);
> +	if (err)
> +		pr_debug("Failed to configure monitor: %d\n", err);
>  }
>  
>  static int mpam_resctrl_control_init(struct mpam_resctrl_res *res)
> @@ -1353,7 +1406,8 @@ static int mpam_resctrl_monitor_init_abmc(struct mpam_resctrl_mon *mon)
>  
>  	l3->mon.mbm_cntr_assignable = true;
>  	l3->mon.mbm_assign_on_mkdir = true;
> -	l3->mon.mbm_cntr_configurable = false;
> +	l3->mon.mbm_cntr_configurable =
> +		mpam_has_feature(mpam_feat_msmon_mbwu_rwbw, &class->props);
>  	l3->mon.mbm_cntr_assign_fixed = true;
>  
>  	mpam_resctrl_monitor_sync_abmc_vals(l3);
> @@ -1404,8 +1458,8 @@ static int mpam_resctrl_monitor_init(struct mpam_resctrl_mon *mon,
>  		if (err)
>  			return err;
>  
> -		static_assert(MAX_EVT_CONFIG_BITS == 0x7f);
> -		l3->mon.mbm_cfg_mask = MAX_EVT_CONFIG_BITS;
> +		l3->mon.mbm_cfg_mask = MPAM_MBM_FILTER_READ |
> +				       MPAM_MBM_FILTER_WRITE;
>  	}
>  
>  	if (!resctrl_enable_mon_event(type, false, 0, NULL))

