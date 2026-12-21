Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.218.115.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878778;
	b=UCfnVFGwDCM1h9z6TZNzgnDmFQNgyvAmCq+x8oMBFEI29RWYXWCfeo6AfG1DY/LiHuKZ
	 Qqa2EAzGs3n06pwvPICJ2QasOXYbinnD8XV7Wtaw3NNXY7m/X8sq6s7at6I1hVOP8idW+
	 wouI1LGmz71XGexs+HGkUdUp51S9ElTrO0RFKBYdVsNwRevJHhRmNtk2BK9bBmKQgxbe0
	 IOYCIofKXuOMii9VoGts0a4tQqk0n5RzkLBgsKkL5V7lVjR1UDCSNW6Tg9YtJa8+A0VEc
	 oCdW57JRB9rRAcT6oGbNNEwsX8JS0f+9NWoOA8xaPv76EGZrxFDa5RK/r9zEkk7Q+3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878778;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=UgNnw20ycZY9swDYdLkdxV9D3V0/UwQc6disCHHKDHM=;
	b=j1hd/TxUJ2eUwpdVYB/8UzIKCRzi2Vun8OGAh55fK7pOAPl8vJo7sAT51E9SViKPhT4T
	 Gh2+CYG5g2vWGfGzqCNX28DPF+pZdnS3MDGZfLZHzg+iUzrBe6ptPW8vJbHlghNKsJ+X+
	 vsyjumMfxeQwR/BVys0uTP2jIl/MxX24J7Ev0nVEoGlE5IVomB7njyjK6TH5K86GXPRdT
	 oiUeNRUnodDMGWjL+1CSopP3xXiGQJ0gMy4zORrUUwaKrc6LyuliIJSz5HSGL47d/t93b
	 YV8LfsMfnbPQJWm42y9bomYC1+rifi8lEMxJzWQh+FtiHbHMyYIsoFFhBAx8EowOmyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=bx7PU895;
	arc=none smtp.remote-ip=34.218.115.239
Received: from pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com [34.218.115.239])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0E9B606F678
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:46:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0E9B606F678
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=bx7PU895
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797878777; x=1829414777;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=UgNnw20ycZY9swDYdLkdxV9D3V0/UwQc6disCHHKDHM=;
  b=bx7PU895HtRnWpxFY8Iw6o8GJWgFewkziVtkvQ1JkINNBK5c7gAT91JB
   Oz6XxP1hFtEqJL796/PSw/EF+uKJnq+YdkbkTVpFGZKZihYn+5zCtW3Kf
   7KSL6jVQhTI4fcWUZze5E/rI3FthcozzRSO6ji4b4pGuO3sb6ivKkOO9i
   l15czRgCshDsB8P4Nzd7ZXZXFD7azTtNxWNnkvcOUWO4DWHPDAQo3ZRuI
   I1XyR4QcM4G9/xfU3q7myelSnNdMIxRTVAvmKO+hBR56pKd0U1SrEg301
   wBFTJ+5fwdeAM46jF3TI3ZnEwJ0fKlmeaI1hx8B+58/FvndvRQyun21qB
   Q==;
X-CSE-ConnectionGUID: IMdMrrVPQeaoXglJUjBvUg==
X-CSE-MsgGUID: PZ8bFg14TcG6ZVGnWg4pcw==
X-IronPort-AV: E=Sophos;i="6.29,118,1794873600"; 
   d="scan'208";a="37435481"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 18:46:15 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:10533]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.62.218:2525] with esmtp (Farcaster)
 id abd08af3-9c52-4d73-b602-0ac4a1e379fc; Mon, 21 Dec 2026 18:46:15 +0000 (UTC)
X-Farcaster-Flow-ID: abd08af3-9c52-4d73-b602-0ac4a1e379fc
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 18:46:14 +0000
Received: from dev-dsk-epetron-n-1c-c320696c.eu-west-1.amazon.com
 (172.19.87.150) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Mon, 21 Dec 2026
 18:46:10 +0000
From: Evangelos Petrongonas <epetron@amazon.de>
To: Madhavan Srinivasan <maddy@linux.ibm.com>, Thomas Gleixner
	<tglx@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Ingo Molnar
	<mingo@redhat.com>, Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot
	<vincent.guittot@linaro.org>
CC: Evangelos Petrongonas <epetron@amazon.de>, Michael Ellerman
	<mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, "Christophe Leroy
 (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)"
	<ritesh.list@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, "Dietmar
 Eggemann" <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, "Valentin
 Schneider" <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>,
	Phil Auld <pauld@redhat.com>, Oleg Nesterov <oleg@redhat.com>, "Frederic
 Weisbecker" <frederic@kernel.org>, Gabriele Monaco <gmonaco@redhat.com>,
	Waiman Long <longman@redhat.com>, Will Deacon <will@kernel.org>, Aaron Tomlin
	<atomlin@atomlin.com>, Tejun Heo <tj@kernel.org>, Michael Neuling
	<mikey@neuling.org>, Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	"Srivatsa S. Bhat" <srivatsa@csail.mit.edu>, Mahesh Salgaonkar
	<mahesh@linux.ibm.com>, David Woodhouse <dwmw@amazon.co.uk>,
	<linuxppc-dev@lists.ozlabs.org>, <linux-kernel@vger.kernel.org>,
	<nh-open-source@amazon.com>, <stable+noautosel@kernel.org>
