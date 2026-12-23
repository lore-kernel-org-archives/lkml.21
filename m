Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797992308;
	b=lgKVVcr96TWcX2M8S+7dWf7+Qr4nTcvNHPJbxbYOcAtY6+wPrQt2Cely3RUFJFsPdSIP
	 cPFGzZvKXVEhbp4RroICfjbdU5JMmG3PFAZq3gB4M2vZNqDl8IUPTOYh41WqNqMkx+gvS
	 zuPriR5ra4rfzKDJO2LE1n+YTIWP9SzgLjeP567n6zieZOkZhnF19SRqGxyOs6QTv4wXv
	 ZnrnWiHWq+NiDZiS9EvyiAApXlT40cQo/3/0tU8bVsPIvMONhx4azN3h2eLhsVGPsY0BC
	 6xvNRL0WFQJFNxoyN75Da227tjxpqJ5Acrf4wKXvyslGfCdYggzsqLh53+va0+TGeYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797992308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=amP5e9j+3faEfhXcFRlxc4UZq5aE0xMpMDTQZ0VkLKE=;
	b=RfC3hV3f/CqcIrjQbajBQSEmu2/T1iVKSbBFSi/C5QpyCIxTsH3qmh9xx56YJhBkeBXx
	 aM1ZvSCgRoPyV81T0tyj1vB0KDP4hnGcpU1LivULP6tAI73PTdAhuYxZavqKOw97gyN/I
	 yIywsfvDa+c4XMS3nO8QotU3Bj4H4miyjvXbdeSNM5o0DJwdvNeJjNUM4ntaW5va8qPWa
	 glbMDrufoHbexDJUpU4YhkL4o+e2t1ElRSJ3/MZB1WJykcABSkiyBw78d5Gu1bJVPW4kh
	 cy/G24PZfGwBAGrDorxJ9PtMoDebYpfHh7toIaOiE4P9QJuBB/eYQMMxrNSxhy2qAEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oUgmoebc;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83166606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 02:18:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83166606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oUgmoebc
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f775b08c86so7923345ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:18:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797992308; x=1798597108; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=amP5e9j+3faEfhXcFRlxc4UZq5aE0xMpMDTQZ0VkLKE=;
        b=oUgmoebc3A+g/Wn2xWOBSfuoOwkQ+T4aIUrlOAYm8nWez/XMvD56A9rdqjx457eKQl
         4nhu8dO1usJg72VfSI2k8spTLkDSFu2iCZkiSyuBBgDbwSKVhRIahp/BTGo3FuMRQCos
         GQ9+ePVSXpsh8PEMJuEe7c0glLsBwmL9Ong87foZCxiddbA213a3pe9wVC9DQ86M/N9s
         4PQ/ZnZivxlbINE5t8dMUYo7UR2M6JuB+iUPMGvz6EwsGjfyzvtW/pRnrEGtY3W+JQBC
         yKMJo0VRvzce2TjQuFg4Ux1ORCiX7HBIDYqd4O/xbJ+dScjShJO8JIJXM4FVYJDn8MWt
         pIug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797992308; x=1798597108;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=amP5e9j+3faEfhXcFRlxc4UZq5aE0xMpMDTQZ0VkLKE=;
        b=NnnusY2Y4MwtUWlLTt78saaJCnTCe8lyk8pYPhpx6LL3eY3YHBx0ils6R1GH5fYS/w
         knU8h8KVzrYFHgoD3yn4auSKfh5qOKu6C11U+kdjkOZiWAOxNwBFlv6PYMDFO+BjXyqW
         /u5vMo0wv+R8EcQFYfrHb8mz2iOc5PItj6kEixCXiQYk7dJ0uMu1nGajvE6KwL5BhIrg
         tqH0M6IqJuixT72OGCW4ckZArJ2533/tW9wmEQ6JQi+eWarPKl5ImiEKGAwpxMQb4MIf
         mrcC2dMCJ7y8WDGRiOtn6nCDW9x2T4DaSl1ICz6TSdNtjkb3j2bEWPeQXsxo14VfogkJ
         GoHg==
X-Forwarded-Encrypted: i=1; AL+hErE4X4nRiHOJD0yAp/9NYpXkobPgjwJgIaBOeYue/7uywJrvCgYsqHWDzlfMosSlgJiXizOW36755oBPo9Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRPCiQwWJIjsneQxr722258YUPgJ7wHompagK+jknG6+8LRWzA
	V4JauxSzjcHEnZIfOUgK6LtAy/O02izu+vi372BeSHTWBrHUI9xOmUBz
