Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797049173;
	b=QCgZ18hh2o2FDHOlwdzlmSq9UOtqcKYHSRhGKN9zfwE8JEqC/yxXGmyJxUyLiosEVIxd
	 NajuT+fHEFoCz3/BRgcIy36W7TtfhcDWaT26+wuKcC72pcjtosvydaOHtVLxQp2Aa5saI
	 GZxVekWEyoImS5KEd6nrYXEwazEaW6W1IEe4I6HfbwEOKfdY7uO8w63h9s2sOpf7m0zh8
	 aAAntaf8llKVZwsMGKF+h4Yuda07YO7BqQq7tW7Vcbvsx62y92TurQTEGBCdm7Dil92Ao
	 NYhe4+xI6pkxkAKEWfKXNSEuOApffRhHGpSxAszHSFTPHe+EkwUCtgveAAf/a7k52Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797049173;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=oYxwB0FL7rEvIPwRjZk5FvF+BozIxqxw8j2JX4d8W5Y=;
	b=F48mqcdO0Zxh6AOLOdarlMZ2B+hg3VyE0vQHlukvwTpsUmXPTaSiOLZ961y1B+iM5czh
	 DdIsuKtRrtktrsBoe0MdNtoLJrpbizG9+DkK13KrmMJOOS4TXgjLNERq6lBZ5kmpKSmdl
	 5JSM2drcXblfzkHd/mi/2YVPvUSgyMyRB4O325VCFkB6oJid5CeRa7rAZJkKYD2xfwplp
	 K0YIRtEFfQMrfRWrDGYpNdbEjbjxae+KQoizYBlPlzFPMxIP0oqjmy9H+LtM9c8lWbDLx
	 tJizPsmoZbeWa3bl+uHRvRxPjyx0nmSJoVnwhnoqjRd6uEpi3suF40eXuA1ll13Hfzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=BWKWd3tq;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=jHUrh9Ax;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58418606A32C;
	Sat, 12 Dec 2026 04:19:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58418606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=BWKWd3tq;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=jHUrh9Ax
Date: Sat, 12 Dec 2026 04:19:29 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797049170;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=oYxwB0FL7rEvIPwRjZk5FvF+BozIxqxw8j2JX4d8W5Y=;
	b=BWKWd3tqCnSGRwa7/8lTWOheU2RVSBAQ60clw0wa5dOSbHtweJC5Jr2IqHRnjOEzgdCMDP
	RUtKdg5IOZfK6yPO8pEmn73ieeqfVCOvHZsQBobEcjnQ2iFaEU3PispOcwjkTHc3clx5uL
	WcTuZ5Tw2vP/ak0CcBq9iyAshC+sWzh+dLzzxuq2UrKPqZAF293JSRSd8zHu1u9Zehi475
	wz2+Xbj72RxY4WK0crfdMKSdZYsatg7szTc002CsYpP/mRA9IYq74ghPsCTb479r2qSPdR
	POKSIJnpVZbPMhlVzYHz+jkuZ4tITumOiqu4XPozMLloPnjh8t5O+JdFYDODFw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797049170;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=oYxwB0FL7rEvIPwRjZk5FvF+BozIxqxw8j2JX4d8W5Y=;
	b=jHUrh9AxTgks4itE7hq5C7CrLpROLSgV6bJQ2pG8Z00Yye7tt20b1J1ugvIdmIAg9tLXok
	SQ7bYpTzk2MqyuAw==
From: "tip-bot2 for Tony Luck" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: x86/cache] x86/resctrl: Apply MBM quirk during feature enumeration
Cc: Tony Luck <tony.luck@intel.com>, "Borislav Petkov (AMD)" <bp@alien8.de>,
 Reinette Chatre <reinette.chatre@intel.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261019205031.16977-5-tony.luck@intel.com>
References: <20261019205031.16977-5-tony.luck@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179704916988.3375513.5262410402895323727.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the x86/cache branch of tip:

Commit-ID:     6c3cae42dd6298756d53714f649331785674e178
Gitweb:        https://git.kernel.org/tip/6c3cae42dd6298756d53714f64933178567=
4e178
Author:        Tony Luck <tony.luck@intel.com>
AuthorDate:    Mon, 19 Oct 2026 13:50:11 -07:00
Committer:     Borislav Petkov (AMD) <bp@alien8.de>
CommitterDate: Fri, 11 Dec 2026 19:24:00 -08:00

x86/resctrl: Apply MBM quirk during feature enumeration

The Intel MBM correction factor quirk is applied during CPU model checks
that precede resctrl feature enumeration, using the RMID count from
cpuinfo_x86::x86_cache_max_rmid. It is the last reader of the resctrl fields
in struct cpuinfo_x86 now that monitoring feature enumeration is contained
within resctrl.

This lone reader prevents those fields from being removed, and applies
MBM specific setup before resctrl has established that MBM is supported.

Apply the quirk during monitoring feature enumeration in preparation
for removing the resctrl fields from struct cpuinfo_x86.

Keep the decision on whether the quirk is needed with the other model
specific tests to avoid scattering quirk handling.

