Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830721;
	b=Hq3TCvAaQB3dzFE0KMB8e8S6uWh/jZ/oFiIanejP/lsylwhSszv8KiUlBLBCIDbDUOrm
	 IMbOs0xqjnAz8jXD3YxF8x4SzHPLR6tPi0Hz4Oc6jPc2DsQgKxh4GYzrSjuW0B9MR+Cxm
	 2LQZYeG0wjy97obhC/uMl8c0X3J3Yr1GHxhlipwp0PKjLadkMFElL5REavPn5cmASxV72
	 7pIacPOW049zNy0+g2E4HRXRRJf+WWhSA6At98N/huT+F0zeHn/XOFFR3kQ4COrdPxWJS
	 7OzZXZ31omFGCi3meZjW07DvkRc0nNM4i8Ilp0mb1IDJohDyNI/REGUhJv6Fy63HmEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sSRwRUfKq/6N6xTGuzBd5r/p4YtwmHzwaVbm+zp7n1c=;
	b=abjL0OPFLE/2OtVXQuwD7YNe9n5SGiPXPeRYlttvMA7PTNu1Fd2RBC/pDsDMDyvfQTiY
	 epvAfVaWYd8caqLS3QCW77KI2yiWmS1yMsCwz2uhH9V3Gkc0p6R98S54vclFRjboCre8G
	 Rn7J6FfnngiaZwyRztjlkjEO+SWSYdni+IzZ9lIKrOtsV6woQSDk9WiViyE9H18E03sny
	 4bbZkWGAZmaWD7dZwc2JVlVcY1Ut9FQjb+Lxpgxz1JQ+5vxpA7vEM7lBghPWsseaP1KY8
	 W7eN2XBppFA0/LJrl+s1w8K0jWI6db9kL/rgtKqQRqddYFRpeCW1CovVVVp4dq0CXaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g1lLolGE;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C50E606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:38:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C50E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g1lLolGE
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f0481b35c9so7832235ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 07:38:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796830721; x=1797435521; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sSRwRUfKq/6N6xTGuzBd5r/p4YtwmHzwaVbm+zp7n1c=;
        b=g1lLolGEdrVH5LmuvY7I/R5H869Z8cBYmOSV6p78lEthUWNVcGaJBhANdDAgcv3Adp
         s45WGfEsxU+U1XNhd69novPo4eR1HlaTDazb31nZHsb7YdUrN+GkXq+ZmhpFNw4fPdG+
         fTpGnp77/jdPfK+/VYcS85n9MSNplYpDNsXGhsHt/2r9JgBkiJM/HozKEhqlJeawr+sO
         v6sTMiHfCJRdxyLNvj48P0u7SmuqYxoGcBRIQuJ5MAW8U555qIK3yJYi1SShzvRFsfKP
         cDuCxQcaw0Eawb09BLHQHzvcXbQyx03rhk0A+BC2r2FxPgaN2y/R6siy0aelkQ/dXWpW
         7HnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830721; x=1797435521;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sSRwRUfKq/6N6xTGuzBd5r/p4YtwmHzwaVbm+zp7n1c=;
        b=llyP+o88CYLB9dCFJyC4i/o08irXiiYfe6azEKX36yTaDSXoRD1ni3H5v2GuFltVLA
         u4bDmQwtEoYy4zQdPdZRiLAO33Pco+EWft4SXVh5UDHVZqpRgTMK9moy5znfmqyAJ+yY
         +8MdxyPHnxEzC2EHdWBSgfSLKO2nuKknX4O0XU5MnRhIpEoZFLm/Orl6oRRaj9yoelTY
         5ggBA3kh3sVsCc2QrLMY7xGJfwRcdI6sGx7cn7yAaVb62qYzqVe5/I72EmHsNbi3IHEY
         CO384htvg7HsqoRiz60CmLAZm1IwiU5jT7GbGuIocwm8huGcgqZaUTT9DVMEC5SZjJD6
         g9sQ==
X-Forwarded-Encrypted: i=1; AL+hErFCOKhBkjVCVC3h1GyF0oIYimOwrqX1molusjXZrzbKT2pOKMASAmd0tj20I3mVwYSW1GWan0+CMAwKHNY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqmuwXju7mu1YFR7UeWHlrqItUFCVWKw7twvv4XtqezlXZxfRx
	Kz3n3V0ZlG77qiVEMB9GTgveMIZbPO2FUn8DkkFvxORPnsxVVCLKB27s
