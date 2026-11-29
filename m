Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795954494;
	b=pM19+aOOijKo/a/FMrG6+E42f5a+U2nxaVOM69dLd95fQ+BTbfs+px9OtT0Bvwbx0T4x
	 QbIOhqbRk4LzY9VkXxFz8awuOOg8tpWpH74kMr04tbN0R9IW7oS0DftORlrBs5TFNKZYp
	 rf2csWLx++5Maid7BR4GCUNf1H6Ct6S7B80/nkV28mfZAdGwgw6TAsX/NcMK03EXYgaO2
	 n5I6f7i52KrawEt2EqpprC+VtA8DPr+N92YYB/gXDxWe/1Izm5hg/oPS6b719UbTohpNl
	 FTdoYx+yUwQnaPgiLoW20eX/2oxSmHhaHLjYjn4pQUQxKX3aErNPdsfKUB/FpgNTQng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795954494;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xRQJuMEnLGJPV5lzEjKKtubrJDXLkJPGN9K14GfYrJY=;
	b=kG5N36zzRcXQ+LHwu7uq5xVdTnnREiyy7YZDT0lr18tlWZo2sKrz0pNWpfs6ljm7iOBO
	 5DWY+8iXSC14MJr7S9+MDhP3UZksyudyfWghEObOXP3XFX+iobJnQuZuknLBFgxrnT2EL
	 JNp6MU8cl+joWhg4EwGcujfpn8btVw+/hQc8ZEi00vXUmjhecy7uYiuKhMd6R47PhxQtj
	 ATIrLNLNp15jaDpmbHp7Eq1laljjIrQPl8fZsMzMrh8pz+yzmpz0zezbhwE0UD4+61rW2
	 OBIZbzhqrHTrW2ddYe/cprnmBRMj6VMhNXVtXtpnbmlfSqcbDyOb+j+cGM0599MYtqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="G/2mCFLX";
	arc=none smtp.remote-ip=95.215.58.139