No functional change intended.

  [ bp: Work in Reinette's review comments. ]

Signed-off-by: Tony Luck <tony.luck@intel.com>
Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
Reviewed-by: Reinette Chatre <reinette.chatre@intel.com>
Link: https://patch.msgid.link/20261019205031.16977-5-tony.luck@intel.com
---
 arch/x86/kernel/cpu/resctrl/core.c     |  2 +-
 arch/x86/kernel/cpu/resctrl/internal.h |  4 +--
 arch/x86/kernel/cpu/resctrl/monitor.c  | 40 +++++++++++++++----------
 3 files changed, 28 insertions(+), 18 deletions(-)

diff --git a/arch/x86/kernel/cpu/resctrl/core.c b/arch/x86/kernel/cpu/resctrl=
/core.c
index b4da197..50b7c5e 100644
--- a/arch/x86/kernel/cpu/resctrl/core.c
+++ b/arch/x86/kernel/cpu/resctrl/core.c
@@ -981,7 +981,7 @@ static __init void __check_quirks_intel(void)
 			set_rdt_options("!l3cat");
 		fallthrough;
 	case INTEL_BROADWELL_X:
-		intel_rdt_mbm_apply_quirk();
+		intel_rdt_mbm_need_quirk =3D true;
 		break;
 	}
 }
diff --git a/arch/x86/kernel/cpu/resctrl/internal.h b/arch/x86/kernel/cpu/res=
ctrl/internal.h
index 5ddf217..6594ef4 100644
--- a/arch/x86/kernel/cpu/resctrl/internal.h
+++ b/arch/x86/kernel/cpu/resctrl/internal.h
@@ -155,6 +155,8 @@ static inline struct rdt_hw_resource *resctrl_to_arch_res=
(struct rdt_resource *r
=20
 extern struct rdt_hw_resource rdt_resources_all[];
=20
+extern bool intel_rdt_mbm_need_quirk;
+
 void arch_mon_domain_online(struct rdt_resource *r, struct rdt_l3_mon_domain=
 *d);
=20
 /* CPUID.(EAX=3D10H, ECX=3DResID=3D1).EAX */
@@ -232,8 +234,6 @@ int rdt_get_l3_mon_config(struct rdt_resource *r);
=20
 bool rdt_cpu_has(int flag);
=20
-void __init intel_rdt_mbm_apply_quirk(void);
-
 void rdt_domain_reconfigure_cdp(struct rdt_resource *r);
 void resctrl_arch_mbm_cntr_assign_set_one(struct rdt_resource *r);
=20
diff --git a/arch/x86/kernel/cpu/resctrl/monitor.c b/arch/x86/kernel/cpu/resc=
trl/monitor.c
index d3841f5..b2f46aa 100644
--- a/arch/x86/kernel/cpu/resctrl/monitor.c
+++ b/arch/x86/kernel/cpu/resctrl/monitor.c
@@ -37,6 +37,8 @@ bool rdt_mon_capable;
  */
 unsigned int __ro_after_init rdt_l3_mon_scale;
=20
+bool __initdata intel_rdt_mbm_need_quirk;
+
 #define CF(cf)	((unsigned long)(1048576 * (cf) + 0.5))
=20
 static int snc_nodes_per_l3_cache =3D 1;
@@ -51,7 +53,7 @@ static int snc_nodes_per_l3_cache =3D 1;
  * 1. The threshold 0 is changed to rmid count - 1 so don't do correction
  *    for the case.
  * 2. MBM total and local correction table indexed by core counter which is
- *    equal to (x86_cache_max_rmid + 1) / 8 - 1 and is from 0 up to 27.
+ *    equal to num_rmid / 8 - 1 and is from 0 up to 27.
  * 3. The correction factor is normalized to 2^20 (1048576) so it's faster
  *    to calculate corrected value by shifting:
  *    corrected_value =3D (original_value * correction_factor) >> 20
@@ -421,6 +423,20 @@ static __init int snc_get_config(void)
 	return ret;
 }
=20
+static __init void intel_rdt_mbm_apply_quirk(u32 num_rmid)
+{
+	unsigned int cf_index;
+
+	cf_index =3D num_rmid / 8 - 1;
+	if (cf_index >=3D ARRAY_SIZE(mbm_cf_table)) {
+		pr_info("No MBM correction factor available\n");
+		return;
+	}
+
+	mbm_cf_rmidthreshold =3D mbm_cf_table[cf_index].rmidthreshold;
+	mbm_cf =3D mbm_cf_table[cf_index].cf;
+}
+
 int __init rdt_get_l3_mon_config(struct rdt_resource *r)
 {
 	struct rdt_hw_resource *hw_res =3D resctrl_to_arch_res(r);
@@ -500,25 +516,19 @@ int __init rdt_get_l3_mon_config(struct rdt_resource *r)
 		hw_res->mbm_cntr_assign_enabled =3D true;
 	}
=20
+	/*
+	 * This quirk only applies to Intel Skylake and Broadwell
+	 * CPUs. These do not support MSR_RMID_SNC_CONFIG. Pass the
+	 * raw number of RMIDs enumerated by CPUID(0xF,0x1).ECX.
+	 */
+	if (intel_rdt_mbm_need_quirk)
+		intel_rdt_mbm_apply_quirk(num_rmid);
+
 	r->mon_capable =3D true;
=20
 	return 0;
 }
=20
-void __init intel_rdt_mbm_apply_quirk(void)
-{
-	int cf_index;
-
-	cf_index =3D (boot_cpu_data.x86_cache_max_rmid + 1) / 8 - 1;
-	if (cf_index >=3D ARRAY_SIZE(mbm_cf_table)) {
-		pr_info("No MBM correction factor available\n");
-		return;
-	}
-
-	mbm_cf_rmidthreshold =3D mbm_cf_table[cf_index].rmidthreshold;
-	mbm_cf =3D mbm_cf_table[cf_index].cf;
-}
-
 static void resctrl_abmc_set_one_amd(void *arg)
 {
 	bool *enable =3D arg;
