Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=128.30.2.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237712;
	b=rqIEz2760OGV6AcEoEK6r1gcPnjYHtGA/CG9G1+DCDR5lmcQYa9EV55Tr1JWaEYjiRXg
	 6CmkFE6ScWDu5XGhqB6jdAXFaHzbiY5umXfSJz/r9V/EiUpu9esK1u4DA+FdviQZ2ih46
	 0YjTGsCChooo4OYRIGxcUCh3Hb/GJ3XDH1H/Kj+XtNfDZ7xe2x6N+yNK2JdZEC6m3j0z+
	 2Ci79IzDW5uZZ/pVvEaBIDov3yNIqYiDmvPT18WTbxYaCPct8tDte6BNjZZC0s0D/0lJo
	 bQaaN222GJZT0DBs65FiuuknM2ghycu4Kf9fAH2QAY0Ue5DTdatgPnaNCEndhic7fOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237712;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=HkbGnJaZW7NR5O1w+OHTlErGNSQgMlGFmtjZYZZ4rrI=;
	b=wx5gJ92AMh2gfthy33QA0hGE9VokR7NW3ECK9OaBtLFllI8nfZhKA3i984WpqLTpHtdt
	 xpqz5pFd3/cf4seCPWUroN8rnY59NesUibqC4DMfLDttRsFXxkAW5g5gO5bK6ajDSdHLe
	 LndnqrcA+J6gM4Cx52ZG9ToaXXybacUZyxwN9QGA95LSs7VQ25x9HLRmU4I7yIN11HFwh
	 LE4z1FVBJe8A2uJ+bVcA3e31t8lwg9F5cCjNpqQSoFAubm3MVLfAW2Ii5GCuScY6HMzEC
	 550wFugq8fSURtftwUZIelr00zt6G3V+dsLSit9fUJPehttzHK0VIpzm2WJADEXbMKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=csail.mit.edu;
	spf=pass smtp.mailfrom=csail.mit.edu;
	dkim=pass header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=Lh2D9ohh;
	arc=none smtp.remote-ip=128.30.2.78
