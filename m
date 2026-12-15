Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=128.30.2.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797317273;
	b=1jaqNh6dsN+xRx7SXF4f7tyfkKBOlWnSRZJgWcXiEoYLwsVyD2hwZ+Q8dRrQO1mVwVLE
	 F3QeSvLxWMFxCNuT4/o1mO1w3km7wf8c+AG7+iJ+mHaGtkGOhhs1xbxAajD4DCPEoZcQS
	 6w4wEDCrjqNWrQZR26Na2pDQ3YsHSKuhO6D7QVYNZj96G4bVnBjskUakzI3CbvyQRNp+H
	 UqG8rPkikhaoqjl/YIIxWSnlni5DQw8zo4wfRJ+iYLlcTP4lQqnWNjaNUDATmyNd2TF+W
	 Sk95S0HN+raWG7+NhvzGO1NISCVW0tmVrmusxxxIDgop05Sws868N5cC4DdSkQpyIAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797317273;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=K2MnCXV9+STovmINNFJjdax9prbQA6hs1/Roft5AMIs=;
	b=wqm2wosMdsjli3mtHaPqf1qMv1z27XIrnsO3RMr6mh8wQx89GKX6HATyTAQUazgdfsQo
	 0qN05G632TZomVfwLeVQIpFO99X/HocOrzeR3cUZrR2w5eHg+whYSxNK+jfHSfwiiOPUi
	 toaA8t83sePcXDjF8+I2oCc3EKiX/Z8a+RXJWVi5uyNJ1/iRiIB1Ngkx7hqvUz0qCrWmu
	 DEm7gDkdfwGzm/JI/22aYb+LXMzsmxG40dfBLAjxT2w1aLcg5oR1X5ShLC2nChOinpgMb
	 hxABbMYClAyYfqlKSipFhp/mxAetDtJ1iG/4Qygj2UrWOidJiGVrVNXo/cOc+cijPiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=csail.mit.edu;
	spf=pass smtp.mailfrom=csail.mit.edu;
	dkim=pass header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=DSEReNJR;
	arc=none smtp.remote-ip=128.30.2.78
