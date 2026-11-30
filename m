Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796077367;
	b=HqUMTUFy1ui9+Q9l32ce3Nyw/EapImshe7mni09z75YXOtOe30f1j24UVWaIL5J8SZNj
	 hje3sltip6bnhub2D9BVpfga/bOmKdSp8wQ7n7C7/f95v6lybGoLeqePB+IFl12RZp+Wj
	 FLB7PMvjpl7W1OUPzx9PL0IziIl+ZuBTMBfPODuJyUwNgQfUl+UVPgT1zW6SqAXU36DkU
	 tONs8X7HzKA+7TRHOKms8XubT6Y2EZ0l/5v7RmtlWEUGqPjUQTlO5bqTjy1vAdw6CoewE
	 54T7qdX0nvDXSj1haWKAll3YogD62ZPmZg0hrM3irKWpK7sJfHE3U/WgdoXZo/asqOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077367;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:From:Content-Language:
	 Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ruiZWbR+bWxVna9aGbgPy0WX3YcsxPnxNx0JJx3Uwus=;
	b=kQTtRcJykFTpgEqMuVJP+1upnzditpSRXmlIs4QJ0uN7qhYJJZ17pwi+vXRqaVJlRY/5
	 HD/5zA3S85oYC5M/Hganv3USFqkMMYInJImttB3YPBPVSwfwv52hj/ZZ0/y4yHNqoobsI
	 HAqyK8Vjiidy41TJb9ZNYMJb2w7/WmnFVaxSdav2oAUd0nt3b9kwEpcrFfMa4tJwSYkqf
	 V1DshwiOEMU6sG82RyNrVWuGthzS+7JK90PBvYvyMr71qA59frBIgmhLiOpFf6VibL4dK
	 Jv0TzgCdtmjXqCUKDbf9Sb6WuHmE+XJwFzeq47buZI2Tb83HX8RkZkgwhRjNzHss+nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QnaTaAN1;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09762606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:22:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09762606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QnaTaAN1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796077368; x=1827613368;
  h=message-id:date:mime-version:subject:to:references:from:
   in-reply-to:content-transfer-encoding;
  bh=ruiZWbR+bWxVna9aGbgPy0WX3YcsxPnxNx0JJx3Uwus=;
  b=QnaTaAN17rdKFZB7MYhT5TLT2MYwrBWh2oRdsKnSQOaRSqXXqdPTMOxW
   SbkrFaaA0tClqiZqhJTO1QVJdzWinndSFxXCfFnS39v06DhIFRUvujip2
   NbnZAHvXfvKb8G0vKNU83GDYOS7G9UE+AJXiysx0u5TGA6EIQiE8Vsc6Q
   qakXRVUE5PnggyjywvHhjGtDJlznMpBiXn7homUeeNmqlQn629i5B2lPf
   S146g6XYLsLsyMFdLfWwwhnI8BMOgL1aiVB6RXLkqK0VAgz+6ukmMRVO8
   up3e5K6VNbAMgffGesRx93ipxve3pARKUijwFs9TocgG80FnStNDsRCaz
   Q==;
X-CSE-ConnectionGUID: NpJJUBG6QAWP/8Y+Jdc12w==
X-CSE-MsgGUID: Rw+h3UwQRveyaGo1AsqeKQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4947944"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4947944"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 14:22:47 -0800
X-CSE-ConnectionGUID: mZO9uWRAQvKPu7ThnOV+KQ==
X-CSE-MsgGUID: pPQUS2XzTFestcX97EhJbw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13032434"
Received: from smithj1-mobl2.amr.corp.intel.com (HELO [10.125.110.215]) ([10.125.110.215])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 14:22:46 -0800
Message-ID: <e3c49eeb-2b5d-42f6-8119-1a568244565c@intel.com>
Date: Mon, 30 Nov 2026 14:22:44 -0800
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
Subject: Re: [PATCH] x86/virt/tdx: Add command line param for DPAMT
To: Nikolay Borisov <nik.borisov@suse.com>,
 Rick Edgecombe <rick.p.edgecombe@intel.com>, bp@alien8.de, hpa@zytor.com,
 kas@kernel.org, linux-kernel@vger.kernel.org, mingo@redhat.com,
 tglx@kernel.org, x86@kernel.org, chao.gao@intel.com, yan.y.zhao@intel.com,
 yilun.xu@intel.com
References: <20261126005417.976523-1-rick.p.edgecombe@intel.com>
 <5e0136bc-43c9-4f7d-8689-b58515a55992@suse.com>
 <4f12ddd9-3a63-4028-af36-002a5c80d757@intel.com>
 <b7206c40-f81c-4c2d-9f61-4eaedb1cb375@suse.com>
From: Dave Hansen <dave.hansen@intel.com>
Content-Language: en-US
Autocrypt: addr=dave.hansen@intel.com; keydata=
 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
In-Reply-To: <b7206c40-f81c-4c2d-9f61-4eaedb1cb375@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 11/30/26 14:17, Nikolay Borisov wrote:
> On 30.11.26 г. 22:42 ч., Dave Hansen wrote:
>> Approximately all of these TDX patch series are too big. They're too big
>> to review effectively and too big to merge quickly. DPAMT support makes
>> them even bigger. So, if we have the opportunity to split a series into
>> two pieces: one ignoring DPAMT, and a later one not ignoring it, I'm all
>> for it.
> 
> Sure, however, right now there is DPAMT code which seems to add noise to
> the existing series. I'm now in the process of looking at the TDX
> connect stuff and in it there are patches which specifically deal with
> DPAMT. If it's going to be optional for the time being then why bother
> having the code there as well ? Specifically I'm referring to :
> 
> coco/tdx-host: Enable trusted DMA on IOMMUs on device connect

It's just that: optional. I'm trying to give flexibility to the series
authors, not say they must or must not have DPAMT support in the initial
batch of code.

If you as a reviewer think it would be good for patch authors to take
advantage of that flexibility, then that's great feedback to give.

Make sense?