X-Gm-Gg: AZFdTZcDj8c6YqoRUyN+zX5PeMG9ued0TKxGA5+Z1bFVMpZ8RodtADFIVURVqAWmUoQ
	H1JPNXh45Baotig8VEuAlM0P6p6mIqBxkDD5jxCoC4N/UME0GRHkySkPi06VsY15fVttGcS4yCI
	AITp9Web0yj9yIlSyMeqAtx/jPH+gYwqrxihN1u23Sxo7FHBJPKD8oZgwn259RPlq6HE55gsk8c
	XF+jFlTN4EeGXptk5iAy0DaYu6OSCxQtXrgBDNfBey2pfmG+2ArgjslvHrcC4y/7YA7l4T23hYP
	iZXwDCUiKtw3u3gw6lUMbuFXz6ZZNKS5HSnC9bb+7YCdvGLkkM1iu4blnKx7RByiiKHmb+pLVl+
	Y+1MfNQ4Ddra7C0Z04DP6Y49NYcCFOyW+lwMc+khPBigfTB0FADIY2jXQoUsdziaZUxq34ydfa2
	biGCB23lcVPmdAb/BDfmEKuAUlYZkK2QZ7FjkDMWoMueHXsFCrs3Znf+kyB6vh774SrQ6QEcuf6
	4axyKnDhgzPsSLzHSedGyYBlwDAWHXtTmGunGofWA6iZgFW06wW/8C/+ge6i5tTUw6FX2ilCrkr
	8Q2cQmSaC4s+L5tnZiwAp3tEW9A5hB9O6LnEYI6zU+8V+EcoN4f8VrrraJ1eemfp/rTWyI0HI80
	ITujtEZXEB1cdwTadzRnLoirl6LcZl7VJEHgtmuWKAA==
X-Received: by 2002:a17:902:d546:b0:2f0:22b2:bfe2 with SMTP id d9443c01a7336-2f42c536593mr32502435ad.31.1796830720715;
        Wed, 09 Dec 2026 07:38:40 -0800 (PST)
Received: from cchengyang.duckdns.org (36-226-209-114.dynamic-ip.hinet.net. [36.226.209.114])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f7610sm18978125ad.63.2026.12.09.07.38.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:38:39 -0800 (PST)
From: Cheng-Yang Chou <yphbchou0911@gmail.com>
To: Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Cc: Dave Hansen <dave.hansen@linux.intel.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	"H . Peter Anvin" <hpa@zytor.com>,
	x86@kernel.org,
	Arnd Bergmann <arnd@arndb.de>,
	linux-arch@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>,
	chengyang.chou@mediatek.com,
	Cheng-Yang Chou <yphbchou0911@gmail.com>,
	Tejun Heo <tj@kernel.org>
Subject: [PATCH v3 mm] mm/fake-numa: map each CPU only to its own node
Date: Wed,  9 Dec 2026 23:37:22 +0800
Message-ID: <20261209153749.15475-1-yphbchou0911@gmail.com>
X-Mailer: git-send-email 2.43.0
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

With numa=fake, numa_add_cpu() sets a CPU in cpumask_of_node() of every
emulated node on its physical node, while cpu_to_node() returns only
one of them. On a Raspberry Pi 5, whose firmware adds numa=fake=8 so
that memory can be interleaved across the emulated nodes, all eight
nodes list CPUs 0-3 and have N_CPU set, but cpu_to_node() is 0 for
every CPU.

No real topology puts a CPU in more than one node, and code that walks
N_CPU or cpumask_of_node() expects them to agree with cpu_to_node().
For example, sched_ext tracks idle CPUs by cpu_to_node(), so the seven
other nodes can never have an idle CPU even though N_CPU says they
have CPUs.

Set a CPU only in the cpumask of its own node, the same as without
emulation, and drop the code this leaves unused.

On that rpi5, node 0 now lists CPUs 0-3, nodes 1-7 list none and has_cpu
is 0, while the interleave policy the rpi5 kernel sets still spreads
memory over all eight nodes.