Received: from outgoing2021.csail.mit.edu (outgoing2021.csail.mit.edu [128.30.2.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E643D606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:47:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E643D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=DSEReNJR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=outgoing.csail.mit.edu; s=test20231205; h=In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=K2MnCXV9+STovmINNFJjdax9prbQA6hs1/Roft5AMIs=; t=1797317272; x=1798181272; 
	b=DSEReNJRGV2hJpvWJevzOcggDWny9rBv/FpnyhQ8xsz2TkwlPxIDFVPT9l1VasnpAZLqocOJrAn
	FRfpk7rHP64VvdcCslcppqtvXilt7k+OJX/0rz9JMtEZpUqsyZtMw47ueuPfeuzr0TtLAJi5WqhGc
	BvVF056Mh6uB4u64EY9XU2BlM9X52iDYHt88+G1VMv486/mTxOZthP00c5T1RmAgZjYE3YBszfERk
	ZWOoBxor5aO8Z/0BHSPJJXOsiERTbqQVcn127ybPe3UODDb09xwDUzXwMGP7yTr7NNv7uTVLsNXw2
	Ci1Ei6g7IvvFZNzfASulg956Lc8lYkqifwUw==;
Received: from [167.220.238.95] (helo=csail.mit.edu)
	by outgoing2021.csail.mit.edu with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <srivatsa@csail.mit.edu>)
	id 1xdMKE-008QKR-AA;
	Tue, 15 Dec 2026 01:47:50 -0500
Date: Tue, 15 Dec 2026 12:17:44 +0530
From: "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>
To: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
Cc: linux-kernel@vger.kernel.org, cocci@inria.fr, nicolas.palix@imag.fr,
	Julia.Lawall@inria.fr, tglx@kernel.org, peterz@infradead.org
Subject: Re: [PATCH] scripts/coccinelle: add check for cpuhp state name
 suffixes
Message-ID: <ayDikEIzEtkRq1ER@csail.mit.edu>
References: <20261207092913.538214-1-ptsm@linux.microsoft.com>
 <axpnMVvGE_n6NGlV@csail.mit.edu>
 <a5553fdf-a737-4ea7-a6a9-1a8c029bb329@linux.microsoft.com>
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
In-Reply-To: <a5553fdf-a737-4ea7-a6a9-1a8c029bb329@linux.microsoft.com>

On Tue, Dec 15, 2026 at 12:02:57PM +0530, Prasanna Kumar T S M wrote:
> 
> 
> On 10-12-2026 14:17, Srivatsa S. Bhat wrote:
> > Hi Prasanna,
> > 
> > On Mon, Dec 07, 2026 at 01:29:13AM -0800, Prasanna Kumar T S M wrote:
> > > CPU hotplug state names passed to cpuhp_setup_state*() are exposed via
> > > /sys/devices/system/cpu/hotplug/states. Several callers pass phase
> > > suffixes that do not match the cpuhp_state phase they register under.
> > > 
> > > Add a Coccinelle report-mode script to flag mismatches between the
> > > registered enum cpuhp_state and the state name suffix.
> > > 
[...]
> > > 
> > 
> > Can you please share what was the output from running this script on mainline?
> > In my setup, it didn't flag anything:
> > 
> > $ make coccicheck MODE=report COCCI=scripts/coccinelle/api/cpuhp_state_name.cocci J=8
> > 
[...]
> > /usr/bin/spatch -D report --no-show-diff --very-quiet --cocci-file
> > scripts/coccinelle/api/cpuhp_state_name.cocci --no-includes --include-headers
> > --dir . -I ./arch/x86/include -I ./arch/x86/include/generated -I ./include -I
> > ./include -I ./arch/x86/include/uapi -I ./arch/x86/include/generated/uapi -I
> > ./include/uapi -I ./include/generated/uapi --include
> > ./include/linux/compiler-version.h --include ./include/linux/kconfig.h --jobs 8
> > --chunksize 1
> > $
> > 
> 
> I am seeing the below output:
> 
> $ make coccicheck COCCI=scripts/coccinelle/api/cpuhp_state_name.cocci
> MODE=report J=1
> 
[...]
> 
> /usr/bin/spatch -D report --no-show-diff --very-quiet --cocci-file
> scripts/coccinelle/api/cpuhp_state_name.cocci --no-includes --dir . -I
> ./arch/x86/include -I ./arch/x86/include/generated -I ./include -I ./include
> -I ./arch/x86/include/uapi -I ./arch/x86/include/generated/uapi -I
> ./include/uapi -I ./include/generated/uapi --include
> ./include/linux/compiler-version.h --include ./include/linux/kconfig.h
> ./arch/riscv/kernel/cpu.c:224:7-24: WARNING: cpuhp state CPUHP_AP_ONLINE_DYN
> uses name "riscv/cpuinfo:starting" (expected suffix (':online',))
> ./arch/arm/common/bL_switcher.c:779:7-32: WARNING: cpuhp state
> CPUHP_AP_ONLINE_DYN uses name "arm/bl:predown" (expected suffix
> (':online',))
> ./kernel/time/tick-sched.c:698:7-32: WARNING: cpuhp state
> CPUHP_AP_ONLINE_DYN uses name "kernel/nohz:predown" (expected suffix
> (':online',))
> ./lib/debugobjects.c:1581:1-26: WARNING: cpuhp state CPUHP_DEBUG_OBJ_DEAD
> uses name "object:offline" (expected suffix (':dead',))
> ./drivers/tee/optee/smc_abi.c:1156:6-23: WARNING: cpuhp state
> CPUHP_AP_ONLINE_DYN uses name "optee/pcpu-notif:starting" (expected suffix
> (':online',))
> ./drivers/firmware/arm_ffa/driver.c:2051:7-24: WARNING: cpuhp state
> CPUHP_AP_ONLINE_DYN uses name "ffa/pcpu-irq:starting" (expected suffix
> (':online',))
> ./drivers/powercap/dtpm_cpu.c:295:7-24: WARNING: cpuhp state
> CPUHP_AP_DTPM_CPU_DEAD uses name "dtpm_cpu:offline" (expected suffix
> (':dead',))
> ./drivers/soc/xilinx/xlnx_event_manager.c:663:1-18: WARNING: cpuhp state
> CPUHP_AP_ONLINE_DYN uses name "soc/event:starting" (expected suffix
> (':online',))
> ./drivers/leds/trigger/ledtrig-cpu.c:166:7-24: WARNING: cpuhp state
> CPUHP_AP_ONLINE_DYN uses name "leds/trigger:starting" (expected suffix
> (':online',))
> ./drivers/mailbox/zynqmp-ipi-mailbox.c:866:1-18: WARNING: cpuhp state
> CPUHP_AP_ONLINE_DYN uses name "mailbox/sgi:starting" (expected suffix
> (':online',))
> ./drivers/clocksource/timer-nxp-stm.c:470:8-25: WARNING: cpuhp state
> CPUHP_AP_ONLINE_DYN uses name "STM timer:starting" (expected suffix
> (':online',))
> ./drivers/clocksource/timer-rtl-otto.c:288:8-25: WARNING: cpuhp state
> CPUHP_AP_REALTEK_TIMER_STARTING uses name "timer/realtek:online" (expected
> suffix (':starting',))
> ./drivers/clocksource/timer-econet-en751221.c:161:1-18: WARNING: cpuhp state
> CPUHP_AP_ONLINE_DYN uses name "clockevents/econet/timer:starting" (expected
> suffix (':online',))
> ./drivers/clocksource/timer-nxp-pit.c:329:8-25: WARNING: cpuhp state
> CPUHP_AP_ONLINE_DYN uses name "PIT timer:starting" (expected suffix
> (':online',))
> ./drivers/clocksource/timer-rzn1.c:368:7-24: WARNING: cpuhp state
> CPUHP_AP_ONLINE_DYN uses name "clockevents/rzn1/global_timer:starting"
> (expected suffix (':online',))
> ./drivers/hwtracing/coresight/coresight-core.c:2041:7-32: WARNING: cpuhp
> state CPUHP_AP_ARM_CORESIGHT_ONLINE uses name "arm/coresight-core:dying"
> (expected suffix (':online',))
> ./drivers/irqchip/irq-riscv-aplic-direct.c:316:3-20: WARNING: cpuhp state
> CPUHP_AP_ONLINE_DYN uses name "irqchip/riscv/aplic:starting" (expected
> suffix (':online',))
> ./drivers/cpuidle/cpuidle-psci.c:210:7-32: WARNING: cpuhp state
> CPUHP_AP_CPU_PM_STARTING uses name "cpuidle/psci:online" (expected suffix
> (':starting',))
> ./drivers/cpuidle/cpuidle-riscv-sbi.c:177:7-32: WARNING: cpuhp state
> CPUHP_AP_CPU_PM_STARTING uses name "cpuidle/sbi:online" (expected suffix
> (':starting',))
> 

Thank you for sharing the output! I verified that it is the same list that it
flagged for me with the regex fix (all of which are addressed in my patch
series, except for bL_switcher and tick-sched which used 'predown', that I left
untouched for now).

> I am not sure whether environment difference is playing a role here.
> 
> $ spatch --version
> spatch version 1.1.1 compiled with OCaml version 4.13.1
> Flags passed to the configure script: --prefix=/usr --sysconfdir=/etc
> --libdir=/usr/lib --enable-ocaml --enable-python --enable-opt
> OCaml scripting support: yes
> Python scripting support: yes
> Syntax of regular expressions: PCRE
> 

I think it is the regex syntax (PCRE vs Str) that's different between our
respective installations:

$ spatch --version
spatch version 1.1.1 compiled with OCaml version 4.14.1
Flags passed to the configure script: --prefix=/usr --sysconfdir=/etc
--libdir=/usr/lib --enable-ocaml --enable-python --with-python=python3
--enable-opt
OCaml scripting support: yes
Python scripting support: yes
Syntax of regular expressions: Str

Since my setup doesn't work without the fix I posted earlier, can you check if
your setup works even with that fix applied? If yes, you can fold that fix into
your v2 patch.

[...]

> > With this fix, I got 19 mismatches flagged. So, I applied my cpuhp state rename
> > patch series [1] on top, and re-ran the coccinelle scripts to see what was left
> > out, and the following mismatches were reported:
> > 
> > 
> > ./arch/arm/common/bL_switcher.c:779:7-32: WARNING: cpuhp state CPUHP_AP_ONLINE_DYN uses name "arm/bl:predown" (expected suffix (':online',))
> > ./drivers/hwtracing/coresight/coresight-core.c:2041:7-32: WARNING: cpuhp state CPUHP_AP_ARM_CORESIGHT_ONLINE uses name "arm/coresight-core:offline" (expected suffix (':online',))
> > ./kernel/time/tick-sched.c:692:7-32: WARNING: cpuhp state CPUHP_AP_ONLINE_DYN uses name "kernel/nohz:predown" (expected suffix (':online',))
> > 
> > 
> > Of these, I think the coresight one is a false-positive. That subsystem only
> > registers a teardown callback, and therefore the :offline suffix is actually
> > appropriate. For the other two related to predown, we can probably rename those
> > callsites, but I'm not sure if they were named as predown intentionally to
> > suggest the CPU down-prepare phase (which is a remnant of the earlier design of
> > CPU hotplug phases).
> 
> Agreed, I will update and send v2 for the :offline.
> 

Thank you!

Regards,
Srivatsa
