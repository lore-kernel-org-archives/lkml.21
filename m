Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438125;
	b=KpEH1IA/YNueQwP0rao4uXs7VYU+10k3VDbUClsS7Qn1QkEfKZlzqqFPqKGaXcNOXjiN
	 0ZBP0DzgQVD89VAup0jAgEgLxh8xs3IvUfXquI+poC0KNjqr5mBpwrqQWMIx8HzW9RDXM
	 sc0cfvmUvIU5Prl8jCxtWZqwo/55uuy5RjJRvwhNItoTwD94yNlYCagI1mqSrnMg7skN6
	 0msibYgqfixj1mjFe2whx5f61x/vUZxV4IkllD1G99VmBcoua31d73ukUCATgz2Xd62TV
	 bZIuhxDeQeULfgkJOuepK4cYDgptFK+bu4GbeONjqnJfefGgsgS7pBDtZinVNE0Bnbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438125;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=R2yzLcEbL/1qtMxD3hQeRLfxGGZik4Md6+NDvAX3590=;
	b=LS6hGYiHRhm9BYzDMkxnZgWcZYKybggVk3K5NBWqP06rKHM9CmVIycjkbEXMvu3Yikqk
	 LFqOhAoxhmrZKhLuDa7UCbsmC1fggYw1HG0x487lxjOhGyU3+0+iCYlogu1zQDj5lPxtO
	 Resypes4k3tIpyZqdMbmvE8cYVJJEqzFGqL4aMBNUnMAsy6/ZyMzvn6hjIye13rnb09GG
	 LZnQKBp1J9YUK6p9Qxvw5zjorRHbncPFdnpPNtK6JYWGTJQqU6xD36EwI/QDhpfBEAn/c
	 7xIqQuMU+6KTH8F6x9eG+eGReq3DveWOvphwb0YMS6Ff8xY34MF8Bod0hoThXQgKMOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gDl7rXE2;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C983B606A320;
	Wed, 16 Dec 2026 16:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C983B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gDl7rXE2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797438125; x=1828974125;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=R2yzLcEbL/1qtMxD3hQeRLfxGGZik4Md6+NDvAX3590=;
  b=gDl7rXE2G/OLhbkjdKATVjNzNyYJ/V+XSa2wcX3TQb93G5sVnSNZDJwy
   M1dnlKlV4wrdMCVbCQMASeq0dgdkNo6L0MHqdV8jwoUUyDMaIvwZFhg8x
   EIxX1ZkQtYuELtHr3o4GQuycc8EQjxyLOD7T0TpHG7y69kfierlEOmSI6
   C7PlJAXe+dr4Z4w1Z3/JskJTYImhF9A/Cr4rQGOgaRsA0cF/R4Sq/BZld
   KoRVS4AOkjoILLpArGUQtzM7GifYbWfGF5Aqip8vHMHPxYrTSLOFRcrRQ
   guPI3bhVtZ5h382tL6KLKjEfG9x6adV6qOfKwUpJ6yjCncLNAl0jjhw0Z
   w==;
X-CSE-ConnectionGUID: iAt9G/OEQxCbbmVxDQ2XTQ==
X-CSE-MsgGUID: jsTrau1PQy2qmnIot1M7fQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6439264"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6439264"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 08:22:05 -0800
X-CSE-ConnectionGUID: GW3VLGIBR+KFu+0UboPk5g==
X-CSE-MsgGUID: 9xuew43tSOmQ4l64UPAepA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17903244"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.4])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 08:22:03 -0800
Date: Wed, 16 Dec 2026 18:22:00 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Mark Brown <broonie@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Mateus Seiboth <mateusseiboth@gmail.com>
Subject: Re: linux-next: manual merge of the pinctrl-intel tree with the
 pinctrl tree
Message-ID: <ayK6qBsn0RlVLfO2@ashevche-desk.local>
References: <ayKj188ngZf8rK0Q@sirena.org.uk>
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
In-Reply-To: <ayKj188ngZf8rK0Q@sirena.org.uk>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 16, 2026 at 02:44:39PM +0000, Mark Brown wrote:
> Hi all,
> 
> Today's linux-next merge of the pinctrl-intel tree got a conflict in:
> 
>   drivers/pinctrl/intel/pinctrl-intel.c
> 
> between commit:
> 
>   7f53e2ec00b6f ("pinctrl: intel: Restore HOSTSW_OWN of IRQ-locked GPIO lines on resume")
> 
> from the pinctrl tree and commit:
> 
>   94849e2fd360d ("pinctrl: intel: Restore HOSTSW_OWN of IRQ-locked GPIO lines on resume")
> 
> from the pinctrl-intel tree.
> 
> I fixed it up (see below) and can carry the fix as necessary. This
> is now fixed as far as linux-next is concerned, but any non trivial
> conflicts should be mentioned to your upstream maintainer when your tree
> is submitted for merging.  You may also want to consider cooperating
> with the maintainer of the conflicting tree to minimise any particularly
> complex conflicts.

The below is wrong. I updated the tag, but forgot to update the branch.
Now my branch is updated.

> @@@ -1879,7 -1879,6 +1879,6 @@@ static void intel_restore_hostown(struc
>   	struct device *dev = pctrl->dev;
>   	const char *dummy;
>   	u32 requested = 0;
> - 	unsigned int i;
>   
>   	if (padgrp->gpio_base == INTEL_GPIO_BASE_NOMAP)
>   		return;
> @@@ -1888,7 -1887,7 +1887,7 @@@
>   		requested |= BIT(i);
>   
>   	/* Lines used as interrupts are not requested, but are saved and restored too */
> - 	for (i = 0; i < padgrp->size; i++) {
> + 	for (unsigned int i = 0; i < padgrp->size; i++) {
>   		if (gpiochip_line_is_irq(&pctrl->chip, padgrp->gpio_base + i))
>   			requested |= BIT(i);
>   	}

The rest is what Linus W. probably may address, I think he should have done it
already as he pulled my tag.

-- 
With Best Regards,
Andy Shevchenko