This changes what numa=fake looks like. Each CPU is only listed in the
node cpu_to_node() returns, and the other emulated nodes become
memory-only nodes. Their cpulist in sysfs is empty, they are no longer
in N_CPU or /sys/devices/system/node/has_cpu, and binding tasks to them
by CPU, with "numactl --cpunodebind=N", no longer works.

Suggested-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Cheng-Yang Chou <yphbchou0911@gmail.com>
---
Changes in v3:
- Spell out what changes for numa=fake users. (Mike)
- Rebase on memblock/for-next. Drop Patch 2 of v2, which is merged.
- Link to v2:
  https://lore.kernel.org/all/20261201091829.16311-1-yphbchou0911@gmail.com/

 arch/x86/mm/numa.c         |  4 ---
 include/asm-generic/numa.h |  4 ---
 mm/arch_numa.c             | 26 ---------------
 mm/numa_emulation.c        | 67 ++------------------------------------
 4 files changed, 3 insertions(+), 98 deletions(-)

diff --git a/arch/x86/mm/numa.c b/arch/x86/mm/numa.c
index ced66e68a68e..55d0fe9cd0b2 100644
--- a/arch/x86/mm/numa.c
+++ b/arch/x86/mm/numa.c
@@ -323,7 +323,6 @@ void __init init_cpu_to_node(void)
 
 #ifndef CONFIG_DEBUG_PER_CPU_MAPS
 
-# ifndef CONFIG_NUMA_EMU
 void numa_add_cpu(unsigned int cpu)
 {
 	cpumask_set_cpu(cpu, node_to_cpumask_map[early_cpu_to_node(cpu)]);
@@ -333,7 +332,6 @@ void numa_remove_cpu(unsigned int cpu)
 {
 	cpumask_clear_cpu(cpu, node_to_cpumask_map[early_cpu_to_node(cpu)]);
 }
-# endif	/* !CONFIG_NUMA_EMU */
 
 #else	/* !CONFIG_DEBUG_PER_CPU_MAPS */
 
@@ -393,7 +391,6 @@ void debug_cpumask_set_cpu(unsigned int cpu, int node, bool enable)
 	return;
 }
 
