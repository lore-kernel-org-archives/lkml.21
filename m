Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.34.181.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898984;
	b=U79QtNmrocTxhAqaRf05+r/pkcFnCPi1mKNpvVXcsNsPTj6ZiFLp8Ixscp+SL9ytOxAQ
	 09Tx6/QGIJ75ag7cH69FANbD3yPyIg/68xzehTg9AIafTjk+gr7ZdrtlcW+GYZ9yjA0l/
	 FACYScIQA+FLyz6uyq8vjXkHBSWZMxpYjXg3P5PYakmNa5Z+7FlKC67GSR3DpX8auRciL
	 Enkzjy5MgAuNI3zrmfkX/0gxNW4NsYNacRFgmPYEqPhbdakHeuegZVcf2ES7DA5IUIuKt
	 RuDhFHeKcNEMBI4/8fOntzETVEYyvFbz715GYrUPM9/Za1Dd+DVx1/Iv1X+vmcHdnMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898984;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=yg3vLI1tUIoOyh9fSrM3joigTjoDiiZO8tGYEB5NsI4=;
	b=Rt+gAopirxBW5K8yofQJQ4CTVaAkzrOwUeKmB2h0gm6m6jAFTozxfNNwZYnbreg+D6y0
	 vZoIDJqGy7FC1ZBIKyOktL6UDCKfQFw6niu3prflqkTWvPmaRqHeXZjI/saKA42WScT9b
	 iCPrcwLMnX1VfV8K9H9OEMnjY0YKsX8mIL0ngT/zUy+TOHTgQhaDZjeMD4w6ZIw3lPR3J
	 nvOaHoxGXd5WwDPBSY+AdaNlDpcp0LUwQki5k73LtbuKfUPXoCUwtrjpICIzc3y8TQqDB
	 OhBns+aokDV3CHwJSUgc05mcTee9K1FeaVQM14n3sGPOZ77XUHbBpnVbCmzveV6m1Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=GFQLWJ8v;
	arc=none smtp.remote-ip=52.34.181.151
Received: from pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.34.181.151])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA122606A6A9
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:36:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA122606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=GFQLWJ8v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1796898983; x=1828434983;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=yg3vLI1tUIoOyh9fSrM3joigTjoDiiZO8tGYEB5NsI4=;
  b=GFQLWJ8vmqdxzSqcybeJ35Su5qShaTrbZrldwIcphdbnR/PAlm8WW77g
   O9UgHR/RDB03u73eGJjw0cG09nEKW5zlZry4bP3yuiLN83NaHEFwMxLmv
   t5sS3r0EFqZiwm03r6jxV4RXitJmTn2mnMwhrR9sm8BX9fr4grdpiGJMK
   8nDrU+gtAz+WC3FJ9XzsKMmPFxUUqSmTwdVriuQt3ZXgqk6JQa1zZXgJR
   tcaCm1KVr/luqqjbO+dKFq67Miopob0qzG/rvw+H0EHPVuW0Hb7Ixyrum
   fYhWiQhTMatpDygCQ02f7ZynWvhzd7RVXRfAQfd9PmNckCvjCPU5WeryH
   w==;
X-CSE-ConnectionGUID: +zRF5zA9QjS6/P6QX6at5w==
X-CSE-MsgGUID: Ci+uzqbpQe6ECYZl6CVPAg==
X-IronPort-AV: E=Sophos;i="6.29,89,1794873600"; 
   d="scan'208";a="36522995"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 10:36:21 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:2656]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.0.229:2525] with esmtp (Farcaster)
 id a9bab4d0-e4c6-4fb0-bfbe-5b9f08f25fa4; Thu, 10 Dec 2026 10:36:21 +0000 (UTC)
X-Farcaster-Flow-ID: a9bab4d0-e4c6-4fb0-bfbe-5b9f08f25fa4
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 10 Dec 2026 10:36:20 +0000
Received: from dev-dsk-epetron-1c-1d4d9719.eu-west-1.amazon.com
 (10.253.109.105) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Thu, 10 Dec 2026
 10:36:18 +0000
From: Evangelos Petrongonas <epetron@amazon.de>
To: David Woodhouse <dwmw2@infradead.org>, Will Deacon <will@kernel.org>,
	Pasha Tatashin <tatashin@kernel.org>
CC: <linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>, Luka Absandze
	<absandze@amazon.de>, Thomas Gleixner <tglx@kernel.org>, Catalin Marinas
	<catalin.marinas@arm.com>, Borislav Petkov <bp@alien8.de>, Lorenzo Pieralisi
	<lpieralisi@kernel.org>, Jinjie Ruan <ruanjinjie@huawei.com>, Mark Rutland
	<mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, Marc Zyngier
	<maz@kernel.org>, Damian Dinoiu <ddinoiu@amazon.de>, Saurabh Sengar
	<ssengar@linux.microsoft.com>, Joshua Machauer <machaujo@amazon.de>,
	Evangelos Petrongonas <epetron@amazon.de>
