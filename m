Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628372;
	b=vPOFzZG6q2Hewvu6iTMCO7BqA0OTcKUehze7IwQk343CjcnJIxpockmUta0AbBTuJG9U
	 Sow8AtxvNMRBHx1FxnK316jxJnvtbRa1t4V+yhpQKYLbKtFKzo3TcSJasm2800W6QlflR
	 t/yrO6HIOavCKdw6xKfo7VDVpmlxGOiMYPoYa+y4K3h8yj3e01RSUKDgCgZJngC79FQpm
	 JmSqyTu5yslm9oStRHeZu4aUsMuNvTjEF3uGcWAh+akiA2shizXbvDL9gCRdE9m2gPp4F
	 aW2uvMNmzhFaoMdBT8IBD3fv9xEb7TkFx6o2UJz164EiSegH/rJYrP2H0unnSxvbrMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628372;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Cc:Subject:From:To:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=OLlVkVZt6dmjQO1czBIoBn5GOGrq+XFz5W0hrWtbzRk=;
	b=3QGaiW7Cp+HzqY6vIVXDHxEQ5OIEFoFfSl9V81xHmfGcl8yX3Wy+lsH8NCG19D5fRNaT
	 8AZulBBKB9oNRDxeweXkfmCxfTBlXOetgyMnoOXbqq+MW7XJCfLWoWfmuY8yvGypqlBrv
	 5zvx99v3GYAoCMD4JYpvvGPT7A54h0IXR8KKTts8ZasmN0+Phrbhg5BOzEpBzOzBLyYbK
	 cKi7JKQBNxPJkua0YXVqFPRlG5Fusp3kPlvq1B5/LgF6JNUMATgKMdwSQXBsDCvukiWIx
	 Q5QneDZO/u0Wsfjyr3QUjSgkskyizriGU1kCU5HS6Q+dzJ1pw/JTYCBhirprwai2SeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cYN8ZJ2l;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CFED606A333
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 07:26:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CFED606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cYN8ZJ2l
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796628372; x=1828164372;
  h=message-id:date:mime-version:cc:subject:from:to:
   references:in-reply-to:content-transfer-encoding;
  bh=OLlVkVZt6dmjQO1czBIoBn5GOGrq+XFz5W0hrWtbzRk=;
  b=cYN8ZJ2labZrISizBX8eoym6OfIfIhlJEGq9OxXeUk2pkMHC8m3eOBQQ
   5b2dwB1Bz5Ge8to6x+yPEgltjXeIzgiyaTsIxOLYcEFPT1a22jr2FPPaG
   iiUJiOjRoAeJcAbKeQb3jzk0HiJznkmL6rkYd4VoBF5iMLo8CCIwoWVhu
   YyZ/3RVSw/CWejT3CzDIB5nHllOB7Y9OgvRl/3k2iuGmmnPyeVzdkl6RA
   +X/f7elNQYxaycLFEldF+Rrlz++pwBqNdaPoWGU3uH6QFuBqOpcEZGeFH
   SNVRh3flzr1CMtG3mkPSz4XTp6Te+9JqA5IcoZDOJZaYMwPp5it7L9f8j
   g==;
X-CSE-ConnectionGUID: GIH+2nSNR6i+Q3u2oKzJjg==
X-CSE-MsgGUID: 9K+lzLkyQtWfvvo0IrasUg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5604662"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5604662"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 23:26:11 -0800
X-CSE-ConnectionGUID: DM8e2njyTqq6WZPNdHMDVg==
X-CSE-MsgGUID: /CqMRkkJRsu5Sq6jzfy+/g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="15134696"
Received: from unknown (HELO [10.238.1.144]) ([10.238.1.144])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 23:26:09 -0800
Message-ID: <6daefcdf-7b16-480c-b650-70ab3d0bc45f@linux.intel.com>
Date: Mon, 7 Dec 2026 15:26:06 +0800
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
Cc: Elkin Cruz <elkin@google.com>, Ahmed Abdelfattah
 <me@ahmedabdelfattah.dev>, Runyu Xiao <runyu.xiao@seu.edu.cn>,
 iommu@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/7] iommu/vt-d: Set up scalable mode context entries for
 DMA aliases
From: Baolu Lu <baolu.lu@linux.intel.com>
To: Joerg Roedel <joro@8bytes.org>
References: <20261207063418.2193300-1-baolu.lu@linux.intel.com>
 <20261207063418.2193300-3-baolu.lu@linux.intel.com>
Content-Language: en-US
In-Reply-To: <20261207063418.2193300-3-baolu.lu@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/2026 2:34 PM, Lu Baolu wrote:
> From: Ahmed Abdelfattah<me@ahmedabdelfattah.dev>
> 
> In scalable mode, devices behind a PCIe-to-PCI bridge can't do DMA at
> all. Their requests carry the bridge's alias requester ID, and the
> context entry for that ID is never written, so every request faults:
> 
>    DMAR: [DMA Read NO_PASID] Request device [0000:02:00.0]
>      fault addr 0xfffff000 [fault reason 0x02]
>      Present bit in context entry is clear
> 
> pci_pasid_table_setup() and pci_pasid_table_teardown() only act when
> they are called for the device itself. pci_for_each_dma_alias() reports
> an alias that comes from an upstream bridge with the bridge as @pdev,
> so these aliases are skipped. An identity domain doesn't help either,
> as the device still needs the context entry.
> 
> Legacy mode is fine, because domain_context_mapping_cb() and
> domain_context_clear_one_cb() have no such check, and the same check
> was already removed from the pass-through path in commit 64f792981e35
> ("iommu/vt-d: Remove device comparison in context_setup_pass_through_cb").
> 
> Drop it from both callbacks, so the alias context entry points to the
> device's PASID table and is cleared again when the device is released.
> 
> Fixes: 301f1a80487f ("iommu/vt-d: Setup scalable mode context entry in probe path")
> Fixes: 81e921fd3216 ("iommu/vt-d: Fix NULL domain on device release")
> Cc:stable@vger.kernel.org
> Signed-off-by: Ahmed Abdelfattah<me@ahmedabdelfattah.dev>
> Signed-off-by: Lu Baolu<baolu.lu@linux.intel.com>
> ---
>   drivers/iommu/intel/pasid.c | 6 +-----
>   1 file changed, 1 insertion(+), 5 deletions(-)

Sashiko reported two issues regarding this change:

https://sashiko.dev/#/patchset/20261207063418.2193300-1-baolu.lu%40linux.intel.com

Both of these are known issues that should be addressed in separate
patches. For instance, a potential fix is currently under discussion
here:

https://lore.kernel.org/r/20261204113040.11660-1-catoipan@163.com

Thanks,
baolu
