Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.155.198.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878721;
	b=GjQErCmMjnC9CVVtga0WeLHUHHl9+xqrKHb+z3hvYGQ2NprwMXH3fAqfKpMJNuMWDtkM
	 gvLqQlVuQYV++vx3K/D35mOvIKSdSv/sBjTwenHTcYJn5rxJV3EzA0NqD7ihfIzMTKZIq
	 bK2q9JaU/4fLvHb3w3oMS4lYk/swIJ8IGGzn/eZkfhT86tZ1Zu35gAe8dn8t30Vk26I7h
	 b+oMdwrrSebm1GZIHxgb4CiVUN0TKYxEASRweDz4Hxubhi9cDklGHX4//vPnRWFa+qK5y
	 uiQyf0W8NmgXdHmcv3RKWicnr2BbA1KCBcv8fI58RXG+3Uv08PgySi9z4XWPqvRxIuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878721;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=K6yzvZsaTr9N7YmXvOANOF8q7R7i40DMWWvxej2NYTs=;
	b=o40XCrZbPxoX+UhJmIaJeaqlNXSwEWKZFdde//9C/BvqT+6ldIIbCNZ6ZSDmGRghC5uw
	 ciey4F3A8EpoCr6CKf64jjSbBtwUgPShj3cpZt/1fO4yE3DTGS8aRAjA28cslvgsMPwyN
	 uhZCuyAcP/J29Klpr8ecvVQqmHtgaahHjHqXjFC6MS2K33btcWOOA5HvojHYWv6ArP02v
	 HVXlXTMzL9YNBorOsIWcjzVCl+ZHHiGFlY1frtmxbnFpIRnirCLJ8eWihbVPFqj5JNFLf
	 33V/DX7vje+di1uxP8Zl0D9YIHhpgDB4ay8F8lg2JmqgjyO43bwSPmeenVTmAJMvARg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=J0p2rCvk;
	arc=none smtp.remote-ip=35.155.198.111
Received: from pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.155.198.111])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85CD46073D1F
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:45:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85CD46073D1F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=J0p2rCvk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797878720; x=1829414720;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=K6yzvZsaTr9N7YmXvOANOF8q7R7i40DMWWvxej2NYTs=;
  b=J0p2rCvk05lrDmk07GSCg4CS7IPNlUpxPolQp1aDLsK6WjNvi2LMb1n6
   a4Xfs//hAMlLTPZIzRMbPXOcn3lAnAXqJJ59fTLk6ZXQKDQBxgojQVLE3
   ea4dK/FbfiJaUpGdvTqIuZNDMvwmqVAUEo+G513HR/nmU9yT+viuoDW3K
   DN92uQ1BedgF1l93UN55fuwZoiisOdTcRYusgYX+GljWUIH+BvPKSoDmG
   cVKcPBdE7djP/TziDWdgM3YfbjcIQ5IMua85n3RaeRTgPTlv1rjrxRzXT
   hnNHq3PNXUEJ3czfNqcckzZFzEnGuNA0j1ZCNYbPcXwCwe6+y+tG+Ob2j
   w==;
X-CSE-ConnectionGUID: CNlSssJjSiKzbOMvzNIXQw==
X-CSE-MsgGUID: ZAXAaz9WS16m1kob2/2oAQ==
X-IronPort-AV: E=Sophos;i="6.29,118,1794873600"; 
   d="scan'208";a="37539111"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 18:45:18 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:10494]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.28.249:2525] with esmtp (Farcaster)
 id 681036bd-0a91-4c8a-b85c-e6b46d5098c3; Mon, 21 Dec 2026 18:45:17 +0000 (UTC)
X-Farcaster-Flow-ID: 681036bd-0a91-4c8a-b85c-e6b46d5098c3
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 18:45:17 +0000
Received: from dev-dsk-epetron-n-1c-c320696c.eu-west-1.amazon.com
 (172.19.87.150) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Mon, 21 Dec 2026
 18:45:12 +0000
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
	<nh-open-source@amazon.com>
Subject: [PATCH 1/3] sched/isolation: Stop guessing which CPUs maxcpus= brings up
Date: Mon, 21 Dec 2026 18:33:52 +0000
Message-ID: <20261221183356.3433664-2-epetron@amazon.de>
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
X-ClientProxiedBy: EX19D031UWA003.ant.amazon.com (10.13.139.47) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

housekeeping_setup() has to leave at least one housekeeping CPU online
after boot. It assumes that the lowest present housekeeping CPU below
maxcpus= comes up. The SMT-aware parallel bringup starts the primary
threads first, so a secondary thread below maxcpus= can stay down.
When no housekeeping CPU is left online, tick_sched_do_timer() warns
that the timekeeping duty was dropped.

