Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798457185;
	b=wym08UccbdQgrTjflT84Drla0owO/J6S4hp8Wp/sT+Pr0WBItY9JtSLb2+cE00YZ5rLB
	 2hSdNrEjg83KKCbPE3FB4r4mVbn/8k98L1KwCo0UJxGObmN/jOzw6TcmOuITiSSXUqxEL
	 bfxHDY5S0aTgv+O4JlYDXDD7ZTvhRKrnqyXAaRJhNPFgNb/2au7ooqxTos+lJqLUwWnfU
	 Iif6P90GNN/MvPshKozrOxUTJJY6T+BiFrJASGvNu2r4V3qG9SqBInZBbR9IaNYnvTwbj
	 CzaH7Y+j2CYcE8MPn7D01NNUsusi49tKrhlDzXxoO38FtDRuYVu2yygNQuns5SpXFBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457185;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZamRFQn+TH4bOS0cGZ9qzxrw45VNMI67p3QVFyS0ARs=;
	b=VBD4HdxkVcSINo/+zWHSh/2OHrJ3EEPDHt4igbBB7aZFEkkg6rIb6XSIPtbEfWC4K7KC
	 WsXDQe4c9Y6620iqywFRPPPbjUd1zI4llahn0DAEgzgoBeUe2xYL2Z4l0vPbGx6Hu5suk
	 B1y8R71+kyBPnRUjdE85gu1OcBAZ4W0Y5Dlj3qUQAxwKk6wm/YGUP2WkW+fSfNEI+7hUP
	 G1IhQK1lWa1Z0EXspCyXlAdK0g8Y12a5NzGcng/v/KZ+IAn2Td7gNrCPWfhW8pepTQsUs
	 AUJMJiMBgPNxkpPdBygkQFV70glCef6QZSD57H7plU6FXTgaXRvER74EjOlqya6mvEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6642606A699
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 11:26:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6642606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so2140581a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 03:26:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798457184; x=1799061984;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZamRFQn+TH4bOS0cGZ9qzxrw45VNMI67p3QVFyS0ARs=;
        b=HLB5XYEDoUh0p8OYKrdBltHXqPGUtIJxu/ghrJvVNUHIQLyGSFiJaunmw4bSnsjHZ5
         78foPSl1ZW5t+VmYF+akEgmvAQuSTFEiYInJXkjeDb8heCRufwGInqp8Nm65UnIKnRw7
         FPrOtNSSCg/2v3o1yzxwbdiT1BHScEFfnnvaxtQB9JPWoLGRB6/YYsr24jN8g0IlzWRG
         SrzQKbpltx5aqXiZ7pBJf55bwEl5qLV8Ykf5dVpdPx/hG+z1WoIUzAI+cyvWQZnJd5FH
         pvOX2g7TT/nDMztioffWBSc1CQawDSrYeCwwQ+PhHjSAcJyhMJT/dwDQlXOB3UpiYl/a
         iWkg==
X-Forwarded-Encrypted: i=1; AL+hErERzkn3KPqIFeL7rJBGuQB6I8+1Outs4VW917WZuMAZP0XyVyMTv7TDVW0B98NFAD2L64Aw5qm3/H4lYYA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWREkI2QCdOAtxaUTxmnUddh41lWYVASWT9Bz1A0H11vq8ckHN
	X/fJTXyq7cKWO8vx/l/dm/yW2kDF36PekPIQcuwGsLRdfqJffVAozsuP
X-Gm-Gg: AZFdTZfwNgzb02XXTphUCwX1Fc6IBCy4re3hblKZlFmBO2Ody8cw5HoO8yeDcwbq94F
	1eBrkVdl5BbCBde88mjHg/5XqVjWpdrcqr1TV3V5q5aKFjm1K5xyTgi61Fm+LkqizEBo24CZ0wF
	sg1a3D1J160dM50A97OG7zWYXyKGgcn+T1n67iFzbZTTNCz3zhpk16APKcSnbVZgjjvvYNC0aZb
	Zl5OiGGlUmhVj/YEEoE3JixNFW5TPx42ck+dE1L7yUNIS9nGZqyrmhCAi9FwjPz5++kYRrGAGf3
	yTPibjFUDkNceuZMOH2Civez9nzBZvwWDLGWzeVuqiZZQYMZRiGZjz5x7u7DGx4vMpyd26sXwKH
	VgrTBiLPxpAG34/8js0YyWAAwrgKYHrWApzbVqhbAoLs5fOvrpuRakdcUPP2dpb9ELmnmlbWK0O
	57dJh1ahRRY9LK5rSjmeMPQ8jZxjdiu1oRy7ov/ydaYxG+jgRY9vPa2qaa16yN9RNIDKN7P0TOV
	FbngCFDL38VMcpivyesGtTFsd8jr21gGQsbZfHAUid0Lk0R3VR0NZY1JM53R9dNWXRSZzJsT9nB
	ZtUImZ0Bm3FrDDfmnhtf+qYbZNfWf+1f7lGd6s++pjOWuqRM1VxHNHA4ACG/5rNsPYWSSanTREd
	e
