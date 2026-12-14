Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252084;
	b=e1o/gWfZbPZsJxpDr/wSd6GXxg9ajnzfReA2Q6NZP39iGWS/1nK4ktsiWURJjbwXaVfc
	 Nt7D+1JNpG5s5tyLIdsVRzQr0JjacL62xGj7CoRGT2CazAYYyGnWIjyttAIOlXfPwrIME
	 WRXyzz8a5jJ60Muugg+ef2IKWcqLxtaL/buc04IJcrIpOpp7kVHhZsK7vhMLw6PNojPS0
	 gkjUsHUxBl9fD47gm2cFu/B6FwCG1NMGaEIocDpvNLaSviaUASVZVCXWgoGsG8cAnb6c4
	 1G51BDaMB6gGa9CnEeS0D132P7JSmKUw7rHzaWPO1uEsqt4WCcNL0zHCobMW3NlR+Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252084;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=9+ZxfWIE42PCHj/KU4/IGCugeuFQmkfyeIFDx00gpSI=;
	b=rEvE/I5lj1sZjttCjbyOtFJC30ojAkLrwMUgoPa9b54NLcjhzp83O7kVdanwkowv02FC
	 RLrif0Eqc7yPkhGq6ShEfKJD6T3tqfwG1Q01Hve4WHO5kVTfiwKUIxHYUbsfYoDLSj0Vc
	 HrE+EIhovC9hUHu8k4fVmgtPOH/5TGSKE7Aue8K6wzxMq9npcfmMApErab1CiTdULvO6q
	 NZFRp8fAiWuzA1/ufQd1gPEeucyN2+T9dEeys7rTtECh5xHxvh0Jr7NBdtPwsSudP/Ui0
	 HusTUvIhbUcIS2hjxXK54CbXFgXuklCRLQAIFZuZrDWFfViuD3h/w1lYGwtF/vPDX7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=nYku02Xp;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4228B606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:41:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4228B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=nYku02Xp
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A5E801476
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:41:20 -0800 (PST)
Received: from [10.2.11.19] (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 2A4E83F628
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:41:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797252083; bh=+LfiK38BpT7nNN77HrTjJXLfZKEcRrrzpCrCJWPMW4c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=nYku02XpjNgn+1wGUZovZfcQhHtJtJEo8dIFaOrxIJlWmUdgVBX0AZkSj3tvID/rJ
	 cc+Ksl2on8OKSr07ofvaN3XrQ4/E3jhfXCrxoLqgurZAscKt9VOWvTwHkxMzOagmYO
	 fkbf0hIH0REp7tM98tdI1rQZx2FN3Pl4Pc+840/4=
Date: Mon, 14 Dec 2026 12:41:13 +0000
From: Liviu Dudau <liviu.dudau@arm.com>
To: Boris Brezillon <boris.brezillon@collabora.com>
Cc: Steven Price <steven.price@arm.com>, Akash Goel <akash.goel@arm.com>,
	Karunika Choo <karunika.choo@arm.com>,
	Lukas Zapolskas <lukas.zapolskas@arm.com>,
	Chris Diamand <chris.diamand@arm.com>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Laura Nao <laura.nao@collabora.com>,
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/panthor: Ignore FAULT_ADDRESS on SHAREABILITY and
 CACHEABILITY faults.
Message-ID: <ax_j6VkwscHd9Dmp@e142607>
References: <20261211174144.259762-1-liviu.dudau@arm.com>
 <20261214100118.5c33295d@fedora-25.home>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261214100118.5c33295d@fedora-25.home>

On Mon, Dec 14, 2026 at 10:01:18AM +0100, Boris Brezillon wrote:
> Hi Liviu,
> 
> On Fri, 11 Dec 2026 17:41:44 +0000
> Liviu Dudau <liviu.dudau@arm.com> wrote:
> 
> > On GPUs before v15 the FAULT_ADDRESS information reported when
> > a SHAREABILITY or CACHEABILITY fault occurs is corrupted and
> > should not be trusted. Zero the value before printing it.
> > 
> > Related to CVE-2025-14818.
> 
> Here it says the physical address is disclosed, and the spec seems to
> confirm that, so it's not really a corruption, more something we don't
> want to expose through kernel logs.

Yes and no, see below.

> 
> > 
> > Signed-off-by: Liviu Dudau <liviu.dudau@arm.com>
> 
> We should probably have a Fixes tag here.

Will add.

> 
> > ---
> >  drivers/gpu/drm/panthor/panthor_gpu.c | 10 +++++++++-
> >  1 file changed, 9 insertions(+), 1 deletion(-)
> > 
> > diff --git a/drivers/gpu/drm/panthor/panthor_gpu.c b/drivers/gpu/drm/panthor/panthor_gpu.c
> > index d5666264c1fe6..7bc272c1b211e 100644
> > --- a/drivers/gpu/drm/panthor/panthor_gpu.c
> > +++ b/drivers/gpu/drm/panthor/panthor_gpu.c
> > @@ -104,9 +104,17 @@ static void panthor_gpu_irq_handler(struct panthor_irq *pirq, u32 status)
> >  	if (status & GPU_IRQ_FAULT) {
> >  		u32 fault_status = gpu_read(gpu->iomem, GPU_FAULT_STATUS);
> >  		u64 address = gpu_read64(gpu->iomem, GPU_FAULT_ADDR);
> > +		u32 exception_type = fault_status & 0xFF;
> >  
> > +		/*
> > +		 * For GPU_SHAREABILITY_FAULT and GPU_CACHEABILITY_FAULT
> > +		 * address data is corrupted and cannot be trusted
> 
> It's not so much that they are corrupted, the problem is that this register
> reflects a physical address instead of a virtual address.

The HW report that started everything said the address data was corrupted.

Both statements are true up to a certain version of the hardware, with the
older GPUs corrupting the address and existing code exposing the physical
address data that turns out to be valid from Arch15 onwards.

> 
> > +		 */
> > +		if (exception_type == DRM_PANTHOR_EXCEPTION_GPU_SHAREABILITY_FAULT ||
> > +		    exception_type == DRM_PANTHOR_EXCEPTION_GPU_CACHEABILITY_FAULT)
> 
> Hm, it seems that GPU_BUS_FAULT and SYSTEM_SHAREABILITY_FAULT are also
> exposing a physical addresses. I'd rather make this an opt-in so we don't
> have more of these "physical address exposed by mistake" situations:
> 
> 		u64 va = 0;
> 
> 		...
> 
> 		switch (exception_type) {
> 		case TRANSLATION_FAULT_0..TRANSLATION_FAULT_4:
> 		case PERMISSION_FAULT_0..PERMISSION_FAULT_3:
> 		case ACCESS_FLAG_0..ACCESS_FLAG_3:
> 		case ADDRESS_SIZE_FAULT_IN:
> 		case ADDRESS_SIZE_FAULT_OUT0..ADDRESS_SIZE_FAULT_OUT3:
> 		case MEMORY_ATTRIBUTE_FAULT_0..MEMORY_ATTRIBUTE_FAULT_3:
> 			va = gpu_read64(gpu->iomem, GPU_FAULT_ADDR);
> 			break;
> 		default:
> 			break;
> 		}
> 
> 
> > +			address = 0;
> 
> nit: can we add a blank line here.

Will fix in v2.

Thanks for the review!

Best regards,
Liviu

> 
> Regards,
> 
> Boris
> 
> >  		drm_warn(&ptdev->base, "GPU Fault 0x%08x (%s) at 0x%016llx\n",
> > -			 fault_status, panthor_exception_name(ptdev, fault_status & 0xFF),
> > +			 fault_status, panthor_exception_name(ptdev, exception_type),
> >  			 address);
> >  	}
> >  	if (status & GPU_IRQ_PROTM_FAULT)
> 
> 

-- 
====================
| I would like to |
| fix the world,  |
| but they're not |
| giving me the   |
 \ source code!  /
  ---------------
    ¯\_(ツ)_/¯
