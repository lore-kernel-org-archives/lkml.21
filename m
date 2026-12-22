Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797947512;
	b=B/p7grfC9AoENwR1wLPkhWY6KZFzyVHshv6e/RHNol0KOCeUrJbAcU+WUlizCgmX2Bb3
	 EDOcB6aAZGIRqE9at63tbP5imJux7Z0leqOsgHsJzMH2J2emLcdw+I3BUl/AXKeWynEB5
	 ux4D28eoYQu0Nnp5HAjbBrSJB3UG3bj2t674AJoX6Ybe7bRNFxWqvwNQRfCZk4M2SlSIP
	 KlJRWpelSJbRwdXf9hz/GfMyCendA2ZbJAG/HiIS+2NEkr0R2AClRu8WL8L2H7cONWATx
	 mzTJ9S6E7ne7isiS6b1KJhnnECylLsQcJxnK7sM9s5i8GZFwGbGXJAhMDypyir9yjkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947512;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=C0/qJ9xfihe76DnnU5ttRmV9TRJKdhdyU/bLUSeex9A=;
	b=aSv/b/V9a75XrvQr/CJ5MFhJnvDBeYRGjISMcLzJwvEETM4+Q5TubShZw16UA9KC2BWL
	 sRyWiJKeKaH+7M+d+NVIXMPKXjdgzbJRpCVygVwoi6cStfrRkaqZmse6kofIxc9wnESwT
	 j2IS8TXfizP65c/o/giiUay8xShMFypMmjwvKZGnAadE91+Ivz9UCt+lAOneTKO7/8gvD
	 qcM51qyI0VfkUV+TYeruA+A0uv1+RUIonzeWWBt0SsMEXtX9NO8Er2ro49tBhqyrN2IUz
	 plSbgQL+8sMd2H08Fqawy/rWNrT0bHoXJaoKrMHLzyJFpX9lkgKpIvny/HXqTUvVWlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=jbQuu7Ty;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 81489606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:51:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81489606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=jbQuu7Ty
Received: from [192.168.1.10] (unknown [52.172.102.219])
	by linux.microsoft.com (Postfix) with ESMTPSA id E039220B7167;
	Tue, 22 Dec 2026 05:51:49 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com E039220B7167
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797947511;
	bh=C0/qJ9xfihe76DnnU5ttRmV9TRJKdhdyU/bLUSeex9A=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=jbQuu7TyNbX1SLrlmVNYpuDs0tt2906IhFeCPNTgUTHzHUG0EN+MJdVS1eutThHuQ
	 GH+VSsm0JW4TctLO9uV0CcwkXrt+25B3JCqysFuGc/l62wZXW2dd+hWamDxDbnvoYt
	 FHtERNuHHHjBISSwLb3obDnJmzpFn7Y7vxTM+ruA=
Message-ID: <467038e7-ab50-435f-b370-37e82b1ab012@linux.microsoft.com>
Date: Tue, 22 Dec 2026 19:21:47 +0530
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
Subject: Re: [PATCH] scripts/coccinelle: add check for cpuhp state name
 suffixes
To: Julia Lawall <julia.lawall@inria.fr>
Cc: linux-kernel@vger.kernel.org, cocci@inria.fr, nicolas.palix@imag.fr,
 srivatsa@csail.mit.edu, tglx@kernel.org, peterz@infradead.org
References: <20261207092913.538214-1-ptsm@linux.microsoft.com>
 <7aa59762-8c93-a025-d313-54a3a03eb5e1@inria.fr>
Content-Language: en-US
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
In-Reply-To: <7aa59762-8c93-a025-d313-54a3a03eb5e1@inria.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 18-12-2026 22:41, Julia Lawall wrote:
> Hello,
> 
> I didn't really find a better way to do this, because there are a lot of
> different argument permutations, and a lot of matching that requires
> regular expressions, which can be slow.> I did try just checking for : in the string rather than a particular
> collection of tags.  That gives some more results that may be worth
> considering:
> 
> ./arch/x86/kernel/cpu/common.c:431:1-18: WARNING: cpuhp state CPUHP_AP_ONLINE_DYN uses name "x86/lass:enable" (expected suffix (':online',))
> ./arch/x86/kernel/cpu/resctrl/core.c:1140:9-26: WARNING: cpuhp state CPUHP_AP_ONLINE_DYN uses name "x86/resctrl/cat:online:" (expected suffix (':online',))
> ./arch/x86/kernel/kvmclock.c:328:5-22: WARNING: cpuhp state CPUHP_BP_PREPARE_DYN uses name "kvmclock:setup_percpu" (expected suffix (':prepare',))
> ./drivers/clocksource/ingenic-timer.c:336:7-24: WARNING: cpuhp state CPUHP_AP_ONLINE_DYN uses name "Ingenic XBurst: online" (expected suffix (':online',))
> ./drivers/cpuidle/cpuidle-pseries.c:473:10-35: WARNING: cpuhp state CPUHP_CPUIDLE_DEAD uses name "cpuidle/pseries:DEAD" (expected suffix (':dead',))
> ./drivers/iommu/irq_remapping.c:157:1-18: WARNING: cpuhp state CPUHP_AP_ONLINE_DYN uses name "dmar:enable_fault_handling" (expected suffix (':online',))
> ./drivers/irqchip/irq-gic-v3.c:1409:1-26: WARNING: cpuhp state CPUHP_BP_PREPARE_DYN uses name "irqchip/arm/gicv3:checkrdist" (expected suffix (':prepare',))
> ./drivers/tee/optee/smc_abi.c:1641:13-30: WARNING: cpuhp state CPUHP_AP_ONLINE_DYN uses name "optee:probe" (expected suffix (':online',))
> ./kernel/fork.c:890:1-18: WARNING: cpuhp state CPUHP_BP_PREPARE_DYN uses name "fork:vm_stack_cache" (expected suffix (':dead',))
> ./kernel/scs.c:110:1-18: WARNING: cpuhp state CPUHP_BP_PREPARE_DYN uses name "scs:scs_cache" (expected suffix (':dead',))

Some of these like scs:scs_cache, fork:vm_stack_cache are left out as I 
thought they were named intentionally.

Flagging ":DEAD", ": online", ":online:" are false positives I think.

My 'make' specified ARCH=arm64 so I think files under arch/x86 were not 
analyzed by the script.

Using regular expression is slow as Nicolas pointed out. v2 doesn't use 
regular expression and it is close to 60x faster.

> 
> julia