X-Gm-Gg: AZFdTZcQGEYdjPioLUc4xMLCgSVWImdtWAXmBxNNSqIfmCAzleRi3X50D2KzyQN3mYc
	kbf0JiZ2kk3AytdCXeAXMjZ5nYNJ6nXKYnE+HIkU+CNOaN/k3NLzhmP3AJQmZLZlUdgZNnYuF8s
	yk9bRrzCNSCOh1UNRYr8eKIWImKcRHn0kvEzsd0lqkf/vOn5NHX+oXvKrGfiBWr1pNRLBrJr0Zc
	dqpG2FC6HlG+f47zRWyuoPwHGOKxa3lXHmttabpacHsdDSbykJwsfZde1Nn1N6xOGo19ZUxltvC
	ECD6yB76ZVrh2Lz77yLSi1i+9x4mMUmBTermvIAsNxE5a8p8Uh09JVmAqydPa9vXKut7MDFMcAH
	LnCdTApec65mXSnUnIWmhWSsK5RebJbmPfyDiFExfx750jVskNwK5KoQDSfgcjSAyzResW3gDGV
	yv81ztLQb0kXRFAMnyhOlpyLtIg9zGLap4CSRLNM+XZYx7zdwoja62dAMBMCqvuzyvEStUZOYtK
	Cn9DmAxQPWZJZA/V2qr3vZV397I/+P0pLX9ufN/zKB1Agxax4Mj4qL43kWsGY09k73GbByHOwAL
	DaQ+H4z3WhZ9eRI+WUr0EoBfs3AmNjMYwyqMW61qaadLVSy/jVsOww7I
X-Received: by 2002:a17:902:fc85:b0:2f0:382c:5597 with SMTP id d9443c01a7336-2f7723dbeaamr30309975ad.62.1797992307649;
        Tue, 22 Dec 2026 18:18:27 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f789e4669dsm8184425ad.32.2026.12.22.18.18.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 18:18:27 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] arm64: errata: Add Cortex-A720AE 4679312 workaround
Date: Wed, 23 Dec 2026 10:18:22 +0800
Message-Id: <20261223021822.934843-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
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

On A720AE r0p0/r0p1, PMSEVFR_EL1[15:13] and
PMSNEVFR_EL1[15:13] are writable although they should be RAZ/WI.
Setting the PMSEVFR_EL1 bits can discard SPE records when event
filtering is enabled. The SPE PMU probe also advertises these bits as
supported after writing all ones to PMSEVFR_EL1.

Add a local CPU erratum for A720AE r0p0-r0p1 and exclude these bits
from the probe write and the PMU capability mask. Mask the probed RES0
bits from final filter writes so any invalid bits cannot reach either
register. The original values remain subject to existing event filter
validation, which rejects them with -EOPNOTSUPP.

Tested on Cortex-A720AE r0p1 with a Linux 6.18.34+ backport:
  - bits [15:13] are cleared in the advertised event_filter caps;
  - perf rejects all six positive and inverted filters using any
    reserved bit with -EOPNOTSUPP;
  - perf record succeeds without a filter and with event_filter=0x2.

Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
---
 Documentation/arch/arm64/silicon-errata.rst |  2 ++
 arch/arm64/Kconfig                          | 15 +++++++++++++++
 arch/arm64/kernel/cpu_errata.c              |  8 ++++++++
 arch/arm64/tools/cpucaps                    |  1 +
 drivers/perf/arm_spe_pmu.c                  | 12 ++++++++++--
 5 files changed, 36 insertions(+), 2 deletions(-)

diff --git a/Documentation/arch/arm64/silicon-errata.rst b/Documentation/arch/arm64/silicon-errata.rst
index bffaa46c664b..073f60774b1a 100644
--- a/Documentation/arch/arm64/silicon-errata.rst
+++ b/Documentation/arch/arm64/silicon-errata.rst
@@ -181,6 +181,8 @@ stable kernels.
 +----------------+-----------------+-----------------+-----------------------------+
 | ARM            | Cortex-A720     | #4689339        | ARM64_ERRATUM_3821522       |
 +----------------+-----------------+-----------------+-----------------------------+
+| ARM            | Cortex-A720AE   | #4679312        | ARM64_ERRATUM_4679312       |
++----------------+-----------------+-----------------+-----------------------------+
 | ARM            | Cortex-A720AE   | #4689340        | ARM64_ERRATUM_3821522       |
 +----------------+-----------------+-----------------+-----------------------------+
 | ARM            | Cortex-A725     | #3456106        | ARM64_ERRATUM_3194386       |
diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
index 9b08b2457a55..81bad69b5910 100644
--- a/arch/arm64/Kconfig
+++ b/arch/arm64/Kconfig
@@ -1248,6 +1248,21 @@ config ARM64_ERRATUM_4193714
 
 	  If unsure, say Y.
 
+config ARM64_ERRATUM_4679312
+	bool "Cortex-A720AE: 4679312: Reserved SPE event filter bits are writable"
+	default y
+	help
+	  This option adds the workaround for ARM Cortex-A720AE erratum 4679312.
+
+	  On affected Cortex-A720AE r0p0 and r0p1 cores, PMSEVFR_EL1 and
+	  PMSNEVFR_EL1 bits 15:13 are writable instead of RAZ/WI. Setting
+	  PMSEVFR_EL1 bits 15:13 may incorrectly discard SPE records.
+
+	  Work around this problem by treating these bits as reserved and
+	  clearing them before writing either event filter register.
+
+	  If unsure, say Y.
+
 config ARM64_ERRATUM_4118414
 	bool "Various: Completion of affected memory accesses might not be guaranteed by completion of a TLBI"
 	default y
