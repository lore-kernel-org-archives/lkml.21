Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797947783;
	b=UfgMDTwcbG73XfE4F2K5yS+CsLoLiwIzQpaQECzuTUaSys+yvbiqeD9VXC74nlG86gEq
	 iJEDsRCXo8mepawsfECfAxMDPHLvqZBabuuFpvP/05jH96vo8dw++2V6ma0gVYLcv5D29
	 X33dsjvx7Wire0GQU9Xkb91JzCNWDn+JuBUHQmXLn8nMoPhD6rTCZmd5qjygwMX8g+2G6
	 I90AzZLWAHzyz8GPi+ZsXoEPIh8JsElDBuwPvCnNxW3njxtX7GkEtyCkrb6BNJRk61pLD
	 HhVn5NBBpamqGIOtYGgF0iNBhA3mXdmyv1Y5Fl70lNud+TwxKgZDW4d0cSESSlTvKtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947783;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:In-Reply-To:Message-ID:
	 References:MIME-Version:Content-Type;
	bh=gF3IrhiXyYnJFniv0QMbAHOvF8p1FrypsDAJ9+yOTRk=;
	b=3YHiiz4/fAxKvdU3ZTZ7R3ltkA0eXQWXscmSqpk9oQev2P/McDjj+unpQgGQRC/8LzmI
	 VjgSjaz0lO107s+ZXauTSZp5SSaE3dv6x+b4CYUab9ICZSce131LLDh8GTzr1GK/6dLaX
	 /4vD/AqxKhjyS/RbUGIhSPmfy04zntLIYFKmpor++K2uI+rtka2XCd/Glzpu7vk2rOh1k
	 Fx6qVoWHwZCPI9jchY/OUwD7OfyHA9mdIMAqFme3zgYd/A4RoP+t/mrY7FPR1CwVM/8Wn
	 oeJYr8jkguI9mcnvA0Xxb4FCKw+myT02VCZNlRN0qe0Uchsg8FTGLqdtXJFIvUPokdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=BJufS2fh;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BFFB606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:56:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BFFB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=BJufS2fh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=gF3IrhiXyYnJFniv0QMbAHOvF8p1FrypsDAJ9+yOTRk=;
  b=BJufS2fh9qVz52h0xm9S6llM9KTLdL8Y+O0srTaixEXN3xkZz8I/i4yU
   Bes8kjtpFB6SvsLYymctHGyouSPZR8Cy5YUZo+Bf3BdZZtBhawieSSw18
   dCBhrBrVudxfFo1/QRCA4Z88IXvifoxroLM+M4kkJhiqW/Y6+CwTACzNs
   c=;
X-CSE-ConnectionGUID: tDmlKjSXTN+dkzsl4zanYQ==
X-CSE-MsgGUID: TpyepVCvReWppOtAqN7rLQ==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,119,1794870000"; 
   d="scan'208";a="311630416"
Received: from dt-lawall.paris.inria.fr ([128.93.67.65])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 14:56:15 +0100
Date: Tue, 22 Dec 2026 14:56:15 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
cc: linux-kernel@vger.kernel.org, cocci@inria.fr, nicolas.palix@imag.fr, 
    srivatsa@csail.mit.edu, tglx@kernel.org, peterz@infradead.org
Subject: Re: [PATCH] scripts/coccinelle: add check for cpuhp state name
 suffixes
In-Reply-To: <467038e7-ab50-435f-b370-37e82b1ab012@linux.microsoft.com>
Message-ID: <18880e7-1cd6-f93d-99f-794b994d6ebe@inria.fr>
References: <20261207092913.538214-1-ptsm@linux.microsoft.com> <7aa59762-8c93-a025-d313-54a3a03eb5e1@inria.fr> <467038e7-ab50-435f-b370-37e82b1ab012@linux.microsoft.com>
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



On Tue, 22 Dec 2026, Prasanna Kumar T S M wrote:

>
> On 18-12-2026 22:41, Julia Lawall wrote:
> > Hello,
> >
> > I didn't really find a better way to do this, because there are a lot of
> > different argument permutations, and a lot of matching that requires
> > regular expressions, which can be slow.> I did try just checking for : in
> > the string rather than a particular
> > collection of tags.  That gives some more results that may be worth
> > considering:
> >
> > ./arch/x86/kernel/cpu/common.c:431:1-18: WARNING: cpuhp state
> > CPUHP_AP_ONLINE_DYN uses name "x86/lass:enable" (expected suffix
> > (':online',))
> > ./arch/x86/kernel/cpu/resctrl/core.c:1140:9-26: WARNING: cpuhp state
> > CPUHP_AP_ONLINE_DYN uses name "x86/resctrl/cat:online:" (expected suffix
> > (':online',))
> > ./arch/x86/kernel/kvmclock.c:328:5-22: WARNING: cpuhp state
> > CPUHP_BP_PREPARE_DYN uses name "kvmclock:setup_percpu" (expected suffix
> > (':prepare',))
> > ./drivers/clocksource/ingenic-timer.c:336:7-24: WARNING: cpuhp state
> > CPUHP_AP_ONLINE_DYN uses name "Ingenic XBurst: online" (expected suffix
> > (':online',))
> > ./drivers/cpuidle/cpuidle-pseries.c:473:10-35: WARNING: cpuhp state
> > CPUHP_CPUIDLE_DEAD uses name "cpuidle/pseries:DEAD" (expected suffix
> > (':dead',))
> > ./drivers/iommu/irq_remapping.c:157:1-18: WARNING: cpuhp state
> > CPUHP_AP_ONLINE_DYN uses name "dmar:enable_fault_handling" (expected suffix
> > (':online',))
> > ./drivers/irqchip/irq-gic-v3.c:1409:1-26: WARNING: cpuhp state
> > CPUHP_BP_PREPARE_DYN uses name "irqchip/arm/gicv3:checkrdist" (expected
> > suffix (':prepare',))
> > ./drivers/tee/optee/smc_abi.c:1641:13-30: WARNING: cpuhp state
> > CPUHP_AP_ONLINE_DYN uses name "optee:probe" (expected suffix (':online',))
> > ./kernel/fork.c:890:1-18: WARNING: cpuhp state CPUHP_BP_PREPARE_DYN uses
> > name "fork:vm_stack_cache" (expected suffix (':dead',))
> > ./kernel/scs.c:110:1-18: WARNING: cpuhp state CPUHP_BP_PREPARE_DYN uses name
> > "scs:scs_cache" (expected suffix (':dead',))
>
> Some of these like scs:scs_cache, fork:vm_stack_cache are left out as I
> thought they were named intentionally.
>
> Flagging ":DEAD", ": online", ":online:" are false positives I think.
>
> My 'make' specified ARCH=arm64 so I think files under arch/x86 were not
> analyzed by the script.
>
> Using regular expression is slow as Nicolas pointed out. v2 doesn't use
> regular expression and it is close to 60x faster.

I also didn't use a regular expression.  I just cut the string at a :.  I
don't know python at all though, so I just wrote it with OCaml.

But if you think that your versions finds everything that is useful to
find, then I can apply your patch.

julia
