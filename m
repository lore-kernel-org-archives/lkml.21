Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247114;
	b=nuT4+kEV5f6xKy0zCE6pwwzLpTSZj4Z2C9ut9yJrqT14e9si4t3CbOhxQXHXfEnWWf/k
	 517A4L3mhqbykg4sGVtI40tXLp3huVS9x1zzcMXZA7j1jze3Z4ASpK/JQ33LhEt9MmyRv
	 lin8Hvr19PI5ewLfRzyKCk16twuKyAMw5wCoYXidE/tNYzmzCUIxV/qZjo9yXCFikRpz6
	 IZ6/GmUOqNSF2/XPZhQyrVLlJ7eEm7VgLRehvQqjrjbRpIRhJ7KGGH1naQONQFoAEwVD6
	 qrFCujDIj6M9nW1lhxhphSFJbyPz78GmwzooXJQtJAli+NUJgzNQPfscl5Q3wCqaVrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247114;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=QhQLCxa3vJPc14rUdiHEfb8YzVj58VmmFRStCqChPU8=;
	b=rSklhjskcKi4p5OAGAA0+U4KPlHPEOq6o1sJ9r3M2uQNiW0tbtH3UJvdHq2sXpbgtfDP
	 UBWwuf1Dv9d+bJDtZOHWslkcedRgIO8T0+hPfZj6Lpwo+uoe3PO5yFcpS2+BU2LNI4vVw
	 EfkhXhANTH7rcj5BJZdaHULjWIvGzkQ74B/fS6yQC7P/JiHi+SOplKjpnpNfO1JkqyCJm
	 bUgAuG0WwqllvyXd9rE2xd2yxxdxcCXXqOqds8J7xYcO8diCov34Kljl9Uod0ts5703vG
	 ZJ0QCMCtREAo+sNG5XVQlbN19ySaxHRPtHojS7ZLNs12PpBtPjoxH7BkkPrCekmzToQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=qILizAgd;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CA8AA606A6B9;
	Mon, 14 Dec 2026 11:18:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA8AA606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=qILizAgd
Received: from linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net (linux.microsoft.com [13.77.154.182])
	by linux.microsoft.com (Postfix) with ESMTPSA id 3A36F20B716F;
	Mon, 14 Dec 2026 03:18:19 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 3A36F20B716F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797247099;
	bh=QhQLCxa3vJPc14rUdiHEfb8YzVj58VmmFRStCqChPU8=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=qILizAgd5OsyvogcPsuvKRheDYmpcbzfxD2Do0weZJ+iDonUriZgAtbePKQd9criS
	 naTWMVGdk3ch/kbcHGJQkd/YeR86sz1p/3L3ItXVXOc8+ZlCgl9dmYduCLB8fDSlOq
	 LSOWdPw4FfBmkgw+2OIiPqdq30F1jzsO9P71om7c=
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
To: ptsm@linux.microsoft.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	akpm@linux-foundation.org,
	dianders@chromium.org,
	mrungta@google.com,
	pmladek@suse.com,
	ruanjinjie@huawei.com,
	kas@kernel.org,
	vladimir.murzin@arm.com,
	fuad.tabba@linux.dev,
	zhangpengjie2@huawei.com,
	sean@starlabs.systems,
	tzungbi@kernel.org,
	tzimmermann@suse.de,
	wenst@chromium.org,
	jonathan.cameron@oss.qualcomm.com,
	suzuki.poulose@arm.com,
	aneesh.kumar@kernel.org,
	steven.price@arm.com,
	edcr1790@gmail.com,
	feng.tang@linux.alibaba.com,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	ssengar@linux.microsoft.com,
	asdesai@microsoft.com,
	tgopinath@linux.microsoft.com
Subject: [RFC PATCH 3/3] firmware: report EL3 residency after an arm64 backtrace timeout
Date: Mon, 14 Dec 2026 03:18:17 -0800
Message-ID: <20261214111817.1971632-4-ptsm@linux.microsoft.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261214111817.1971632-1-ptsm@linux.microsoft.com>
References: <20261214111817.1971632-1-ptsm@linux.microsoft.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A backtrace timeout alone does not tell whether the target CPU was
executing firmware. Query the optional EL3 statistics service from the
requesting CPU to report the target CPU’s residency at query time.
If the target is in EL3, report the duration of its current visit and
its saved PC and PSTATE provide context for investigating the timeout.