X-Received: by 2002:a17:90b:3144:b0:3bb:7591:4a9a with SMTP id 98e67ed59e1d1-3bbbb7bf3a4mr15320869a91.33.1798457183980;
        Mon, 28 Dec 2026 03:26:23 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc453f585dsm15611552a91.7.2026.12.28.03.25.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:26:23 -0800 (PST)
From: Hongyu Xie <xiehongyu1@kylinos.cn>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Kees Cook <kees@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Juergen Gross <jgross@suse.com>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G . Piccoli" <gpiccoli@igalia.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-watchdog@vger.kernel.org,
	kvmarm@lists.linux.dev,
	virtualization@lists.linux.dev,
	linux-perf-users@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hongyu Xie <xiehongyu1@kylinos.cn>
Subject: [PATCH v2 5/7] perf: arm_pmuv3: reserve cycle counter for kernel hardlockup watchdog
Date: Mon, 28 Dec 2026 19:23:07 +0800
Message-Id: <20261228112309.71726-6-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20261228112309.71726-1-xiehongyu1@kylinos.cn>
References: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
 <20261228112309.71726-1-xiehongyu1@kylinos.cn>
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

On arm64 platforms using CONFIG_HARDLOCKUP_DETECTOR_PERF with NMI-capable
PMU interrupts, pinned userspace or profiling CPU_CYCLES events can
occupy PMCCNTR_EL0 and exhaust hardware counters, causing hardlockup
watchdog scheduling or hotplug re-enablement to fail with -EAGAIN and
move into PERF_EVENT_STATE_ERROR.

Add a read-only (0444) module parameter reserve_cycle_for_watchdog
(enabled by default when CONFIG_HARDLOCKUP_DETECTOR_PERF=y) in
arm_pmuv3 and document arm_pmuv3.reserve_cycle_for_watchdog= in
kernel-parameters.txt. When enabled and arm_pmu_irq_is_nmi() is true
on PMUs with general-purpose counters available, non-watchdog
CPU_CYCLES events (distinguished via !is_default_overflow_handler()
while permitting both PERF_TYPE_HARDWARE and PERF_TYPE_RAW watchdog
events) decline PMCCNTR_EL0 in armv8pmu_can_use_pmccntr() and fall back
to general-purpose programmable counters (while rejecting 64-bit
direct user-access cycle events on pre-ARMv8.5 PMUs lacking
FEAT_PMUv3p5 long event counters rather than misplacing them onto a
single 32-bit PMEVCNTR<n>_EL0 counter), keeping PMCCNTR_EL0 available
for the kernel hardlockup watchdog.

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 .../admin-guide/kernel-parameters.txt         | 11 ++++
 drivers/perf/arm_pmuv3.c                      | 53 +++++++++++++++++--
 include/linux/perf/arm_pmuv3.h                |  5 ++
 3 files changed, 64 insertions(+), 5 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index a6869aca7697..73a2abd2fc04 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -595,6 +595,17 @@ Kernel parameters
 	arm64.nowfxt    [ARM64] Unconditionally disable Wait For Event with
 			Timeout and Wait For Interrupt with Timeout support
 
+	arm_pmuv3.reserve_cycle_for_watchdog=
+			[ARM64,PERF]
+			Format: <bool>
+			Reserve the dedicated 64-bit cycle counter
+			(PMCCNTR_EL0) for the kernel perf hardlockup
+			watchdog when CONFIG_HARDLOCKUP_DETECTOR_PERF is
+			enabled so non-watchdog CPU_CYCLES events allocate
+			general-purpose programmable counters instead
+			(default: Y if CONFIG_HARDLOCKUP_DETECTOR_PERF=y,
+			otherwise N).
+
 	ataflop=	[HW,M68k]
 
 	atkbd.extra=	[HW] Enable extra LEDs and keys on IBM RapidAccess,
diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
index 6dff978deca3..92b42d4368d1 100644
--- a/drivers/perf/arm_pmuv3.c
+++ b/drivers/perf/arm_pmuv3.c
@@ -18,6 +18,8 @@
 #include <linux/acpi.h>
 #include <linux/bitfield.h>
 #include <linux/clocksource.h>
+#include <kunit/visibility.h>
+#include <linux/moduleparam.h>
 #include <linux/of.h>
 #include <linux/perf/arm_pmu.h>
 #include <linux/perf/arm_pmuv3.h>
@@ -31,6 +33,12 @@
 /* ARMv8 Cortex-A53 specific event types. */
 #define ARMV8_A53_PERFCTR_PREF_LINEFILL				0xC2
 