Received: from mta1.migadu.com (out-139.mta1.migadu.com [95.215.58.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35C1B606A33D
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 12:14:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35C1B606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=G/2mCFLX
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=cWDMd6kfLriCgWW+goRBQAPDwlD+7vO0Qxt5ngv88LA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795954490; v=1; x=1796559290;
 b=G/2mCFLX/mTAmkqaldLBcPncHFTrb1PFlJt98Q4YmNjOxAuNEnwHeu6JUaPYeIw4/aTJBKsK
 ZzMF3PDvdAM8WptofkuSeiHy5nMh1CmZB27JPOUMssLzl/OH5Q4ochOfI3EykMalERmgVONsWuV
 I7ob2rICMHWSeqkT7ctwA5xs=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b8dec17414778ea0;
	Sun, 29 Nov 2026 12:14:50 +0000
X-Mizu-Trace-ID: b8dec17414778ea0
X-Migadu-Flow: FLOW_OUT
Date: Sun, 29 Nov 2026 20:16:22 +0800
From: Chen Yu <chen.yu@linux.dev>
To: Reinette Chatre <reinette.chatre@intel.com>
Cc: Chen Yu <yu.c.chen@intel.com>, tony.luck@intel.com, tglx@kernel.org,
	bp@alien8.de, mingo@redhat.com, dave.hansen@linux.intel.com,
	hpa@zytor.com, fenghuay@nvidia.com, babu.moger@amd.com,
	hongyu.ning@intel.com, x86@kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v10 12/12] x86/resctrl: Add MMIO-based LLC occupancy
 monitoring support
Message-ID: <awwXlnV3j_TGuTlO@three-body>
References: <cover.1793864720.git.yu.c.chen@intel.com>
 <7bed6c8ff93d549d82c546010933d8e6c02aa44b.1793864720.git.yu.c.chen@intel.com>
 <c3662607-96c8-456f-8ea4-9e13b2851f4e@intel.com>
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
In-Reply-To: <c3662607-96c8-456f-8ea4-9e13b2851f4e@intel.com>

Hi Reinette,

On Wed, Nov 25, 2026 at 11:13:11AM -0800, Reinette Chatre wrote:
> 
> Hi Chenyu,
> 
> On 11/5/26 2:10 AM, Chen Yu wrote:
> > Add erdt_mon_read() to read LLC occupancy via MMIO and use it when the platform
> > supports ERDT. Fall back to the MSR-based path if ERDT is unavailable on this
> > platform. Mark the LLC occupancy event as readable from any CPU when it is read
> > via MMIO.
> 
> This is just a list of actions without any context or problem. Please
> see "Changelog" section of Documentation/process/maintainer-tip.rst
>

OK, let me describe it at a high level, along with the motivation and background.
 
> > 
> > When LLC occupancy is read via MMIO, limit the number of RMIDs to what every
> > ERDT domain supports. resctrl uses a single number of RMIDs for all monitoring
> > events, so this limit applies to the MSR-based MBM events as well. When LLC
> > occupancy is not read via MMIO, e.g. with rdt=!cmt or without CMRC, no event
> > is read via ERDT and the number of RMIDs is determined by CPUID alone.
> > 
> > Keep the per domain limbo handler even though the occupancy counters can now be
> > read from any CPU via MMIO. A single global handler would still have to check
> > the limbo RMIDs of every L3 domain, so it would do the same amount of work. The
> > only saving would be running one limbo worker instead of one per L3 domain,
> > which does not justify maintaining two limbo handler models.
> > 
> > Suggested-by: Reinette Chatre <reinette.chatre@intel.com>
> > Signed-off-by: Chen Yu <yu.c.chen@intel.com>
> > Tested-by: Hongyu Ning <hongyu.ning@linux.intel.com>
> > ---
> 
> ...
> 
> > +
> > +static int erdt_read_l3_occupancy(const struct erdt_domain_info *d, u32 rmid, u64 *val)
> > +{
> > +	struct acpi_erdt_cmrc *cmrc;
> > +	u64 l3_cmt_count;
> > +	u32 offset;
> > +
> > +	cmrc = d->cmrc;
> > +	if (!cmrc)
> > +		return -EIO;
> > +
> > +	offset = cmrc_index_function_1(cmrc, rmid);
> > +	if (offset + sizeof(u64) > (u64)cmrc->cmt_reg_size * SZ_4K)
> > +		return -EINVAL;
> 
> This looks like an out-of-bounds issue for which -EIO is more appropriate
> since it is translated to user space as "Error" instead of the
> "Unavailable" that -EINVAL produces?
>

OK, do you mean the ACPI table parsing error should generally return -EIO?
Let me check all the code in erdt.c and adjust it accordingly.
 
> > +
> > +	l3_cmt_count = readq(d->base[ERDT_MMIO_CMRC_BASE] + offset);
> > +	if ((cmrc->flags & CMRC_FLAG_UNAVAILABLE_BIT) &&
> > +	    (l3_cmt_count & CMRC_UNAVAILABLE_COUNTER))
> > +		return -EINVAL;
> > +
> > +	*val = l3_cmt_count * cmrc->up_scale;
> > +
> > +	return 0;
> > +}
> > +
> > +int erdt_mon_read(struct rdt_domain_hdr *hdr, enum resctrl_event_id evtid, u32 rmid, u64 *val)
> > +{
> > +	struct rdt_hw_l3_mon_domain *hw_dom;
> > +	const struct erdt_domain_info *d;
> > +
> > +	hw_dom = resctrl_to_arch_mon_dom(container_of(hdr, struct rdt_l3_mon_domain, hdr));
> > +	d = hw_dom->d_info;
> > +	if (WARN_ON_ONCE(!d))
> > +		return -EIO;
> > +
> > +	if (evtid == QOS_L3_OCCUP_EVENT_ID)
> > +		return erdt_read_l3_occupancy(d, rmid, val);
> > +
> > +	return -EIO;
> > +}
> > +
> >  static void __iomem *erdt_ioremap(resource_size_t base, u32 num_pages, const char *desc)
> >  {
> >  	void __iomem *addr;
> > diff --git a/arch/x86/kernel/cpu/resctrl/internal.h b/arch/x86/kernel/cpu/resctrl/internal.h
> > index 87494316becb..4d5aff6ec1b5 100644
> > --- a/arch/x86/kernel/cpu/resctrl/internal.h
> > +++ b/arch/x86/kernel/cpu/resctrl/internal.h
> > @@ -155,7 +155,8 @@ struct msr_param {
> >   *			which has been corrected for features like CDP.
> >   * @msr_base:		Base MSR address for CBMs
> >   * @msr_update:		Function pointer to update QOS MSRs
> > - * @mon_scale:		cqm counter * mon_scale = occupancy in bytes
> > + * @mon_scale:		cqm counter * mon_scale = occupancy in bytes.
> > + *			Not used when LLC occupancy is read via ERDT.
> 
> To be accurate this should be "Not used for LLC occupancy read via ERDT." since
> mon_scale is still in use for MBM when LLC occupany is read via ERDT.
>

OK, will change it in next version.

thanks,
Chenyu 
