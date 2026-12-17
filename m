Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515950;
	b=PtLyAQpYmE4+hn3MErsh5Ws7OXXc9Hx1jfcEeM58zYWmiXyg3O37BWd60Td9Z/W2LEgX
	 9oB+P0cas/nko9pVC1vqMIL9hjM8KGEW22ZyGLVsn6kH5g6zF5rlEq7zJ7LbeLwUM9sTo
	 NfOuYRCxi5fFDFPP2HUDOaXLLz7NRfs7/Xu0WPP4wbw4Z5SDgEBqydgzODrEAdbUwyIe/
	 N0SWNf30qaX3h1MZWBH7IeH5o8MwMg3SQiX++JQMEGFYBr3fzI38zzovJcFLoyksonrKj
	 UfYSBm3/Dtnheu10iVWxj4Jn1BmlOI4qaeifkZpnVfPDfbKfTiFijSklHr4Rcr48soQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515950;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=V1ywPJoRigY3F3nESdP0kkzLnep8kY8OrB4oy6TR910=;
	b=q0srZOIRq4AL5HNguvgMIxQ+EkR7W+YIrSFG2UavkTHnUJgIYFa2TbXQY82hrors1DwK
	 qS9+pXuzX82uCqgH3BuhMfmYxTZh4anlDKIdFgj1oGWtxLQZlZbRjj1dpMVfgkjcGT+dV
	 0Xw0e3KzJnROIGjpJ3NvWDSJa37kRbjVNW+r3uEhYbrxFtywck7YIgwlJgdvhF7do3sTn
	 3t9WfPJRxZGiGPMb+Vg1YmDDWbT8ucSIarqgavvMB/Ep+qHGOLUkAGRg7sOeMJyA2wMHI
	 gTnN9zdSMIncY6cEV6H6Fqsasgj7+7iaZRjUcF6/AY9jE15P36aU0OUYRKiszNJExRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fB0adwky;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF22B606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF22B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fB0adwky
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797515950; x=1829051950;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=V1ywPJoRigY3F3nESdP0kkzLnep8kY8OrB4oy6TR910=;
  b=fB0adwkyIKSJI7JRr0VkzNN09yuYY1YfwNcKXmMiMJOCy7arTeLRLkAI
   67seafGwM+wvTLi9LZDJl4pP5geCNJaXc6XbOTShdT1ewVvoLvVCcCitn
   HzkThsUwFxFjKH5q/8OiKJ4PnzxeczI5J70lpQiPJMDLUo7fCREokhOaN
   m58PzHG76R1e8NvIolJwmfJWFPJqAmgZn6vCJM2OMx1BF5lVPEZLVAd+Q
   ymmGhxSG6EL75PxOqeukwTfwgyFjmWzXZfUIITATbGD2XEBjiHVCnsObe
   VnKF39kuSt+z2dMJsbonT3wvj2lRg+m08fUrFAxc4MimYqpg4o7FchP6W
   w==;
X-CSE-ConnectionGUID: IL8nep76Rc6M/7XF1y9TMA==
X-CSE-MsgGUID: P1UlOGY3TmWdM27jYbon1Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6555013"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6555013"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 05:59:10 -0800
X-CSE-ConnectionGUID: OjbBryFvT/etiZLSGn3mOw==
X-CSE-MsgGUID: C8A2uxsTRqqgzJ1Te4oO9g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18373999"
Received: from gklab-096-123.igk.intel.com ([10.91.96.123])
  by fmviesa010.fm.intel.com with ESMTP; 17 Dec 2026 05:59:05 -0800
From: Michal Camacho Romero <michal.camacho.romero@linux.intel.com>
To: Baolu Lu <baolu.lu@linux.intel.com>
Cc: Ning Sun <ning.sun@intel.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Borislav Petkov <bp@alien8.de>,
	x86@kernel.org,
	iommu@lists.linux.dev,
	tboot-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Mateusz Mowka <mateusz.mowka@intel.com>,
	Adam Pawlicki <adamx.pawlicki@intel.com>,
	Pawel Randzio <pawel.randzio@intel.com>,
	Ranjan Dutta <ranjan.dutta@intel.com>,
	Periyakaruppan Kumaran Kalaiyappan <periyakaruppan.kumaran.kalaiyappan@intel.com>,
	Tian Teck Chong <tian.teck.chong@intel.com>,
	Lili Li <lili.li@intel.com>,
	Chun Yee Kong <chun.yee.kong@intel.com>,
	Stanislaw Remizowicz <stanislaw.remizowicz@intel.com>,
	Prabu Renganathan <prabu.renganathan@intel.com>,
	Ramanan Ganesan <ramanan.ganesan@intel.com>,
	Paul Mei <paul.mei@intel.com>,
	Baoli Zhang <baoli.zhang@intel.com>,
	Mirza S S Ilias <mirza.s.s.ilias@intel.com>,
	Rabindra Paikaray <rabindra.paikaray@intel.com>
Subject: Re: [PATCH v8 2/2] iommu/vt-d: Disable TXT TPRs before enabling queued invalidation
Date: Thu, 17 Dec 2026 14:55:18 +0100
Message-ID: <20261217135518.699554-1-michal.camacho.romero@linux.intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <204fc4d1-2f45-4af9-8717-d6c7a5b657d6@linux.intel.com>
References: <20261029134149.3498677-1-michal.camacho.romero@intel.com> <c7c6a9e88e0ce6ef0e4bf868b87e1f388b04bc9e.1793357321.git.michal.camacho.romero@linux.intel.com> <5c1bbc21-d148-4d56-b540-28ff32d67035@linux.intel.com> <20261215102528.672366-1-michal.camacho.romero@linux.intel.com> <204fc4d1-2f45-4af9-8717-d6c7a5b657d6@linux.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Baolu,

On 12/17/2026 2:37 PM, Baolu Lu wrote:
> Overall, this direction looks promising. However, since this would be
> the first time the Intel iommu driver enables abort dma mode, it needs
> careful review of the details - particularly around hardware capability
> checks, cache consistency across mode switches, compatibility with the
> existing boot flow, and even RMRR handling.
>
> Because of that, I'd suggest splitting the Intel iommu changes out of
> this mixed (x86 and iommu) series. That way, we can take the abort dma
> mode support first, and then build the TXT TPR handoff on top of it.

Thank you for the review. I agree, and I will split the work into three
parts:

1. The TBOOT patch ("x86/tboot: Add support for parsing DTPR table and
   disabling TPRs") goes upstream on its own, without the IOMMU part.

2. Abort-dma mode support for the Intel IOMMU driver becomes a new,
   separate patch with no TBOOT dependency. I will send it to the IOMMU
   list for its own review.

3. Once abort-dma mode support is merged, I will send the last patch,
   which uses the abort-dma mode functions to keep DMA protected after
   the TPRs are disabled.

Neither I nor anyone on my team knows the IOMMU driver well. Could you
and your team help us with the development and validation of part 2, in
particular in the areas you listed above?

Thanks,
Michal