Subject: Re: [PATCH 00/19] arm64: Implement parallel CPU onlining with PSCI v0.2+
Date: Thu, 10 Dec 2026 10:35:23 +0000
Message-ID: <20261210103526.27255-1-epetron@amazon.de>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <b5c72d9c3812d3b4988353e842d736694fc9258d.camel@infradead.org>
References: <20260907164024.17164-1-will@kernel.org> <f1ab0c03257d5055ada02877ac92a06f370c72b9.camel@infradead.org> <asjLE0VkeVJKA554@willie-the-truck> <b5c72d9c3812d3b4988353e842d736694fc9258d.camel@infradead.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA001.ant.amazon.com (10.13.139.88) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Hi David, Will,

On Fri, 2026-10-09 at 15:45 +0100, David Woodhouse wrote:
> > That gets _really_ hard because you need RCU up and running pretty
> > early.
>
> RCU should be OK, as long as a CPU which is registered doesn't *then*
> block in a spin-wait, like the traditional CPU hotplug machinery does.

I have numbers for the later stages. On a 193-CPU Neoverse V3 host,
onlining 192 CPUs after a kexec live update (LUO) is on the critical
path. This is with Will's v2 series.

Onlining takes 81.9 ms. The first pass is about 10 ms and the second
about 47 ms. Most of the remaining 24 ms or so is the cores powering
off beforehand, which David's spinwait work avoids [1].

In the second pass the control CPU releases a CPU, waits until it has
run CPU_STARTING and all its ONLINE states, then releases the next. A
CPU spends about 275 us there, 170 us of it in the ONLINE states:
workqueue 39 us, cacheinfo 36, SDEI 26, irq affinity 17, ACPI 14,
kthreads 11.

The pass is not lock-bound today. The lock contention tracepoints
record 6 to 18 us per pass on the hotplug threads, though they miss
single-waiter spinlocks and completions. Once the states overlap, I
expect sparse_irq_lock to bind first. cpuhp_bringup_ap() holds it until
a CPU reaches CPUHP_AP_ONLINE_IDLE, about 90 us per CPU here, and
irq_affinity_online_cpu() takes it too.

On RCU I am much less sure, so please correct me. All I have checked
is the ordering. A CPU registers with RCU before its first STARTING
callback, on arm64 from secondary_start_kernel(). If STARTING stays
serial, I think no registered CPU would sit in a spin-wait, which is
how I read David's condition. I have not yet checked what the ONLINE
callbacks themselves expect from RCU. rcutree_prepare_cpu() and
rcutree_dead_cpu() still assume one hotplug operation at a time, and
rcutorture has no test for concurrent onlining, so there may well be
assumptions I have missed. Will, if your point is about the window
before STARTING, I have no data on that.

Until the states can overlap, we cut what each one costs, since every
callback runs 192 times in a row. We and others have posted five
patches. Per CPU in this pass:

  workqueue_online_cpu      39 -> 21 us    Saurabh Sengar [2]
  workqueue_online_cpu      21 -> 18       pwq updates [6]
  irq_affinity_online_cpu   16.5 -> 9.0    in tip irq/core [3]
  cacheinfo_cpu_online      36 -> 31       under review [4]
  gic_populate_rdist        23 -> 4.3      irqchip v2 [5]

The first row was measured with an equivalent patch. Saurabh's is
commit 48097d461700 in linux-next. The [6] row is an estimate from the
calls it saves. Extrapolated over the 192 CPUs, I estimate the five
save 8 to 10 ms of the 47 ms second pass.

What remains is overlapping the ONLINE states of several CPUs. My rough
estimate from the per-state numbers is that the second pass would then
take 10 to 20 ms instead of 47 ms. I have not written it. I found
nothing posted on it, except that Pasha's Caretaker RFC v2 lists it as
T3.4, "Concurrent AP hotplug kthreads", yet to be sent [7]. In 2023
Thomas wanted every AP callback audited before any of them runs in
parallel [8]. I started such an audit a few days ago with the help of
an LLM, and I still have to go through it myself.

Pasha, have you started on T3.4?

Best regards,
Evangelos

[1] https://lore.kernel.org/all/319c8b1fff1697f4caf58214317e40655ec6fbe5.camel@infradead.org/
[2] https://lore.kernel.org/all/20261208053648.701672-1-ssengar@linux.microsoft.com/
[3] https://lore.kernel.org/all/20261208145105.69017-1-epetron@amazon.de/
[4] https://lore.kernel.org/all/20261209140603.75745-1-epetron@amazon.de/
[5] https://lore.kernel.org/all/20261119184229.57556-1-machaujo@amazon.de/
[6] https://lore.kernel.org/all/20261210095755.18596-1-epetron@amazon.de/
[7] https://lore.kernel.org/all/20261207040844.3940737-1-tatashin@kernel.org/
[8] https://lore.kernel.org/all/87y1nn6nc9.ffs@tglx/