Report an ongoing visit separately: its duration is not yet included
in the total for completed visits.

Signed-off-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
---
 .../admin-guide/lockup-watchdogs.rst          |  29 +++
 MAINTAINERS                                   |   6 +
 drivers/firmware/Kconfig                      |  12 ++
 drivers/firmware/Makefile                     |   1 +
 drivers/firmware/el3_stall_check.c            | 180 ++++++++++++++++++
 5 files changed, 228 insertions(+)
 create mode 100644 drivers/firmware/el3_stall_check.c

diff --git a/Documentation/admin-guide/lockup-watchdogs.rst b/Documentation/admin-guide/lockup-watchdogs.rst
index 8f245f4a95b7..a6a26b7028c4 100644
--- a/Documentation/admin-guide/lockup-watchdogs.rst
+++ b/Documentation/admin-guide/lockup-watchdogs.rst
@@ -177,3 +177,32 @@ In either case, the set of cores excluded from running the watchdog
 may be adjusted via the kernel.watchdog_cpumask sysctl.  For
 nohz_full cores, this may be useful for debugging a case where the
 kernel seems to be hanging on the nohz_full cores.
+
+Arm64 EL3 firmware diagnosis
+============================
+
+A CPU that remains in EL3 cannot answer a kernel backtrace request, even
+one delivered through SDEI. A timeout alone does not establish that the
+CPU was in EL3.
+
+With ``CONFIG_EL3_STALL_CHECK``, the NMI backtrace framework queries
+EL3 residency for CPUs still pending after its 10-second wait. The
+query runs on the requesting CPU without interrupting the target. TF-A
+must be built with ``ENABLE_EL3_STATS=1``.
+
+The report describes the target at query time:
+
+- In EL3 firmware: how long the current EL3 visit has lasted and the saved
+  lower-EL PC and PSTATE (``ELR_EL3`` and ``SPSR_EL3``).
+- Not in EL3 firmware.
+- Target MPIDR rejected: firmware cannot distinguish an invalid MPIDR from
+  a CPU that is not powered on in its return code.
+
+The count and total time for completed EL3 visits exclude any visit still
+in progress. That visit is reported separately with its entry number and
+elapsed time so far. If firmware does not support the service, nothing is
+reported.
diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..2d5ec3382dda 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -9829,6 +9829,12 @@ L:	linux-fbdev@vger.kernel.org
 S:	Maintained
 F:	drivers/video/fbdev/efifb.c
 
+EL3 STALL CHECK DRIVER (TF-A)
+M:	Prasanna Kumar T S M <ptsm@linux.microsoft.com>
+L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
+S:	Maintained
+F:	drivers/firmware/el3_stall_check.c
+
 ELM327 CAN NETWORK DRIVER
 M:	Max Staudt <max@enpas.org>
 L:	linux-can@vger.kernel.org
diff --git a/drivers/firmware/Kconfig b/drivers/firmware/Kconfig
index 43e2e2a64594..04a59179e2a4 100644
--- a/drivers/firmware/Kconfig
+++ b/drivers/firmware/Kconfig
@@ -60,6 +60,18 @@ config ARM_SDEI_NMI
 
 	  If unsure, say N.
 
+config EL3_STALL_CHECK
+	bool "TF-A EL3 firmware stall diagnosis"
+	depends on ARM64 && HAVE_ARM_SMCCC_DISCOVERY
+	select NMI_BACKTRACE_STALL_CHECK
+	help
+	  When a CPU fails to answer a backtrace request, e.g. from the
+	  hardlockup detector, query the optional Trusted Firmware-A EL3
+	  statistics service to report whether the CPU is in EL3 at
+	  query time and, if so, for how long.
+
+	  If unsure, say N.
+
 config EDD
 	tristate "BIOS Enhanced Disk Drive calls determine boot disk"
 	depends on X86
