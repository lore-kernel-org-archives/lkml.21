Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613887;
	b=l+tFY/Ptg8xqRZ84G0l4RL7ZV0p6PwV7bMejkFU8XHzrgaFBvVqoddbXFOoSpvGNPlan
	 ZCjD5XNXPS47NCucG96KYdYnpYpordWJmYwP+z2pZfHakFTTLbMSC79GQOhXmW522oIG/
	 X8yagtqvKtpPLDXQJsXs3aZsEg8j5b+ANyWymJC2hgu5oefGtfCJ8mmXbDOPkeJIpWn3n
	 XkhjNQ3t1rDXkzbHiCOvxXhztBSm4pXsbQzdm0vB1F6gQlTmS9yzMYwT3De7TPnVFexhQ
	 +WN12QWCU6mjo3xDOlK4B9OCEdKVdAw7mJAoXjZJ7JbLY8AANt319EphYvidHUM2AnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613887;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:In-Reply-To:Message-ID:
	 References:MIME-Version:Content-Type;
	bh=B/b2xyRff93THOWh11lzK0Hweh86FJdsQJrKH7z/314=;
	b=2mkgY9EW6Bx9sRgNjqZwLzZ5MO7eiS03BOTw9TQlwLIv0YXKNWtWnwUU/cwbEKNNgRZa
	 aVgNebLluEHNBKvk6D6mXIDYCFUQr7nFjl84QGbf5XZQL1QGIR7Gzep2IGvCrEL0BGj0g
	 7ff1Q3dfCgWEFS+AKNMcFkbWI/E8q5bE8j09vvDTu2CbnObaphULzsfcJPpw+UluWxp+z
	 /b4DZ0xjmDux72jSHQOm7zPjrR3DBpCAjR5nWMWakTuxcnpWgZ+8gdqYww+sxhAoJfKGE
	 ES7Xffrb1AlE+dagIwoAO7gxau6FW+9AVH3m7FRpYcfMFHfh3sGFaAQFZKasVZt1/WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=aNeF8YYP;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 914C3606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:11:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 914C3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=aNeF8YYP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=B/b2xyRff93THOWh11lzK0Hweh86FJdsQJrKH7z/314=;
  b=aNeF8YYPxEdjCXseHRUKyuV52Vp+uSCEJx2fng7QEOG0LQilaKnBYhiC
   PhfHdSS9E6bDkV0lhnV8a+ke+OM4kArQ7LbfmywQycUXMJICmxIpysL0y
   J6iH5DSJpAT/+3PvwY3TpEfLSgU5bUuJTm7KgVsm146lXQ2l2CtAY9guW
   c=;
X-CSE-ConnectionGUID: 2Xkv+UhgQsGTREDZadRGdA==
X-CSE-MsgGUID: fIXNuZ+nTHy2zbJLz7+o2g==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,113,1794870000"; 
   d="scan'208";a="166098719"
Received: from dt-lawall.paris.inria.fr ([128.93.67.65])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 18:11:20 +0100
Date: Fri, 18 Dec 2026 18:11:20 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
cc: linux-kernel@vger.kernel.org, cocci@inria.fr, nicolas.palix@imag.fr, 
    srivatsa@csail.mit.edu, tglx@kernel.org, peterz@infradead.org
Subject: Re: [PATCH] scripts/coccinelle: add check for cpuhp state name
 suffixes
In-Reply-To: <20261207092913.538214-1-ptsm@linux.microsoft.com>
Message-ID: <7aa59762-8c93-a025-d313-54a3a03eb5e1@inria.fr>
References: <20261207092913.538214-1-ptsm@linux.microsoft.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

Hello,

I didn't really find a better way to do this, because there are a lot of
different argument permutations, and a lot of matching that requires
regular expressions, which can be slow.

I did try just checking for : in the string rather than a particular
collection of tags.  That gives some more results that may be worth
considering:

./arch/x86/kernel/cpu/common.c:431:1-18: WARNING: cpuhp state CPUHP_AP_ONLINE_DYN uses name "x86/lass:enable" (expected suffix (':online',))
./arch/x86/kernel/cpu/resctrl/core.c:1140:9-26: WARNING: cpuhp state CPUHP_AP_ONLINE_DYN uses name "x86/resctrl/cat:online:" (expected suffix (':online',))
./arch/x86/kernel/kvmclock.c:328:5-22: WARNING: cpuhp state CPUHP_BP_PREPARE_DYN uses name "kvmclock:setup_percpu" (expected suffix (':prepare',))
./drivers/clocksource/ingenic-timer.c:336:7-24: WARNING: cpuhp state CPUHP_AP_ONLINE_DYN uses name "Ingenic XBurst: online" (expected suffix (':online',))
./drivers/cpuidle/cpuidle-pseries.c:473:10-35: WARNING: cpuhp state CPUHP_CPUIDLE_DEAD uses name "cpuidle/pseries:DEAD" (expected suffix (':dead',))
./drivers/iommu/irq_remapping.c:157:1-18: WARNING: cpuhp state CPUHP_AP_ONLINE_DYN uses name "dmar:enable_fault_handling" (expected suffix (':online',))
./drivers/irqchip/irq-gic-v3.c:1409:1-26: WARNING: cpuhp state CPUHP_BP_PREPARE_DYN uses name "irqchip/arm/gicv3:checkrdist" (expected suffix (':prepare',))
./drivers/tee/optee/smc_abi.c:1641:13-30: WARNING: cpuhp state CPUHP_AP_ONLINE_DYN uses name "optee:probe" (expected suffix (':online',))
./kernel/fork.c:890:1-18: WARNING: cpuhp state CPUHP_BP_PREPARE_DYN uses name "fork:vm_stack_cache" (expected suffix (':dead',))
./kernel/scs.c:110:1-18: WARNING: cpuhp state CPUHP_BP_PREPARE_DYN uses name "scs:scs_cache" (expected suffix (':dead',))

julia
