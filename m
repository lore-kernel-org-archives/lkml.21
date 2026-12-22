Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797910190;
	b=m68O+SC4zA3bBLW2TjxYNDjagpMIZicZYnGlGY0/oPz5ic9O1APpi5TWKAOcZ5FF1BUv
	 Kzqe+rtf8F7qCT736S85NpuVSZzP9gHZBgPd1yVfcJAzRG9uo29IpVMEsZqXa8kST1gsM
	 xg/g8Ujg+gRz1Okf1UR9rjNIDiD2J5xzqw60iHojRviprMjHjSvv46Mu4Rp46gIxcIilr
	 rzB515eCkg81RblEMa/VZ/XgWdshgkQ8dRym8yuyaMCwAeTFuFR3RvcqPjH4SngqLedTQ
	 ++mhPk4owfNyMz9mu2y/jNb5oLhgXDxLZSrqLdqW44jGi4BOQO2qSGLg+mWjPraRVkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797910190;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=z7gvnNks3OSpyI0YID+Ppf8EGUGjXi9ebJ24LHeaRtQ=;
	b=Z9koiQ8hleEBAHQaotu8buhGKPL4DJ1fJZxgPLYexsG3fSx+20a2uLZJINtSe5idYMcH
	 1bF5FzptVcttPtUSbH1SjGKCr+Mwj47izfqPyqjLEPuDqP4N3luKT4RZhflS3p2X6bmFw
	 jkGqJ3q1DZkpYD5k1SB8rXwAFlfSEfehPyI7ComkI/UoeWPiN11MchKBypLkYh591Qgnl
	 AR3e9AZZgeCNqAWOyN9LumHXci0wlOFv8dTmjkq2HIWGIJh0+Xz2MY4Sg7CTs5TCoEd9B
	 CAOTu+5DH6JTGr7GKPs3XYy6OZE/tRgwJZIY/z66kGkwzf+415MJbY7JXsJkjvPdukA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b="CAiKP/pl";
	arc=none smtp.remote-ip=113.46.200.225
Received: from canpmsgout10.his.huawei.com (canpmsgout10.his.huawei.com [113.46.200.225])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10A9D606A333;
	Tue, 22 Dec 2026 03:29:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10A9D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=CAiKP/pl
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=z7gvnNks3OSpyI0YID+Ppf8EGUGjXi9ebJ24LHeaRtQ=;
	b=CAiKP/plqjjW9uMl3SODc75pkxv3IY4ORPVS21moRoIhzovA0agd6rciPyq0RTVaBCNrfTD25
	HzcOp0uTKqBqJdXbSXkKNnblmp2KeAkaAMX48xI64DH98BXk8+toSln5zk+WLZW5Yqb6ZAIdlFK
	1VclHrWrpATAWfu2ORc86eE=
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jtgYw2Tjlz1K98x;
	Tue, 22 Dec 2026 11:28:04 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 375D440563;
	Tue, 22 Dec 2026 11:29:40 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 22 Dec
 2026 11:29:38 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <babu.moger@amd.com>, <catalin.marinas@arm.com>, <will@kernel.org>,
	<mark.rutland@arm.com>, <james.morse@arm.com>, <ben.horgan@arm.com>,
	<reinette.chatre@intel.com>, <fenghuay@nvidia.com>, <jic23@kernel.org>,
	<tan.shaopeng@jp.fujitsu.com>, <gshan@redhat.com>,
	<linux-arm-kernel@lists.infradead.org>
