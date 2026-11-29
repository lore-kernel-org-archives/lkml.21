Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.26
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795953312;
	b=x0KMUw7HvM+PDYzIS2c3CHyJj9mVTyxSpiMQCAQAreLKDTr3mVvAivnNLNLketY7X5hV
	 znl+NQNs4eudwNrwJObio/dVP4Dp7LIEUVKIyFwg7Mr183+O/eu5DCng2fTRYjJgmK960
	 S4iHlGwerPyNMCLRC7cb84C6CV1jEfd91k/lvExrP3oWIC/MH7MV8YDrZ3imosYrhFAsQ
	 lPX2Kjc2n1pvS46CQ4zegP6Vs7FjMUsUWYDk4PznpgzkuO1ie5teexelH5WY+7XLvbDOm
	 g1LKgY+94N2TF9MZukqO89x5gaIzjM3UXyholVmWG81MXmLtebtKPIjSPaOb7TSCXGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795953312;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NPd3pZcnQx5BbcBsF+U2e0fQ+sJ9orprp/o65ERE7j8=;
	b=jq++ezzCNU/IzTC3U4LHw5m8UITIx8D9sir2X6A85Xz5FleXH1zrEgzimMkJKftFzk9i
	 hcy4lh4yRE3JeaGJrIxe0OZMuCMkiYSCZXK1k2nNJ9oXsqJOE2kLS7tt1JOhea0kqEq0X
	 oKaKHKC6sDXng4pAxmOs4lzA4ztKGYZER/DEYiaaFymyZsB5uVw1jDKLL14E4MZXqVHpN
	 y3TrZZLb+qq2xgrkeqNBmpQJcnrG3TYuaUfMq8O9ZH9gnVwHfPu3kNh6d1VdAVXvJajFM
	 LglwcKaLi114XqMMcjg8BOr3PaXuea75XdzAGnkJHPztpdlBQxyu35EsUGD456SoPmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SyiE+1pm;
	arc=none smtp.remote-ip=95.215.58.26
Received: from mta1.migadu.com (out-26.mta1.migadu.com [95.215.58.26])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E083606A684
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 11:55:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E083606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SyiE+1pm
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7/dCEs80KnpL2qvEoWoKJkaCdWqNm2JH7cytUNm5OHM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795953307; v=1; x=1796558107;
 b=SyiE+1pmhssC7R1VAMFh/Cmu1Hi0ALMue4v8JB5ZjHJkq3jmxlCFZb8cMDYKtxFLF0aJxkY4
 3UGnISJlBR2enGzaAHbq8MoxAmfG6/KXdj66LkS5698srlgQoN0TGIfTrJeqgEZ9FDZPP/hEzAx
 1qm71wneKmJDcLJHKNjAAZ2I=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a4e5b2a666657a9a;
	Sun, 29 Nov 2026 11:55:05 +0000
X-Mizu-Trace-ID: a4e5b2a666657a9a
X-Migadu-Flow: FLOW_OUT
Date: Sun, 29 Nov 2026 19:56:41 +0800
From: Chen Yu <chen.yu@linux.dev>
To: Reinette Chatre <reinette.chatre@intel.com>
Cc: Chen Yu <yu.c.chen@intel.com>, tony.luck@intel.com, tglx@kernel.org,
	bp@alien8.de, mingo@redhat.com, dave.hansen@linux.intel.com,
	hpa@zytor.com, fenghuay@nvidia.com, babu.moger@amd.com,
	hongyu.ning@intel.com, x86@kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v10 11/12] x86/resctrl: Add the ERDT CMT scale
Message-ID: <awwSwTJbyedefLow@three-body>
References: <cover.1793864720.git.yu.c.chen@intel.com>
 <051539a40e662d6cf0a9f0fd35204f23571137da.1793864720.git.yu.c.chen@intel.com>
 <b880dfaf-90d8-4a68-abef-5c96e8da9115@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <b880dfaf-90d8-4a68-abef-5c96e8da9115@intel.com>

Hi Reinette,