Received: from outgoing2021.csail.mit.edu (outgoing2021.csail.mit.edu [128.30.2.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E497606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:41:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E497606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=Lh2D9ohh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=outgoing.csail.mit.edu; s=test20231205; h=In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=HkbGnJaZW7NR5O1w+OHTlErGNSQgMlGFmtjZYZZ4rrI=; t=1797237710; x=1798101710; 
	b=Lh2D9ohhGROO7lJIRgmniP1twmhKZv7xVC6uyfE8ZWVsCvzMaH4EIprhvs/R+hYtxAaHTNl0780
	Q/A/fACZbpBB7HC77MyWlG1m1gCU3JB/pS3qlQnX66LzwGam9oOPPRnWvEyDI9A+6REgpzePNGXOf
	2SIPjOE69OjD70v+eGkx/7skD6ujskUYoX9JJCvrqlOCCpLriV7QwY5UgtZxMz8hiyFLAQApdMH3p
	P+8oakXAymDubxLrkzpQ1fFSxOo/H1y3zLh1jR0XVJglSpi3WFY3c9nkNbtIBKLg+mYlcYgCEAS1H
	rCiZesp2La6EHqljfhItGwrY2M2paNjSHHnw==;
Received: from [167.220.238.95] (helo=csail.mit.edu)
	by outgoing2021.csail.mit.edu with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <srivatsa@csail.mit.edu>)
	id 1xd1ch-003ift-Ca;
	Mon, 14 Dec 2026 03:41:31 -0500
Date: Mon, 14 Dec 2026 14:11:19 +0530
From: "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>
To: Evangelos Petrongonas <epetron@amazon.de>
Cc: David Woodhouse <dwmw2@infradead.org>, Will Deacon <will@kernel.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Luka Absandze <absandze@amazon.de>,
	Thomas Gleixner <tglx@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Borislav Petkov <bp@alien8.de>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Jinjie Ruan <ruanjinjie@huawei.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Marc Zyngier <maz@kernel.org>, Damian Dinoiu <ddinoiu@amazon.de>,
	Saurabh Sengar <ssengar@linux.microsoft.com>,
	Joshua Machauer <machaujo@amazon.de>,
	daniel.lezcano@oss.qualcomm.com, akpm@linux-foundation.org
Subject: Re: [PATCH 00/19] arm64: Implement parallel CPU onlining with PSCI
 v0.2+
Message-ID: <ax-rr4tgrtN9jzF9@csail.mit.edu>
References: <20260907164024.17164-1-will@kernel.org>
 <f1ab0c03257d5055ada02877ac92a06f370c72b9.camel@infradead.org>
 <asjLE0VkeVJKA554@willie-the-truck>
 <b5c72d9c3812d3b4988353e842d736694fc9258d.camel@infradead.org>
 <20261210103526.27255-1-epetron@amazon.de>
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
In-Reply-To: <20261210103526.27255-1-epetron@amazon.de>

Hi Evangelos,

On Thu, Dec 10, 2026 at 10:35:23AM +0000, Evangelos Petrongonas wrote:
> Hi David, Will,
> 
> On Fri, 2026-10-09 at 15:45 +0100, David Woodhouse wrote:
> > > That gets _really_ hard because you need RCU up and running pretty
> > > early.
> >
> > RCU should be OK, as long as a CPU which is registered doesn't *then*
> > block in a spin-wait, like the traditional CPU hotplug machinery does.
> 
> I have numbers for the later stages. On a 193-CPU Neoverse V3 host,
> onlining 192 CPUs after a kexec live update (LUO) is on the critical
> path. This is with Will's v2 series.
> 
> Onlining takes 81.9 ms. The first pass is about 10 ms and the second
> about 47 ms. Most of the remaining 24 ms or so is the cores powering
> off beforehand, which David's spinwait work avoids [1].
> 
> In the second pass the control CPU releases a CPU, waits until it has
> run CPU_STARTING and all its ONLINE states, then releases the next. A
> CPU spends about 275 us there, 170 us of it in the ONLINE states:
> workqueue 39 us, cacheinfo 36, SDEI 26, irq affinity 17, ACPI 14,
> kthreads 11.
> 
> The pass is not lock-bound today. The lock contention tracepoints
> record 6 to 18 us per pass on the hotplug threads, though they miss
> single-waiter spinlocks and completions. Once the states overlap, I
> expect sparse_irq_lock to bind first. cpuhp_bringup_ap() holds it until
> a CPU reaches CPUHP_AP_ONLINE_IDLE, about 90 us per CPU here, and
> irq_affinity_online_cpu() takes it too.
> 
> On RCU I am much less sure, so please correct me. All I have checked
> is the ordering. A CPU registers with RCU before its first STARTING
> callback, on arm64 from secondary_start_kernel(). If STARTING stays
> serial, I think no registered CPU would sit in a spin-wait, which is
> how I read David's condition. I have not yet checked what the ONLINE
> callbacks themselves expect from RCU. rcutree_prepare_cpu() and
> rcutree_dead_cpu() still assume one hotplug operation at a time, and
> rcutorture has no test for concurrent onlining, so there may well be
> assumptions I have missed. Will, if your point is about the window
> before STARTING, I have no data on that.
> 
> Until the states can overlap, we cut what each one costs, since every
> callback runs 192 times in a row. We and others have posted five
> patches. Per CPU in this pass:
> 
>   workqueue_online_cpu      39 -> 21 us    Saurabh Sengar [2]
>   workqueue_online_cpu      21 -> 18       pwq updates [6]
>   irq_affinity_online_cpu   16.5 -> 9.0    in tip irq/core [3]
>   cacheinfo_cpu_online      36 -> 31       under review [4]
>   gic_populate_rdist        23 -> 4.3      irqchip v2 [5]
> 
> The first row was measured with an equivalent patch. Saurabh's is
> commit 48097d461700 in linux-next. The [6] row is an estimate from the
> calls it saves. Extrapolated over the 192 CPUs, I estimate the five
> save 8 to 10 ms of the 47 ms second pass.
> 
> What remains is overlapping the ONLINE states of several CPUs. My rough
> estimate from the per-state numbers is that the second pass would then
> take 10 to 20 ms instead of 47 ms. I have not written it. I found
> nothing posted on it, except that Pasha's Caretaker RFC v2 lists it as
> T3.4, "Concurrent AP hotplug kthreads", yet to be sent [7]. In 2023
> Thomas wanted every AP callback audited before any of them runs in
> parallel [8]. I started such an audit a few days ago with the help of
> an LLM, and I still have to go through it myself.
> 
> Pasha, have you started on T3.4?
> 

I had proposed an approach called "Group CPU bring-up" in my joint talk with
Saurabh in LPC 2024 [1], where the goal was to parallelize the CPU hotplug core
framework as well as all the callbacks (to the extent possible), so that we can
speed up CPU onlining at boot by fully leveraging the parallelism available in
the machine. The core idea was that, as secondary CPUs come online, they can
take the role of Control CPUs and help prepare and launch other Target CPUs in
parallel, without needing the Boot CPU to online all secondary CPUs.

I have prototyped this approach (now renamed to "Cascaded CPU bring-up", given
how the algorithm has evolved to its current state in my prototype after
successive refinement and various optimizations), and it has shown promising
results so far. On a Hyper-VM with 640 CPUs running on an x86-64 AMD host, I was
able to reduce secondary CPU bring-up time from ~2 seconds on v7.3 to less than
100 ms with Cascaded CPU bring-up and related optimizations, as shown in the
breakdown below.

Time taken for secondary CPU bring-up within smp_init:

v7.3: 1,909.8 ms
v7.3 + Saurabh's patches [2,3,4]: 813.3 ms
v7.3 + Saurabh's patches + Daniel's patches [5] + Cascaded CPU bring-up [6]: 96.1 ms 


I have pushed the Cascaded CPU bring-up commits to a branch on GitHub [6], in
case you'd like to give them a try. They are not yet ready for submission to
LKML, and I believe there is more room to speed up the secondary CPU onlining
via parallel execution or complementary optimizations like faster/bulk
preparation of resources that Target CPUs will need to come online. My plan is
to continue working on that to see how far we can take Cascaded CPU bring-up to
speed up booting, as well as getting the patches ready (+ any prerequisite
cleanups/refactor/audits like Thomas suggested) for LKML submission. 

Thank you very much!

References:

[1]. LPC'24 talk by Saurabh & Srivatsa: "Accelerating Linux Kernel Boot-Up for
     Large Multi-Core Systems".
     https://lpc.events/event/18/contributions/1817/

Saurabh's patches:
[2]. [PATCH] workqueue: Skip redundant unbound updates during CPU bringup - Saurabh Sengar
     https://lore.kernel.org/all/20261124180010.1505819-1-ssengar@linux.microsoft.com/

[3]. [PATCH v2] workqueue: Skip unrelated pools in workqueue_online_cpu() - Saurabh Sengar
     https://lore.kernel.org/all/20261208053648.701672-1-ssengar@linux.microsoft.com/

[4]. [PATCH] percpu_counter: Compute the batch value only once at boot - Saurabh Sengar
     https://lore.kernel.org/all/20261207191309.625624-1-ssengar@linux.microsoft.com/

Daniel's patches:
[5]. [PATCH v2 0/2] powercap: idle_inject: Create threads on demand - Daniel Lezcano
     https://lore.kernel.org/all/cover.1794992905.git.daniel.lezcano@oss.qualcomm.com/

Cascaded CPU bring-up prototype:
[6]. https://github.com/srivatsabhat/linux/tree/prototype/cascaded-cpu-bring-up

Regards,
Srivatsa