+static bool reserve_cycle_for_watchdog =
+	IS_ENABLED(CONFIG_HARDLOCKUP_DETECTOR_PERF);
+module_param(reserve_cycle_for_watchdog, bool, 0444);
+MODULE_PARM_DESC(reserve_cycle_for_watchdog,
+		 "Reserve PMCCNTR_EL0 for kernel hardlockup watchdog cycle event");
+
 /* ARMv8 Cavium ThunderX specific event types. */
 #define ARMV8_THUNDER_PERFCTR_L1D_CACHE_MISS_ST			0xE9
 #define ARMV8_THUNDER_PERFCTR_L1D_CACHE_PREF_ACCESS		0xEA
@@ -983,6 +991,36 @@ static int armv8pmu_get_chain_idx(struct pmu_hw_events *cpuc,
 	return -EAGAIN;
 }
 
+VISIBLE_IF_KUNIT bool
+armv8pmu_is_watchdog_cycle_event(struct perf_event *event)
+{
+	if ((event->attach_state & PERF_ATTACH_TASK) || !event->attr.pinned ||
+	    !event->overflow_handler || is_default_overflow_handler(event))
+		return false;
+
+	if (event->attr.type == PERF_TYPE_HARDWARE &&
+	    event->attr.config == PERF_COUNT_HW_CPU_CYCLES)
+		return true;
+
+	if (event->attr.type == PERF_TYPE_RAW &&
+	    event->attr.config == ARMV8_PMUV3_PERFCTR_CPU_CYCLES)
+		return true;
+
+	return false;
+}
+EXPORT_SYMBOL_IF_KUNIT(armv8pmu_is_watchdog_cycle_event);
+
+static bool armv8pmu_cycle_reserved_for_watchdog(struct arm_pmu *armpmu,
+						 struct perf_event *event)
+{
+	return IS_ENABLED(CONFIG_HARDLOCKUP_DETECTOR_PERF) &&
+	       reserve_cycle_for_watchdog &&
+	       arm_pmu_irq_is_nmi() &&
+	       (find_first_bit(armpmu->cntr_mask, ARMV8_PMU_CYCLE_IDX) <
+		ARMV8_PMU_CYCLE_IDX) &&
+	       !armv8pmu_is_watchdog_cycle_event(event);
+}
+
 static bool armv8pmu_can_use_pmccntr(struct pmu_hw_events *cpuc,
 				     struct perf_event *event)
 {
@@ -993,6 +1031,9 @@ static bool armv8pmu_can_use_pmccntr(struct pmu_hw_events *cpuc,
 	if (evtype != ARMV8_PMUV3_PERFCTR_CPU_CYCLES)
 		return false;
 
+	if (armv8pmu_cycle_reserved_for_watchdog(cpu_pmu, event))
+		return false;
+
 	/*
 	 * A CPU_CYCLES event with threshold counting cannot use PMCCNTR_EL0
 	 * since it lacks threshold support.
@@ -1024,12 +1065,13 @@ static int armv8pmu_get_event_idx(struct pmu_hw_events *cpuc,
 	if (armv8pmu_can_use_pmccntr(cpuc, event)) {
 		if (!test_and_set_bit(ARMV8_PMU_CYCLE_IDX, cpuc->used_mask))
 			return ARMV8_PMU_CYCLE_IDX;
-		else if (armv8pmu_event_is_64bit(event) &&
-			   armv8pmu_event_want_user_access(event) &&
-			   !armv8pmu_has_long_event(cpu_pmu))
-				return -EAGAIN;
 	}
 
+	if (armv8pmu_event_is_64bit(event) &&
+	    armv8pmu_event_want_user_access(event) &&
+	    !armv8pmu_has_long_event(cpu_pmu))
+		return -EAGAIN;
+
 	/*
 	 * Always prefer to place a instruction counter into the instruction counter,
 	 * but don't expose the instruction counter to userspace access as userspace
@@ -1250,7 +1292,8 @@ static int __armv8_pmuv3_map_event(struct perf_event *event,
 			return -EINVAL;
 		if (armv8pmu_event_is_64bit(event) &&
 		    (hw_event_id != ARMV8_PMUV3_PERFCTR_CPU_CYCLES ||
-		     armpmu->avoid_pmccntr) &&
+		     armpmu->avoid_pmccntr ||
+		     armv8pmu_cycle_reserved_for_watchdog(armpmu, event)) &&
 		    !armv8pmu_has_long_event(armpmu))
 			return -EOPNOTSUPP;
 
diff --git a/include/linux/perf/arm_pmuv3.h b/include/linux/perf/arm_pmuv3.h
index d698efba28a2..500d256474cd 100644
--- a/include/linux/perf/arm_pmuv3.h
+++ b/include/linux/perf/arm_pmuv3.h
@@ -315,4 +315,9 @@
 
 #include <asm/arm_pmuv3.h>
 
+#if IS_ENABLED(CONFIG_KUNIT)
+struct perf_event;
+bool armv8pmu_is_watchdog_cycle_event(struct perf_event *event);
+#endif
+
 #endif
-- 
2.32.0