CC: <Dave.Martin@arm.com>, <arnd@arndb.de>, <ashish.kalra@amd.com>,
	<binbin.wu@linux.intel.com>, <bp@alien8.de>, <corbet@lwn.net>,
	<dapeng1.mi@linux.intel.com>, <darwi@linutronix.de>,
	<dave.hansen@linux.intel.com>, <elver@google.com>, <enelsonmoore@gmail.com>,
	<eranian@google.com>, <ewanhai-oc@zhaoxin.com>, <fustini@kernel.org>,
	<hpa@zytor.com>, <kim.phillips@amd.com>, <kmehltretter@gmail.com>,
	<linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<luiz.capitulino@linux.dev>, <mingo@redhat.com>, <nikunj@amd.com>,
	<peternewman@google.com>, <peterz@infradead.org>,
	<prathyushi.nangia@amd.com>, <prsampat@amd.com>, <rdunlap@infradead.org>,
	<ricardo.neri-calderon@linux.intel.com>, <rppt@kernel.org>,
	<seanjc@google.com>, <skhan@linuxfoundation.org>, <superm1@kernel.org>,
	<tglx@kernel.org>, <thomas.lendacky@amd.com>, <tony.luck@intel.com>,
	<x86@kernel.org>, <ruanjinjie@huawei.com>
Subject: [PATCH 2/2] arm_mpam: Implement the resctrl kernel mode via MPAM1_EL1
Date: Tue, 22 Dec 2026 11:29:41 +0800
Message-ID: <20261222032941.1852316-3-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222032941.1852316-1-ruanjinjie@huawei.com>
References: <cover.1797449633.git.babu.moger@amd.com>
 <20261222032941.1852316-1-ruanjinjie@huawei.com>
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
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemk200008.china.huawei.com (7.202.194.74)

The resctrl kernel mode RESCTRL_GLOBAL_ENABLE_PER_CPU lets kernel work
use the CLOSID and/or RMID of a backing resource group, per CPU. On x86
this is PLZA, programmed through MSR_AMD64_PQR_PLZA_ASSOC. The arm64
side only received the empty arch hook stub, so the mode was never
advertised on MPAM systems.

MPAM already labels kernel and user requests through different
registers: MPAM1_EL1 supplies the PARTID and PMG for execution at EL1
while MPAM0_EL1 supplies them for EL0, so per-field control of MPAM1_EL1
is enough to implement the mode.

Add a per-CPU kernel value and field mask. The context switch, the
cpu_pm restore path and CPU bringup all write MPAM1_EL1 through the
same merge helper, so a masked field comes from the kernel value and
the rest follow the user task; a zero mask is inherit_user, as before.

resctrl_arch_configure_kmode_global() derives the PARTID from the
CLOSID and the PMG from the RMID of the backing group, honouring the
CDP remapping, applies the mask on the given CPUs, and follows the
x86 rule of programming the same closid and rmid even when disabling.
CPUs coming online clear the override first, which also covers state
left by an earlier kernel or by a mode deactivated while the CPU was
offline; resctrl_online_cpu() re-enables the mode when it is active.
Register the mode when the driver finds allocation or monitoring
support.

An MPAM monitor filters on the PARTID and the PMG together, unlike the
global RMID namespace of the other resctrl architectures, so kernel
work only counts towards the monitors of the backing group when both
the CLOSID and the RMID are assigned to the kernel.

Tested on Kunpeng HIP12 and QEMU with the MPAM model: info/kernel_mode
activation with a CTRL_MON group, kmode_cpus scoping, offline/online
rejoining the association, deactivation and rejected writes, with the
per-CPU MPAM1_EL1 PARTID/PMG sampled at every step while MPAM0_EL1 kept
the user task's values.

This patch is rebased on below plza patch set.
    https://lore.kernel.org/all/cover.1797449633.git.babu.moger@amd.com/

Link: https://lore.kernel.org/all/145b3c09-ff33-4fd7-935a-fa4f4c3c07b2@huawei.com/
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 arch/arm64/include/asm/mpam.h  | 42 ++++++++++++++++++++++++++++++-
 arch/arm64/kernel/mpam.c       |  4 ++-
 drivers/resctrl/mpam_resctrl.c | 45 ++++++++++++++++++++++++++++++++++
 3 files changed, 89 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/include/asm/mpam.h b/arch/arm64/include/asm/mpam.h
