Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798739814;
	b=niJzuDvdQOVlV0WXgkNSYhjZx1YRolbKs8EfwYu5fN70rYQUdIqB5s2NP+k7BXQoSt09
	 GQ2gVd0aJLb+FFzwtn8rtNtb+0hfA/2RDhGQK9aoJq4u9ZgOqNXEzp897MsuZ1cxPkdQH
	 JvI+3JbbJaZ9yVSXrGhH1VNB8fXWhOipyxufG6uvSR3xd7dmGPMa/DZOLJtIWnQ7RkT+K
	 emZ6h+jeImE9BUbq2UX/4zP6Jtl0omNggSJgSH40sRIyX+45Qd4T4LEaaYzTdNRNgZxH7
	 uQo+5defp3sFZpmblcEtBjVj/zY8hCImeDf4Ao+aI0KztB+CKF0BZfaDBeKzgRPpiEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739814;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=JBQrP2fS3mXH3eozE39613qHWNPUf1NRKSgyfMWLuag=;
	b=hAcwJTAYsWENUlbADeaTXHO+SLzv4tmUz48QlyIQxxguLFt1VJ4A5BKciN0b+/Srqecw
	 8RhFibiQ9t8R0xO4e9gJ4VIlkEWJgwebrbZPyEpUNewEdxvXhP3481aB8742zGp/HHc3E
	 nrRQTIvaYXS3dbfhQziiU6VpRhS7/PQAMBB7Zn67toItQ5C3nYonwWYfrvH0hxcZE8GjM
	 gMmSkRtUex4l22/x6UqkghmgOryRGdeAgKEuy7ejI2oYTc/hbV8+KjhSR6Znc607z8adS
	 bwO6uqbQaZvfGXv7H9M3oiH8fC49kHcBe4q6wfj8og8tqEn9gm/kKj6rKC+7H2TgL7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=oSHOoK7c;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B05C4606A687;
	Thu, 31 Dec 2026 17:56:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B05C4606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=oSHOoK7c
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D2F7E497;
	Thu, 31 Dec 2026 09:56:49 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.83.112])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 1001F3F85F;
	Thu, 31 Dec 2026 09:56:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798739812; bh=DGZ59LOPbDj2ZlI4Y7K5W1TpH94FzjCjenMsqrSIiqc=;
	h=Date:Subject:To:References:From:In-Reply-To:From;
	b=oSHOoK7cqiBec0ptRGj1zUKFk/YWWZGfstyN+oGotam6VQX75vVf+i6XJVqS96hgw
	 HOCM+YPqfFB9NQMMi2mrNw88cFuy40kjpHl3QZQeXYoZvZfXYSI5kgRv2pg6SIYTgO
	 m7D3OceYNMF5G4AoLp7+jn8j88ukKyFySHoFdvb8=
Message-ID: <208429ec-eb8e-4c01-9bc5-249f4eef04be@arm.com>
Date: Thu, 31 Dec 2026 17:56:46 +0000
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
Subject: Re: [RFC PATCH v2 4/6] arm,x86,fs/resctrl: Make MBM event
 transactions architecture specific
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
 <20261225091534.2823633-5-ruanjinjie@huawei.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <20261225091534.2823633-5-ruanjinjie@huawei.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Jinjie,

On 25/12/2026 09:15, Jinjie Ruan wrote:
> The event_filter file shows and accepts the memory transactions that an
> MBM event can track.
> 
> The table of transaction names and bits is defined in fs/resctrl and
> describes x86 transactions. On MPAM, event_filter exposes these x86
> names even though the filter implemented by MSMON_CFG_MBWU_FLT.RWBW
> selects reads, writes, or both, and an architecture with a different
> filter cannot expose its own options.
> 
> Move the table behind resctrl_arch_mbm_transactions(), keep the existing
> transactions on x86, and provide an empty implementation on arm64.

This looks to be a resctrl abi break to me. Even though the names aren't ideal I think we have to live with them. There
is a previous discussion [1].

[1] https://lore.kernel.org/lkml/e2eb67c5-13c6-4b9e-8ee8-794c24b61632@intel.com/

Thanks,

Ben