Subject: [PATCH 3/3] cpu/hotplug: Count the boot CPU once against maxcpus=
Date: Mon, 21 Dec 2026 18:33:54 +0000
Message-ID: <20261221183356.3433664-4-epetron@amazon.de>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261221183356.3433664-1-epetron@amazon.de>
References: <20261221183356.3433664-1-epetron@amazon.de>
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

maxcpus=N limits the kernel to N online CPUs at boot, the boot CPU
included. cpuhp_bringup_mask() counts each present CPU it visits, so
the boot CPU is counted only when the walk reaches it. When it is not
among the first N present CPUs, N + 1 CPUs come up.

The SMT-aware parallel path also subtracts num_online_cpus() after the
primary threads, which counts the boot CPU even when it is a secondary
thread. The remaining count can then underflow, and every secondary
thread comes up. The secondary walk can also count the boot CPU again,
and one CPU too few comes up.

On powerpc a kexec can start the next kernel on a CPU outside the
first N. On x86 the next kernel can boot on a secondary thread, for
example when /sys/kernel/reboot/cpu selects one.

Count the boot CPU once, in bringup_nonboot_cpus(), and skip online
CPUs in cpuhp_bringup_mask(). In the SMT-aware path, subtract only the
CPUs that came up.

Fixes: 18415f33e2ac ("cpu/hotplug: Allow "parallel" bringup up to CPUHP_BP_KICK_AP_STATE")
Fixes: 06c6796e0304 ("cpu/hotplug: Fix off by one in cpuhp_bringup_mask()")
Cc: <stable+noautosel@kernel.org> # needs patches 1 and 2 of this series
Signed-off-by: Evangelos Petrongonas <epetron@amazon.de>
---
This patch needs patches 1 and 2, see the cover letter. With it,
Will's "cpu/hotplug: Avoid trying to bring up CPUs that are already
online" from his arm64 parallel bringup series is no longer needed:
https://lore.kernel.org/all/20261009100738.31288-3-will@kernel.org/

Tested in QEMU. CPUs online after boot, before -> after:

x86_64 KVM guest, 8 CPUs (4 cores of 2 threads), kexec from CPU 1
(/sys/kernel/reboot/cpu set to 1). The next kernel boots on that
secondary thread and sees 7 CPUs.

  maxcpus=1    5 -> 1
  maxcpus=2    6 -> 2
  maxcpus=3    7 -> 3
  maxcpus=5    4 -> 5

pseries guest, 4 CPUs, kexec from CPU 0. The next kernel boots on
logical CPU 3.

  maxcpus=1    2 -> 1
  maxcpus=2    3 -> 2

An AI coding assistant helped with the development and testing of this
patch, under my supervision.

 kernel/cpu.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/kernel/cpu.c b/kernel/cpu.c
index 376d297a6292..a36c28b49d07 100644
--- a/kernel/cpu.c
+++ b/kernel/cpu.c
@@ -1766,7 +1766,8 @@ static void __init cpuhp_bringup_mask(const struct cpumask *mask, unsigned int n
 {
 	unsigned int cpu;
 
-	for_each_cpu(cpu, mask) {
+	/* Skip the boot CPU, the only CPU in @mask that can be online */
+	for_each_cpu_andnot(cpu, mask, cpu_online_mask) {
 		struct cpuhp_cpu_state *st = per_cpu_ptr(&cpuhp_state, cpu);
 
 		if (cpu_up(cpu, target) && can_rollback_cpu(st)) {
@@ -1831,6 +1832,7 @@ bool __weak arch_cpuhp_init_parallel_bringup(void)
 static bool __init cpuhp_bringup_cpus_parallel(unsigned int ncpus)
 {
 	const struct cpumask *mask = cpu_present_mask;
+	unsigned int online = num_online_cpus();
 
 	if (__cpuhp_parallel_bringup)
 		__cpuhp_parallel_bringup = arch_cpuhp_init_parallel_bringup();
@@ -1849,8 +1851,8 @@ static bool __init cpuhp_bringup_cpus_parallel(unsigned int ncpus)
 		cpumask_and(&tmp_mask, mask, pmask);
 		cpuhp_bringup_mask(&tmp_mask, ncpus, CPUHP_BP_KICK_AP);
 		cpuhp_bringup_mask(&tmp_mask, ncpus, CPUHP_ONLINE);
-		/* Account for the online CPUs */
-		ncpus -= num_online_cpus();
+		/* Account for the CPUs that came up */
+		ncpus -= num_online_cpus() - online;
 		if (!ncpus)
 			return true;
 		/* Create the mask for secondary CPUs */
@@ -1869,8 +1871,10 @@ static inline bool cpuhp_bringup_cpus_parallel(unsigned int ncpus) { return fals
 
 void __init bringup_nonboot_cpus(unsigned int max_cpus)
 {
-	if (!max_cpus)
+	/* The boot CPU is the only online CPU and counts against max_cpus */
+	if (max_cpus <= 1)
 		return;
+	max_cpus--;
 
 	/* Try parallel bringup optimization if enabled */
 	if (cpuhp_bringup_cpus_parallel(max_cpus))
-- 
2.50.1