diff --git a/arch/arm64/kernel/cpu_errata.c b/arch/arm64/kernel/cpu_errata.c
index 0ded97d7cbec..a6ec68bd678b 100644
--- a/arch/arm64/kernel/cpu_errata.c
+++ b/arch/arm64/kernel/cpu_errata.c
@@ -1071,6 +1071,14 @@ const struct arm64_cpu_capabilities arm64_errata[] = {
 		MIDR_FIXED(MIDR_CPU_VAR_REV(1, 2), BIT(0)),
 	},
 #endif
+#ifdef CONFIG_ARM64_ERRATUM_4679312
+	{
+		.desc = "ARM erratum 4679312",
+		.capability = ARM64_WORKAROUND_4679312,
+		/* Cortex-A720AE r0p0 - r0p1 */
+		ERRATA_MIDR_RANGE(MIDR_CORTEX_A720AE, 0, 0, 0, 1),
+	},
+#endif
 #ifdef CONFIG_ARM64_WORKAROUND_SPECULATIVE_UNPRIV_LOAD
 	{
 		.desc = "ARM errata 2966298, 3117295",
diff --git a/arch/arm64/tools/cpucaps b/arch/arm64/tools/cpucaps
index a0a0ee33fd09..2933457d270a 100644
--- a/arch/arm64/tools/cpucaps
+++ b/arch/arm64/tools/cpucaps
@@ -110,6 +110,7 @@ WORKAROUND_2645198
 WORKAROUND_2658417
 WORKAROUND_4193714
 WORKAROUND_4311569
+WORKAROUND_4679312
 WORKAROUND_AMPERE_AC03_CPU_38
 WORKAROUND_AMPERE_AC04_CPU_23
 WORKAROUND_TRBE_OVERWRITE_FILL_MODE
diff --git a/drivers/perf/arm_spe_pmu.c b/drivers/perf/arm_spe_pmu.c
index 707778c67dab..838523082827 100644
--- a/drivers/perf/arm_spe_pmu.c
+++ b/drivers/perf/arm_spe_pmu.c
@@ -91,6 +91,8 @@ struct arm_spe_pmu {
 #define SPE_PMU_FEAT_DEV_PROBED			(1UL << 63)
 	u64					features;
 
+#define SPE_PMU_PMSEVFR_RESERVED		GENMASK(15, 13)
+
 	u64					pmsevfr_res0;
 	u16					max_record_sz;
 	u16					align;
@@ -896,10 +898,12 @@ static void arm_spe_pmu_start(struct perf_event *event, int flags)
 	write_sysreg_s(reg, SYS_PMSFCR_EL1);
 
 	reg = arm_spe_event_to_pmsevfr(event);
+	reg &= ~spe_pmu->pmsevfr_res0;
 	write_sysreg_s(reg, SYS_PMSEVFR_EL1);
 
 	if (spe_pmu->features & SPE_PMU_FEAT_INV_FILT_EVT) {
 		reg = arm_spe_event_to_pmsnevfr(event);
+		reg &= ~spe_pmu->pmsevfr_res0;
 		write_sysreg_s(reg, SYS_PMSNEVFR_EL1);
 	}
 
@@ -1108,6 +1112,7 @@ static void __arm_spe_pmu_dev_probe(void *info)
 {
 	int fld;
 	u64 reg;
+	u64 pmsevfr_res0 = 0;
 	struct arm_spe_pmu *spe_pmu = info;
 	struct device *dev = &spe_pmu->pdev->dev;
 
@@ -1225,8 +1230,11 @@ static void __arm_spe_pmu_dev_probe(void *info)
 	}
 
 	/* Write all 1s and then read back. Unsupported filter bits are RAZ/WI. */
-	write_sysreg_s(U64_MAX, SYS_PMSEVFR_EL1);
-	spe_pmu->pmsevfr_res0 = ~read_sysreg_s(SYS_PMSEVFR_EL1);
+	if (IS_ENABLED(CONFIG_ARM64_ERRATUM_4679312) &&
+	    this_cpu_has_cap(ARM64_WORKAROUND_4679312))
+		pmsevfr_res0 = SPE_PMU_PMSEVFR_RESERVED;
+	write_sysreg_s(U64_MAX & ~pmsevfr_res0, SYS_PMSEVFR_EL1);
+	spe_pmu->pmsevfr_res0 = ~read_sysreg_s(SYS_PMSEVFR_EL1) | pmsevfr_res0;
 
 	dev_info(dev,
 		 "probed SPEv1.%d for CPUs %*pbl [max_record_sz %u, align %u, features 0x%llx]\n",
-- 
2.34.1