Only the boot CPU is certain to be online, so rely on it alone when
maxcpus= leaves present CPUs down. Under such a limit, nohz_full= and
isolcpus=nohz or managed_irq can no longer take the boot CPU out of
the housekeeping set. Otherwise accept any present housekeeping CPU.

Fixes: 257bf89d8412 ("sched/isolation: Fix boot crash when maxcpus < first housekeeping CPU")
Fixes: 185bccc79797 ("sched/isolation: Force housekeeping if isolcpus and nohz_full don't leave any")
Signed-off-by: Evangelos Petrongonas <epetron@amazon.de>
---
Tested on an x86_64 KVM guest with 4 CPUs (2 cores of 2 threads). The
kernel has CONFIG_SUSPEND and CONFIG_HIBERNATION off, because with
CONFIG_PM_SLEEP_SMP tick_nohz_init() takes the boot CPU out of
nohz_full= on x86 and the problem does not show.

  maxcpus=2 nohz_full=0,2
    before: CPUs 0 and 2 online, nohz_full=0,2 and
      WARNING: kernel/time/tick-sched.c:246 at tick_nohz_handler+0x14f/0x160
    after:  CPUs 0 and 2 online, nohz_full=2, no warning

  maxcpus=2 isolcpus=nohz,0,2
    same as above

An AI coding assistant helped with the development and testing of this
patch, under my supervision.

 kernel/sched/isolation.c | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/kernel/sched/isolation.c b/kernel/sched/isolation.c
index 428156c4b312..ac99fdc33181 100644
--- a/kernel/sched/isolation.c
+++ b/kernel/sched/isolation.c
@@ -236,11 +236,20 @@ static void __init housekeeping_setup_type(enum hk_type type,
 	RCU_INIT_POINTER(housekeeping.cpumasks[type], mask);
 }
 
+static const struct cpumask * __init housekeeping_boot_mask(unsigned int boot_cpu)
+{
+	/* Which CPUs maxcpus= brings up depends on the bringup path */
+	if (setup_max_cpus < num_present_cpus())
+		return cpumask_of(boot_cpu);
+	return cpu_present_mask;
+}
+
 static int __init housekeeping_setup(char *str, unsigned long flags)
 {
 	cpumask_var_t non_housekeeping_mask, housekeeping_staging;
 	unsigned int first_cpu;
 	int boot_cpu = smp_processor_id();
+	const struct cpumask *boot_mask = housekeeping_boot_mask(boot_cpu);
 	int err = 0;
 
 	if ((flags & HK_FLAG_KERNEL_NOISE) && !(housekeeping.flags & HK_FLAG_KERNEL_NOISE)) {
@@ -261,12 +270,12 @@ static int __init housekeeping_setup(char *str, unsigned long flags)
 	cpumask_andnot(housekeeping_staging,
 		       cpu_possible_mask, non_housekeeping_mask);
 
-	first_cpu = cpumask_first_and(cpu_present_mask, housekeeping_staging);
-	if (first_cpu >= nr_cpu_ids || first_cpu >= setup_max_cpus) {
+	first_cpu = cpumask_first_and(boot_mask, housekeeping_staging);
+	if (first_cpu >= nr_cpu_ids) {
 		__cpumask_set_cpu(boot_cpu, housekeeping_staging);
 		__cpumask_clear_cpu(boot_cpu, non_housekeeping_mask);
 		if (!housekeeping.flags) {
-			pr_warn("Housekeeping: must include one present CPU, using boot CPU:%d\n",
+			pr_warn("Housekeeping: must include one present CPU brought up at boot, using boot CPU:%d\n",
 				boot_cpu);
 		}
 	} else if ((flags & HK_FLAG_DOMAIN) &&
@@ -320,9 +329,9 @@ static int __init housekeeping_setup(char *str, unsigned long flags)
 		 */
 		iter_flags = flags & (HK_FLAG_KERNEL_NOISE | HK_FLAG_DOMAIN);
 		first_cpu = (type == HK_TYPE_MAX || !iter_flags) ? 0 :
-			    cpumask_first_and_and(cpu_present_mask,
+			    cpumask_first_and_and(boot_mask,
 						  housekeeping_staging, housekeeping_cpumask(type));
-		if (first_cpu >= min(nr_cpu_ids, setup_max_cpus)) {
+		if (first_cpu >= nr_cpu_ids) {
 			pr_warn("Housekeeping: must include one present CPU "
 				"neither in nohz_full= nor in isolcpus=domain, "
 				"ignoring setting %s\n", str);
-- 
2.50.1

