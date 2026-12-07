Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796624977;
	b=RADT/JkUHsU6WbKqCNIB/D04Ca7M2yjqYLZD34N8RVJOy8zQaabTWjXfZa/ipjgcFh58
	 DT+IEgjoAP02czQXe/JESYPPvfZgjMaHah0zrAqb0vOUluCg1ukccAjRT0cxJTFTizf9a
	 HeAea4XhttPwzFYajWfLvLwYiLFb/ZGOs03wRGYCu196/7jNn080JtQxy6wrfm0TMbRj4
	 d74ZLYXXV9gPMCuIvoAjKB06fKIa7IF+eglRgwMukI9zEGzTuJNt/tmC/3w6bfJEwsrwf
	 x8Sy+Bqu7CbddrwLFzXuA1zHvejGzX7h2SB5jOklrNAox+4QY+Tbtjh3gvzWYg26FnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796624977;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=oUcimKgXmFIXSrXnQYKTCyeH1h9jT4nGdv0620QoFp8=;
	b=37RS5JKyWH5w5lNXsS1QKkgyc1hh2rf2I/235KcTY0q+/1MaEvKbXg1chXhEy1MYyjkS
	 kIZJm50rwYFuyYyZsJtCcf5JVVDyRfw1PMj5AMduqQz/T7UFKECm3G9EShDWxxHBSsD2F
	 8YiYhc4GI8Priogv+qQtE+uH08XMvL7G+AXqSGrJ+5uqp0/1xo24T4+l3LcXfd+XJTLGm
	 6zceuW35aM9Dm5jpPzs6l6FSg+tObPXUMK9IktDNqbe8o/GMS7gL5llUUBCroBxbndrqY
	 /NG3x5uoXzA7J+R7mIM43v1Ha7/giJ89ozD6OV2+5lRxzm3RbQqB0p9h19rWXsUWzgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nXF4D1d3;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52504606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 06:29:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52504606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nXF4D1d3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796624978; x=1828160978;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=oUcimKgXmFIXSrXnQYKTCyeH1h9jT4nGdv0620QoFp8=;
  b=nXF4D1d3Er4hhwHrz0PFmRS2aVcuDs07JxEDmK/9LMogzOhNNs7lGnFx
   hH5lZ3QhEE//5qqZKWJhqxpmgI03aczQuuJNEkOQ8mBajcRFnSVe++K/H
   XhDDtdYDiBdQCjWFXODfH9gv7ADoM2rnGsjhXGc8ge4wg/nmWRC3TkVyu
   dG0pZ6Vl24Af6vuD2UGxu631tCZNR/40ixHBNDa2HjTJHbVKgWk4cc0Ku
   SqJdwxWHGg5Lt0Ox+CM1X8txjisE6udR/ioKrSV5TpjNyfaEtG6OnBEIz
   9au5lwUrsPJEa+8F2IgpXSUJAyV0pS0tHKelyfSImVtnNNHfmlckycNZA
   Q==;
X-CSE-ConnectionGUID: BImJEdzmT5u5OZBjLK1+FA==
X-CSE-MsgGUID: Vw2o02z0RnqWlRpMx3xaqA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5531678"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5531678"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 22:27:42 -0800
X-CSE-ConnectionGUID: k1J4m1IoTA6yW/nDe2+EhA==
X-CSE-MsgGUID: nJMbQhANTWi+IbvyKrwaUw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14733686"
Received: from unknown (HELO [10.238.2.182]) ([10.238.2.182])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 22:27:39 -0800
Message-ID: <5f7afb08-3883-476e-ba92-fe932975fb7c@linux.intel.com>
Date: Mon, 7 Dec 2026 14:27:36 +0800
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
Subject: Re: [PATCH 3/4] perf/x86/intel: Remove redundant cpu_has_xfeatures()
 checks
To: Eric Biggers <ebiggers@kernel.org>, x86@kernel.org,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>
Cc: linux-kernel@vger.kernel.org, Christoph Hellwig <hch@lst.de>,
 Kan Liang <kan.liang@linux.intel.com>, Peter Zijlstra
 <peterz@infradead.org>, Jiaming Zhang <r772577952@gmail.com>