-# ifndef CONFIG_NUMA_EMU
 static void numa_set_cpumask(int cpu, bool enable)
 {
 	debug_cpumask_set_cpu(cpu, early_cpu_to_node(cpu), enable);
@@ -408,7 +405,6 @@ void numa_remove_cpu(unsigned int cpu)
 {
 	numa_set_cpumask(cpu, false);
 }
-# endif	/* !CONFIG_NUMA_EMU */
 
 /*
  * Returns a pointer to the bitmask of CPUs on Node 'node'.
diff --git a/include/asm-generic/numa.h b/include/asm-generic/numa.h
index e063d6487f66..f7397c158860 100644
--- a/include/asm-generic/numa.h
+++ b/include/asm-generic/numa.h
@@ -49,8 +49,4 @@ static inline int early_cpu_to_node(int cpu) { return 0; }
 
 #endif	/* CONFIG_NUMA */
 
-#ifdef CONFIG_NUMA_EMU
-void debug_cpumask_set_cpu(unsigned int cpu, int node, bool enable);
-#endif
-
 #endif	/* __ASM_GENERIC_NUMA_H */
diff --git a/mm/arch_numa.c b/mm/arch_numa.c
index 940e6d5f0023..0388b50bad63 100644
--- a/mm/arch_numa.c
+++ b/mm/arch_numa.c
@@ -59,7 +59,6 @@ EXPORT_SYMBOL(cpumask_of_node);
 
 #endif
 
-#ifndef CONFIG_NUMA_EMU
 static void numa_update_cpu(unsigned int cpu, bool remove)
 {
 	int nid = cpu_to_node(cpu);
@@ -82,7 +81,6 @@ void numa_remove_cpu(unsigned int cpu)
 {
 	numa_update_cpu(cpu, true);
 }
-#endif
 
 void numa_clear_node(unsigned int cpu)
 {
@@ -332,28 +330,4 @@ u64 __init numa_emu_dma_end(void)
 {
 	return memblock_start_of_DRAM() + SZ_4G;
 }
-
-void debug_cpumask_set_cpu(unsigned int cpu, int node, bool enable)
-{
-	struct cpumask *mask;
-
-	if (node == NUMA_NO_NODE)
-		return;
-
-	mask = node_to_cpumask_map[node];
-	if (!cpumask_available(mask)) {
-		pr_err("node_to_cpumask_map[%i] NULL\n", node);
-		dump_stack();
-		return;
-	}
-
-	if (enable)
-		cpumask_set_cpu(cpu, mask);
-	else
-		cpumask_clear_cpu(cpu, mask);
-
-	pr_debug("%s cpu %d node %d: mask now %*pbl\n",
-		 enable ? "numa_add_cpu" : "numa_remove_cpu",
-		 cpu, node, cpumask_pr_args(mask));
-}
 #endif /* CONFIG_NUMA_EMU */
diff --git a/mm/numa_emulation.c b/mm/numa_emulation.c
index d79b5e42b541..c0094808285f 100644
--- a/mm/numa_emulation.c
+++ b/mm/numa_emulation.c
@@ -366,10 +366,10 @@ static int __init setup_emu2phys_nid(int *dfl_phys_nid)
  *   are mapped to physical nodes and match the actual distances.
  *
  * - emu_nid_to_phys[] reflects how emulated nodes are mapped to physical
- *   nodes.  This is used by numa_add_cpu() and numa_remove_cpu().
+ *   nodes.
  *
- * If emulation is not enabled or fails, emu_nid_to_phys[] is filled with
- * identity mapping and no other modification is made.
+ * If emulation is not enabled or fails, the NUMA configuration is left
+ * unchanged.
  */
 void __init numa_emulation(struct numa_meminfo *numa_meminfo, int numa_dist_cnt)
 {
@@ -548,65 +548,4 @@ void __init numa_emulation(struct numa_meminfo *numa_meminfo, int numa_dist_cnt)
 no_emu:
 	memblock_free(phys_dist, phys_size);
 	numa_nodes_parsed = physnode_mask;
-	/* No emulation.  Build identity emu_nid_to_phys[] for numa_add_cpu() */
-	for (i = 0; i < ARRAY_SIZE(emu_nid_to_phys); i++)
-		emu_nid_to_phys[i] = i;
 }
-
-#ifndef CONFIG_DEBUG_PER_CPU_MAPS
-void numa_add_cpu(unsigned int cpu)
-{
-	int physnid, nid;
-
-	nid = early_cpu_to_node(cpu);
-	BUG_ON(nid == NUMA_NO_NODE || !node_online(nid));
-
-	physnid = emu_nid_to_phys[nid];
-
-	/*
-	 * Map the cpu to each emulated node that is allocated on the physical
-	 * node of the cpu's apic id.
-	 */
-	for_each_online_node(nid)
-		if (emu_nid_to_phys[nid] == physnid)
-			cpumask_set_cpu(cpu, node_to_cpumask_map[nid]);
-}
-
-void numa_remove_cpu(unsigned int cpu)
-{
-	int i;
-
-	for_each_online_node(i)
-		cpumask_clear_cpu(cpu, node_to_cpumask_map[i]);
-}
-#else	/* !CONFIG_DEBUG_PER_CPU_MAPS */
-static void numa_set_cpumask(unsigned int cpu, bool enable)
-{
-	int nid, physnid;
-
-	nid = early_cpu_to_node(cpu);
-	if (nid == NUMA_NO_NODE) {
-		/* early_cpu_to_node() already emits a warning and trace */
-		return;
-	}
-
-	physnid = emu_nid_to_phys[nid];
-
-	for_each_online_node(nid) {
-		if (emu_nid_to_phys[nid] != physnid)
-			continue;
-
-		debug_cpumask_set_cpu(cpu, nid, enable);
-	}
-}
-
-void numa_add_cpu(unsigned int cpu)
-{
-	numa_set_cpumask(cpu, true);
-}
-
-void numa_remove_cpu(unsigned int cpu)
-{
-	numa_set_cpumask(cpu, false);
-}
-#endif	/* !CONFIG_DEBUG_PER_CPU_MAPS */

base-commit: ac7c811188aff9c65e9ae64d876a5a7146e26fa2
-- 
2.56.0