On Wed, Nov 25, 2026 at 11:12:42AM -0800, Reinette Chatre wrote:
> 
> Hi Chenyu,
> 
> On 11/5/26 2:09 AM, Chen Yu wrote:
> > The limbo handler polls the LLC occupancy of limbo RMIDs and makes an RMID
> > available for reuse once its occupancy drops below
> > resctrl_rmid_realloc_threshold. User space sets this threshold in bytes by
> > writing to the "max_threshold_occupancy" file. The occupancy counter only has
> > the granularity of its scale, the number of bytes one counter unit represents,
> > so resctrl_arch_round_mon_val() rounds the written byte value down to a multiple
> > of that scale before it is stored in resctrl_rmid_realloc_threshold.
> > 
> > resctrl_arch_round_mon_val() uses the CPUID-provided scale. LLC occupancy read
> > via ERDT is instead scaled by the CMRC up_scale of each ERDT domain.
> > resctrl_rmid_realloc_threshold is a single global value, so one scale has to be
> > derived from the per-domain values.
> > 
> > Add erdt_cmt_scale to hold the largest CMRC up_scale among all ERDT domains. Use
> > the largest because rounding is a floor: a larger scale yields a slightly lower
> > threshold, i.e. an RMID has to drop to a slightly lower occupancy before it is
> 
> Regarding "a larger scale yields a slightly lower threshold". I do not think this
> is universally true.
> 
> resctrl_arch_round_mon_val() computes threshold using
> 	threshold = (val / scale) * scale
> 
> With an input of val=100 and a sample of scale values the threshold could vary:
> scale = 30 -> threshold = 90
> scale = 40 -> threshold = 80
> scale = 60 ->  threshold = 60
> scale = 100 ->  threshold = 100
> 
> Above shows that it is not guaranteed that a larger scale automatically yields a
> lower threshold so perhaps there are some built-in assumptions in this implementation?
>

You are right, previously I thought the larger the scale(denominator) is, the smaller
the final value would be - and that is not be the case according to your example.
 
> If all domains actually have the same up_scale, then that could just be enforced
> directly instead of routed through a max that is not actually a maximum?
> 
> If, instead, the maximum scale is a multiple of all the possible scale values,
> which is the only scenario under which the changelog statement is accurate, 
> then that should be stated clearly?
> 
> If, instead, as the changelog implies, scale values can be arbitrary,
> then using the max does not seem justified. 
>

There is no description in the spec saying whether each CMRC could have a
different up_scale value. Let me check with the silicon team whether each
domain should have the same up_scale in the CMRC table. If yes, let me change
the max() into a sanity check. If there is no answer on whether each domain
must have the same up_scale, can we use the first up_scale detected, just as
the current code does in the legacy MSR-based path, using the boot CPU's
boot_cpu_data.x86_cache_occ_scale and print a warning?

> ...
> 
> > diff --git a/arch/x86/kernel/cpu/resctrl/erdt.c b/arch/x86/kernel/cpu/resctrl/erdt.c
> > index 107d599bf586..3d34e1050794 100644
> > --- a/arch/x86/kernel/cpu/resctrl/erdt.c
> > +++ b/arch/x86/kernel/cpu/resctrl/erdt.c
> > @@ -36,11 +36,30 @@ static u16 first_rmdd_domain_id;
> >  /* Largest RMID that is valid in every ERDT domain. */
> >  static unsigned int erdt_max_rmid;
> >  
> > +/*
> > + * Used only to round the global resctrl_rmid_realloc_threshold for the limbo
> > + * handler. resctrl_rmid_realloc_threshold is exposed to user space as a single
> > + * global value, so ERDT uses one scale derived from the per-domain
> > + * cmrc->up_scale values. Keep this single threshold conservative across
> > + * domains because the rounding is a floor: a larger scale yields a slightly
> > + * lower threshold, i.e. an RMID has to drop to a slightly lower occupancy
> > + * before it is reused.
> > + */
> > +static unsigned int erdt_cmt_scale;
> > +
> >  bool erdt_support(int flag)
> >  {
> >  	return false;
> >  }
> >  
> > +unsigned int erdt_get_cmt_scale(void)
> > +{
> > +	if (!erdt_cpu_has(X86_FEATURE_CQM_OCCUP_LLC))
> > +		return 0;
> > +
> > +	return erdt_cmt_scale;
> > +}
> > +
> >  static void __iomem *erdt_ioremap(resource_size_t base, u32 num_pages, const char *desc)
> >  {
> >  	void __iomem *addr;
> > @@ -256,6 +275,9 @@ static __init bool parse_rmdd_table(struct acpi_subtbl_hdr_16 *rmdd_hdr)
> >  	else
> >  		erdt_max_rmid = min(erdt_max_rmid, rmdd->max_rmid);
> >  
> > +	if (domain_info->cmrc)
> > +		erdt_cmt_scale = max(erdt_cmt_scale, domain_info->cmrc->up_scale);
> 
> The above truncation is very far from the check that ensures the truncation is
> safe. Could you please add a small comment here?
>

OK, let me add some comments after getting feedback from you on whether the max() or
just the first up_scale will be used.

thanks,
Chenyu 