References: <20261206051225.298193-1-ebiggers@kernel.org>
 <20261206051225.298193-4-ebiggers@kernel.org>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261206051225.298193-4-ebiggers@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

LGTM. Thanks.

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>


On 12/6/2026 1:12 PM, Eric Biggers wrote:
> Remove the cpu_has_xfeatures() checks from
> __intel_update_pmu_xregs_caps(), since they are redundant with the
> corresponding X86_FEATURE_* checks.  fpu__init_system_xstate() already
> disables XSAVE (and therefore XSAVES), AVX, AVX512F, SHSTK (and
> USER_SHSTK), and APX if their required xstate components are missing.
>
> Also simplify the AVX-512 case to OR in XFEATURE_MASK_AVX512 directly.
>
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>
> ---
>  arch/x86/events/intel/core.c | 22 ++++++----------------
>  1 file changed, 6 insertions(+), 16 deletions(-)
>
> diff --git a/arch/x86/events/intel/core.c b/arch/x86/events/intel/core.c
> index e752111f5ecd7..2f6ad6121a815 100644
> --- a/arch/x86/events/intel/core.c
> +++ b/arch/x86/events/intel/core.c
> @@ -6255,8 +6255,7 @@ static inline void __intel_update_pmu_xregs_caps(struct pmu *pmu)
>  	if (!boot_cpu_has(X86_FEATURE_XSAVES))
>  		return;
>  
> -	if (!boot_cpu_has(X86_FEATURE_XMM) ||
> -	    !cpu_has_xfeatures(XFEATURE_MASK_SSE, NULL))
> +	if (!boot_cpu_has(X86_FEATURE_XMM))
>  		return;
>  
>  	/*
> @@ -6266,22 +6265,13 @@ static inline void __intel_update_pmu_xregs_caps(struct pmu *pmu)
>  	 */
>  	x86_pmu.ext_regs_mask |= XFEATURE_MASK_SSE;
>  
> -	if (boot_cpu_has(X86_FEATURE_AVX) &&
> -	    cpu_has_xfeatures(XFEATURE_MASK_YMM, NULL))
> +	if (boot_cpu_has(X86_FEATURE_AVX))
>  		x86_pmu.ext_regs_mask |= XFEATURE_MASK_YMM;
> -	if (boot_cpu_has(X86_FEATURE_APX) &&
> -	    cpu_has_xfeatures(XFEATURE_MASK_APX, NULL))
> +	if (boot_cpu_has(X86_FEATURE_APX))
>  		x86_pmu.ext_regs_mask |= XFEATURE_MASK_APX;
> -	if (boot_cpu_has(X86_FEATURE_AVX512F)) {
> -		if (cpu_has_xfeatures(XFEATURE_MASK_OPMASK, NULL))
> -			x86_pmu.ext_regs_mask |= XFEATURE_MASK_OPMASK;
> -		if (cpu_has_xfeatures(XFEATURE_MASK_ZMM_Hi256, NULL))
> -			x86_pmu.ext_regs_mask |= XFEATURE_MASK_ZMM_Hi256;
> -		if (cpu_has_xfeatures(XFEATURE_MASK_Hi16_ZMM, NULL))
> -			x86_pmu.ext_regs_mask |= XFEATURE_MASK_Hi16_ZMM;
> -	}
> -	if (cpu_feature_enabled(X86_FEATURE_USER_SHSTK) &&
> -	    cpu_has_xfeatures(XFEATURE_MASK_CET_USER, NULL))
> +	if (boot_cpu_has(X86_FEATURE_AVX512F))
> +		x86_pmu.ext_regs_mask |= XFEATURE_MASK_AVX512;
> +	if (cpu_feature_enabled(X86_FEATURE_USER_SHSTK))
>  		x86_pmu.ext_regs_mask |= XFEATURE_MASK_CET_USER;
>  
>  	dest_pmu->capabilities |= PERF_PMU_CAP_EXTENDED_REGS;