> 
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> ---
>  arch/x86/kernel/cpu/resctrl/monitor.c | 18 +++++++++++++++
>  drivers/resctrl/mpam_resctrl.c        |  7 ++++++
>  fs/resctrl/monitor.c                  | 33 ++++++++-------------------
>  include/linux/resctrl.h               | 21 +++++++++++++++++
>  include/linux/resctrl_types.h         |  3 ---
>  5 files changed, 55 insertions(+), 27 deletions(-)
> 
> diff --git a/arch/x86/kernel/cpu/resctrl/monitor.c b/arch/x86/kernel/cpu/resctrl/monitor.c
> index 62f2abf3c1c4..48fe2a25f3dd 100644
> --- a/arch/x86/kernel/cpu/resctrl/monitor.c
> +++ b/arch/x86/kernel/cpu/resctrl/monitor.c
> @@ -617,3 +617,21 @@ void resctrl_arch_mbm_cntr_assign_set_one(struct rdt_resource *r)
>  
>  	resctrl_abmc_set_one_amd(&hw_res->mbm_cntr_assign_enabled);
>  }
> +
> +/* Decoded values for each type of memory transaction. */
> +static const struct resctrl_mbm_transaction mbm_transactions[] = {
> +	{"local_reads", READS_TO_LOCAL_MEM},
> +	{"remote_reads", READS_TO_REMOTE_MEM},
> +	{"local_non_temporal_writes", NON_TEMP_WRITE_TO_LOCAL_MEM},
> +	{"remote_non_temporal_writes", NON_TEMP_WRITE_TO_REMOTE_MEM},
> +	{"local_reads_slow_memory", READS_TO_LOCAL_S_MEM},
> +	{"remote_reads_slow_memory", READS_TO_REMOTE_S_MEM},
> +	{"dirty_victim_writes_all", DIRTY_VICTIMS_TO_ALL_MEM},
> +};
> +
> +const struct resctrl_mbm_transaction *
> +resctrl_arch_mbm_transactions(unsigned int *num)
> +{
> +	*num = ARRAY_SIZE(mbm_transactions);
> +	return mbm_transactions;
> +}
> diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
> index a2ccd25c6727..6c00ebd86abb 100644
> --- a/drivers/resctrl/mpam_resctrl.c
> +++ b/drivers/resctrl/mpam_resctrl.c
> @@ -48,6 +48,13 @@ static struct mpam_resctrl_res mpam_resctrl_controls[RDT_NUM_RESOURCES];
>  #define MPAM_MAX_EVENT QOS_L3_MBM_TOTAL_EVENT_ID
>  static struct mpam_resctrl_mon mpam_resctrl_counters[MPAM_MAX_EVENT + 1];
>  
> +const struct resctrl_mbm_transaction *
> +resctrl_arch_mbm_transactions(unsigned int *num)
> +{
> +	*num = 0;
> +	return NULL;
> +}
> +
>  #define for_each_mpam_resctrl_mon(mon, eventid)					\
>  	for (eventid = QOS_FIRST_EVENT, mon = &mpam_resctrl_counters[eventid];	\
>  	     eventid <= MPAM_MAX_EVENT;						\
> diff --git a/fs/resctrl/monitor.c b/fs/resctrl/monitor.c
> index 2b5615bf488a..4cffcaf8384a 100644
> --- a/fs/resctrl/monitor.c
> +++ b/fs/resctrl/monitor.c
> @@ -1079,31 +1079,11 @@ u32 resctrl_get_mon_evt_cfg(enum resctrl_event_id evtid)
>  	return mon_event_all[evtid].evt_cfg;
>  }
>  
> -/**
> - * struct mbm_transaction - Memory transaction an MBM event can be configured with.
> - * @name:	Name of memory transaction (read, write ...).
> - * @val:	The bit (eg. READS_TO_LOCAL_MEM or READS_TO_REMOTE_MEM) used to
> - *		represent the memory transaction within an event's configuration.
> - */
> -struct mbm_transaction {
> -	char	name[32];
> -	u32	val;
> -};
> -
> -/* Decoded values for each type of memory transaction. */
> -static struct mbm_transaction mbm_transactions[NUM_MBM_TRANSACTIONS] = {
> -	{"local_reads", READS_TO_LOCAL_MEM},
> -	{"remote_reads", READS_TO_REMOTE_MEM},
> -	{"local_non_temporal_writes", NON_TEMP_WRITE_TO_LOCAL_MEM},
> -	{"remote_non_temporal_writes", NON_TEMP_WRITE_TO_REMOTE_MEM},
> -	{"local_reads_slow_memory", READS_TO_LOCAL_S_MEM},
> -	{"remote_reads_slow_memory", READS_TO_REMOTE_S_MEM},
> -	{"dirty_victim_writes_all", DIRTY_VICTIMS_TO_ALL_MEM},
> -};
> -
>  int event_filter_show(struct kernfs_open_file *of, struct seq_file *seq, void *v)
>  {
> +	const struct resctrl_mbm_transaction *mbm_transactions;
>  	struct mon_evt *mevt = rdt_kn_parent_priv(of->kn);
> +	unsigned int num_mbm_transactions;
>  	struct rdt_resource *r;
>  	bool sep = false;
>  	int ret = 0, i;
> @@ -1119,7 +1099,8 @@ int event_filter_show(struct kernfs_open_file *of, struct seq_file *seq, void *v
>  		goto out_unlock;
>  	}
>  
> -	for (i = 0; i < NUM_MBM_TRANSACTIONS; i++) {
> +	mbm_transactions = resctrl_arch_mbm_transactions(&num_mbm_transactions);
> +	for (i = 0; i < num_mbm_transactions; i++) {
>  		if (mevt->evt_cfg & mbm_transactions[i].val) {
>  			if (sep)
>  				seq_putc(seq, ',');
> @@ -1388,11 +1369,15 @@ void rdtgroup_unassign_cntrs(struct rdtgroup *rdtgrp)
>  
>  static int resctrl_parse_mem_transactions(char *tok, u32 *val)
>  {
> +	const struct resctrl_mbm_transaction *mbm_transactions;
> +	unsigned int num_mbm_transactions;
>  	u32 temp_val = 0;
>  	char *evt_str;
>  	bool found;
>  	int i;
>  
> +	mbm_transactions = resctrl_arch_mbm_transactions(&num_mbm_transactions);
> +
>  next_config:
>  	if (!tok || tok[0] == '\0') {
>  		if (!temp_val) {
> @@ -1406,7 +1391,7 @@ static int resctrl_parse_mem_transactions(char *tok, u32 *val)
>  	/* Start processing the strings for each memory transaction type */
>  	evt_str = strim(strsep(&tok, ","));
>  	found = false;
> -	for (i = 0; i < NUM_MBM_TRANSACTIONS; i++) {
> +	for (i = 0; i < num_mbm_transactions; i++) {
>  		if (!strcmp(mbm_transactions[i].name, evt_str)) {
>  			temp_val |= mbm_transactions[i].val;
>  			found = true;
> diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
> index b6b4519a5190..eb911b2629c6 100644
> --- a/include/linux/resctrl.h
> +++ b/include/linux/resctrl.h
> @@ -419,6 +419,27 @@ bool resctrl_is_mon_event_enabled(enum resctrl_event_id eventid);
>  
>  bool resctrl_arch_is_evt_configurable(enum resctrl_event_id evt);
>  
> +/**
> + * struct resctrl_mbm_transaction - Memory transaction an MBM event can be
> + *				    configured with.
> + * @name:	Name of the memory transaction.
> + * @val:	Bit representing the memory transaction in an event's
> + *		configuration.
> + */
> +struct resctrl_mbm_transaction {
> +	const char *name;
> +	u32 val;
> +};
> +
> +/**
> + * resctrl_arch_mbm_transactions() - Get the supported MBM transactions.
> + * @num:	Set to the number of supported MBM transactions.
> + *
> + * Return: Array of the memory transactions supported by the architecture.
> + */
> +const struct resctrl_mbm_transaction *
> +resctrl_arch_mbm_transactions(unsigned int *num);
> +
>  static inline bool resctrl_is_mbm_event(enum resctrl_event_id eventid)
>  {
>  	return (eventid >= QOS_L3_MBM_TOTAL_EVENT_ID &&
> diff --git a/include/linux/resctrl_types.h b/include/linux/resctrl_types.h
> index e2e2cf3d9ff6..7af37aa00d0c 100644
> --- a/include/linux/resctrl_types.h
> +++ b/include/linux/resctrl_types.h
> @@ -34,9 +34,6 @@
>  /* Max event bits supported */
>  #define MAX_EVT_CONFIG_BITS		GENMASK(6, 0)
>  
> -/* Number of memory transactions that an MBM event can be configured with */
> -#define NUM_MBM_TRANSACTIONS		7
> -
>  /* Event IDs */
>  enum resctrl_event_id {
>  	/* Must match value of first event below */