index 70d396e7b6da..ccd38cad74a1 100644
--- a/arch/arm64/include/asm/mpam.h
+++ b/arch/arm64/include/asm/mpam.h
@@ -15,6 +15,8 @@
 DECLARE_STATIC_KEY_FALSE(mpam_enabled);
 DECLARE_PER_CPU(u64, arm64_mpam_default);
 DECLARE_PER_CPU(u64, arm64_mpam_current);
+DECLARE_PER_CPU(u64, arm64_mpam_kernel);
+DECLARE_PER_CPU(u64, arm64_mpam_kernel_mask);
 
 /*
  * The value of the MPAM0_EL1 sysreg when a task is in resctrl's default group.
@@ -63,6 +65,44 @@ static inline void mpam_set_task_partid_pmg(struct task_struct *tsk,
 	WRITE_ONCE(task_thread_info(tsk)->mpam_partid_pmg, regval);
 }
 
+#define MPAM_KERNEL_PARTID	(MPAM1_EL1_PARTID_D | MPAM1_EL1_PARTID_I)
+#define MPAM_KERNEL_PMG		(MPAM1_EL1_PMG_D | MPAM1_EL1_PMG_I)
+
+/*
+ * MPAM1_EL1 labels the requests made at EL1 and MPAM0_EL1 those made at
+ * EL0. A zero mask makes EL1 use the same PARTID and PMG as EL0.
+ */
+static inline u64 mpam_get_el1_regval(int cpu, u64 regval)
+{
+	u64 mask = READ_ONCE(per_cpu(arm64_mpam_kernel_mask, cpu));
+
+	if (!mask) {
+		regval |= MPAM1_EL1_MPAMEN;
+		return regval;
+	}
+
+	regval = (regval & ~mask) |
+		 (READ_ONCE(per_cpu(arm64_mpam_kernel, cpu)) & mask);
+
+	return regval | MPAM1_EL1_MPAMEN;
+}
+
+/*
+ * Set the fields of MPAM1_EL1 selected by the mask from the kernel value,
+ * keeping the task's values in the other fields.
+ */
+static inline void mpam_set_cpu_kernel(u64 regval, u64 mask)
+{
+	int cpu = smp_processor_id();
+
+	WRITE_ONCE(per_cpu(arm64_mpam_kernel, cpu), regval);
+	WRITE_ONCE(per_cpu(arm64_mpam_kernel_mask, cpu), mask);
+
+	regval = READ_ONCE(per_cpu(arm64_mpam_current, cpu));
+	write_sysreg_s(mpam_get_el1_regval(cpu, regval), SYS_MPAM1_EL1);
+	isb();
+}
+
 static inline void mpam_thread_switch(struct task_struct *tsk)
 {
 	u64 oldregval;
@@ -79,7 +119,7 @@ static inline void mpam_thread_switch(struct task_struct *tsk)
 	if (oldregval == regval)
 		return;
 
-	write_sysreg_s(regval | MPAM1_EL1_MPAMEN, SYS_MPAM1_EL1);
+	write_sysreg_s(mpam_get_el1_regval(cpu, regval), SYS_MPAM1_EL1);
 	if (system_supports_sme())
 		write_sysreg_s(regval & (MPAMSM_EL1_PARTID_D | MPAMSM_EL1_PMG_D), SYS_MPAMSM_EL1);
 	isb();
diff --git a/arch/arm64/kernel/mpam.c b/arch/arm64/kernel/mpam.c
index 3a490de4fa12..36ede6428837 100644
--- a/arch/arm64/kernel/mpam.c
+++ b/arch/arm64/kernel/mpam.c
@@ -11,6 +11,8 @@
 DEFINE_STATIC_KEY_FALSE(mpam_enabled);
 DEFINE_PER_CPU(u64, arm64_mpam_default);
 DEFINE_PER_CPU(u64, arm64_mpam_current);
+DEFINE_PER_CPU(u64, arm64_mpam_kernel);
+DEFINE_PER_CPU(u64, arm64_mpam_kernel_mask);
 
 u64 arm64_mpam_global_default;
 
@@ -27,7 +29,7 @@ static int mpam_pm_notifier(struct notifier_block *self,
 		 * value has changed under our feet.
 		 */
 		regval = READ_ONCE(per_cpu(arm64_mpam_current, cpu));
-		write_sysreg_s(regval | MPAM1_EL1_MPAMEN, SYS_MPAM1_EL1);
+		write_sysreg_s(mpam_get_el1_regval(cpu, regval), SYS_MPAM1_EL1);
 		if (system_supports_sme()) {
 			write_sysreg_s(regval & (MPAMSM_EL1_PARTID_D | MPAMSM_EL1_PMG_D),
 				       SYS_MPAMSM_EL1);
diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index 572cb5f08fd8..7de76e31aea0 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -156,11 +156,46 @@ bool resctrl_arch_get_io_alloc_enabled(struct rdt_resource *r)
 	return false;
 }
 
+struct mpam_kmode_cfg {
+	u64 regval;
+	u64 mask;
+};
+
+static void mpam_resctrl_kmode_set_one(void *arg)
+{
+	struct mpam_kmode_cfg *cfg = arg;
+
+	mpam_set_cpu_kernel(cfg->regval, cfg->mask);
+}
+
+/*
+ * The kernel mode is a per-CPU value for the fields of MPAM1_EL1: the
+ * CLOSID maps to the PARTID fields and the RMID to the PMG fields, each
+ * taken from the backing group only when it is assigned to the kernel.
+ * Unlike the RMIDs of the other resctrl architectures, an MPAM monitor
+ * filters on the PARTID and the PMG together, so kernel work counts
+ * towards the monitors of the backing group only when both the CLOSID
+ * and the RMID are assigned.
+ */
 void resctrl_arch_configure_kmode_global(const struct cpumask *cpu_mask,
 					 u32 closid, bool assign_ctrl,
 					 u32 rmid, bool assign_mon,
 					 bool enable)
 {
+	struct mpam_kmode_cfg cfg = { 0 };
+	u32 partid_d, partid_i;
+
+	WARN_ON_ONCE(closid > U16_MAX);
+	WARN_ON_ONCE(rmid > U8_MAX);
+
+	mpam_resctrl_closid_to_partids(closid, &partid_d, &partid_i);
+	cfg.regval = __mpam_regval(partid_d, partid_i, rmid, rmid);
+	if (enable && assign_ctrl)
+		cfg.mask |= MPAM_KERNEL_PARTID;
+	if (enable && assign_mon)
+		cfg.mask |= MPAM_KERNEL_PMG;
+
+	on_each_cpu_mask(cpu_mask, mpam_resctrl_kmode_set_one, &cfg, 1);
 }
 
 void resctrl_arch_pre_mount(void)
@@ -1786,6 +1821,14 @@ int mpam_resctrl_online_cpu(unsigned int cpu)
 	struct mpam_resctrl_res *res;
 	enum resctrl_res_level rid;
 
+	/*
+	 * The CPU may come online with the kernel mode override of an
+	 * earlier use of the mode, for example one deactivated while the
+	 * CPU was offline, or left by a previous kernel. Clear it here:
+	 * resctrl_online_cpu() re-enables the mode when it is active.
+	 */
+	mpam_set_cpu_kernel(0, 0);
+
 	guard(mutex)(&domain_list_lock);
 	for_each_mpam_resctrl_control(res, rid) {
 		struct mpam_resctrl_dom *dom;
@@ -1918,6 +1961,8 @@ int mpam_resctrl_setup(void)
 		return -EOPNOTSUPP;
 	}
 
+	resctrl_set_kmode_support(RESCTRL_GLOBAL_ENABLE_PER_CPU);
+
 	err = resctrl_init();
 	if (err)
 		return err;
-- 
2.34.1