diff --git a/drivers/firmware/Makefile b/drivers/firmware/Makefile
index 50b338313152..e41d3b110d8d 100644
--- a/drivers/firmware/Makefile
+++ b/drivers/firmware/Makefile
@@ -8,6 +8,7 @@ obj-$(CONFIG_ARM_SDEI_NMI)	+= arm_sdei_nmi.o
 obj-$(CONFIG_DMI)		+= dmi_scan.o
 obj-$(CONFIG_DMI_SYSFS)		+= dmi-sysfs.o
 obj-$(CONFIG_EDD)		+= edd.o
+obj-$(CONFIG_EL3_STALL_CHECK)	+= el3_stall_check.o
 obj-$(CONFIG_DMIID)		+= dmi-id.o
 obj-$(CONFIG_INTEL_STRATIX10_SERVICE) += stratix10-svc.o
 obj-$(CONFIG_INTEL_STRATIX10_RSU)     += stratix10-rsu.o
diff --git a/drivers/firmware/el3_stall_check.c b/drivers/firmware/el3_stall_check.c
new file mode 100644
index 000000000000..a49ab7fb8e79
--- /dev/null
+++ b/drivers/firmware/el3_stall_check.c
@@ -0,0 +1,180 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * TF-A EL3 residency statistics, queried via SMCCC.
+ *
+ * The query executes on the calling CPU and reads the target CPU's EL3
+ * bookkeeping without interrupting the target. It reports residency at
+ * query time, not necessarily when the backtrace was requested.
+ */
+
+#define pr_fmt(fmt) "el3-stall: " fmt
+
+#include <linux/arm-smccc.h>
+#include <linux/cpumask.h>
+#include <linux/errno.h>
+#include <linux/init.h>
+#include <linux/kernel.h>
+#include <linux/math64.h>
+#include <linux/nmi.h>
+#include <linux/printk.h>
+#include <linux/types.h>
+#include <linux/uuid.h>
+
+#include <asm/arch_timer.h>
+#include <asm/irq.h>
+#include <asm/smp_plat.h>
+
+#include <clocksource/arm_arch_timer.h>
+
+#define VEN_EL3_SVC_UID			0x8700ff01
+#define TFA_EL3_STATS_GET_64		0xc7000050
+#define TFA_EL3_STATS_GET_VERSION_64	0xc7000051
+#define TFA_EL3_STATS_VERSION		1
+#define TFA_SMC_DENIED			(-3)
+#define TFA_SMC_INVALID_PARAM		(-4)
+
+static const uuid_t tfa_el3_uuid __initconst =
+	UUID_INIT(0xb6011dca, 0x57c4, 0x407e, 0x83, 0xf0,
+		  0xa7, 0xed, 0xda, 0xf0, 0xdf, 0x6c);
+
+struct el3_stats {
+	u64 entry_count;
+	u64 last_entry_ts; /* CNTPCT at the last EL3 entry */
+	u64 total_el3_time;
+	bool in_el3;
+	u64 elr_el3;
+	u64 spsr_el3;
+};
+
+static int el3_query(unsigned int cpu, struct el3_stats *stats)
+{
+	struct arm_smccc_1_2_regs args = {
+		.a0 = TFA_EL3_STATS_GET_64,
+		.a1 = cpu_logical_map(cpu),
+	};
+	struct arm_smccc_1_2_regs res;
+
+	/* Results are returned in X1-X6, beyond what arm_smccc_res holds. */
+	arm_smccc_1_2_smc(&args, &res);
+
+	switch ((long)res.a0) {
+	case SMCCC_RET_SUCCESS:
+		break;
+	case SMCCC_RET_NOT_SUPPORTED:
+		return -EOPNOTSUPP;
+	case TFA_SMC_DENIED:
+		return -EACCES;
+	case TFA_SMC_INVALID_PARAM:
+		return -EINVAL;
+	default:
+		return -EIO;
+	}
+
+	if (res.a4 > 1 || (res.a4 && !res.a1))
+		return -EIO;
+
+	*stats = (struct el3_stats) {
+		.entry_count = res.a1,
+		.last_entry_ts = res.a2,
+		.total_el3_time = res.a3,
+		.in_el3 = res.a4,
+		.elr_el3 = res.a5,
+		.spsr_el3 = res.a6,
+	};
+
+	return 0;
+}
+
+static u64 el3_ticks_to_ms(u64 ticks)
+{
+	u32 rate = arch_timer_get_rate();
+
+	return rate ? mul_u64_u32_div(ticks, MSEC_PER_SEC, rate) : 0;
+}
+
+static void el3_report_residency(unsigned int cpu, const struct el3_stats *s)
+{
+	u64 now = __arch_counter_get_cntpct_stable();
+	u64 ms = now > s->last_entry_ts ?
+		 el3_ticks_to_ms(now - s->last_entry_ts) : 0;
+
+	pr_alert("CPU%u: still in EL3 firmware at query time, visit #%llu: %llu ms so far (ELR_EL3 0x%llx, SPSR_EL3 0x%llx)\n",
+		 cpu, s->entry_count, ms, s->elr_el3, s->spsr_el3);
+}
+
+static void el3_report_completed(unsigned int cpu, const struct el3_stats *s)
+{
+	u64 visits = s->entry_count - s->in_el3;
+	u64 ms = el3_ticks_to_ms(s->total_el3_time);
+	bool sub_ms = s->total_el3_time && !ms;
+
+	if (!visits) {
+		pr_alert("CPU%u: no completed EL3 visits\n", cpu);
+		return;
+	}
+
+	pr_alert("CPU%u: %llu completed EL3 visit%s: %s%llu ms total\n",
+		 cpu, visits, visits == 1 ? "" : "s",
+		 sub_ms ? "<" : "", sub_ms ? 1ULL : ms);
+}
+
+/* A CPU can enter or leave EL3 between the timeout and the query. */
+static void el3_stall_check(const struct cpumask *btp)
+{
+	struct el3_stats s;
+	unsigned int cpu;
+	int err;
+
+	for_each_cpu(cpu, btp) {
+		err = el3_query(cpu, &s);
+		switch (err) {
+		case 0:
+			break;
+		case -EOPNOTSUPP:
+			return;
+		case -EINVAL:
+			pr_alert("CPU%u: firmware rejected target MPIDR (invalid or CPU not powered on)\n",
+				 cpu);
+			continue;
+		default:
+			pr_alert("CPU%u: EL3 stats query failed: %d\n", cpu, err);
+			continue;
+		}
+
+		if (s.in_el3)
+			el3_report_residency(cpu, &s);
+		else
+			pr_alert("CPU%u: not in EL3 firmware at query time\n", cpu);
+		el3_report_completed(cpu, &s);
+	}
+}
+
+static int __init el3_stall_check_init(void)
+{
+	struct arm_smccc_res res;
+	uuid_t uuid;
+	int err;
+
+	if (arm_smccc_1_1_get_conduit() != SMCCC_CONDUIT_SMC ||
+	    arm_smccc_get_version() < ARM_SMCCC_VERSION_1_2)
+		return 0;
+
+	arm_smccc_1_1_smc(VEN_EL3_SVC_UID, &res);
+	uuid = smccc_res_to_uuid(res.a0, res.a1, res.a2, res.a3);
+	if (!uuid_equal(&uuid, &tfa_el3_uuid))
+		return 0;
+
+	arm_smccc_1_1_smc(TFA_EL3_STATS_GET_VERSION_64, &res);
+	if (res.a0 != SMCCC_RET_SUCCESS || res.a1 != TFA_EL3_STATS_VERSION)
+		return 0;
+
+	err = arm64_register_nmi_stall_check(el3_stall_check);
+	if (err) {
+		pr_warn("failed to register stall check: %d\n", err);
+		return err;
+	}
+
+	pr_info("TF-A EL3 residency statistics available\n");
+	return 0;
+}
+device_initcall(el3_stall_check_init);
-- 
2.49.0

