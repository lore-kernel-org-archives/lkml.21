Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797049173;
	b=SBiZl1EwOzjECcAkiGR8cV3qlWbiK/7ASUGtrmqOxLApTgbeweXPz8N1qd+PLnnL4HVa
	 34Fd0EdB8dc1uy65/VyoDpKFRxh5HGYd2aSZYqWLX3bwaQtTyH2A5jk1XFkoNWTOSDkSM
	 nl3MbhqiXFds7O6pjAdQl2dyrYfoS1FBXolIf+HK1fqKvi8ZsIEL7vd5udf/0xOq1CBb3
	 eszMliDhga7WpbdYZzP9GkjgUt1HItxgI5ui5I0/lddwGLdxDFjo5xOc8agLsdfVGjBWl
	 gl+DJtknk+YbeabP471JQOMzPED1Q2VE9F3O+/x4uq6O5bc7+3IzKFd4xuXEejVT7Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797049173;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=K+Qxfl/eprGEQ30GC/ZqX3Wbs+jxgt8eRb4NQ6v4Ccs=;
	b=XLH8cP+q5ISmUijHtyUHgFVIkF5dNtD12OEu43zesBEsVJxSTI7A/J6jqTl4lmLtKI4v
	 HoqvHR7Vo/N1urf6OAa1c6prAkJhVWjGVvG+xywpqkbVZjTouRNXP+lbqll7Nv8MzNg1J
	 KlNHERbStZlAp6WyCtrfMmR5Chxa404tyAD6M6vEHhAN73uQ/7vnjW2di/lb3CrjhPtwW
	 Ave70O4sg+6zEN8xL1lUYtkrnw1kqbWkqR3DaEwHTBa5A3aZxq8F/xsWP64YLuf782RW8
	 FzCcD3QIsHttesMcemsrSybMxiJvhZRNvmN5eZuFiMKPXauNfwJ2CxgW5E1CRTthqkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=MndZnWuh;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=+ATErzui;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 576DC606A329;
	Sat, 12 Dec 2026 04:19:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 576DC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=MndZnWuh;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=+ATErzui
Date: Sat, 12 Dec 2026 04:19:30 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797049170;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=K+Qxfl/eprGEQ30GC/ZqX3Wbs+jxgt8eRb4NQ6v4Ccs=;
	b=MndZnWuh57HzWOGW3BB4NQuDuWA64xsYKSZRt8WuteF4nrp9ZNR6rdhMn2ffoPIONScpKb
	WmSNrVEt+IJyU2kqAciwQSrTUwx9ZNZOuoR1rcsE2LtJOX9PdStlEba4DpuHrvB/arNqnV
	LqUnqxksrGPBq7VtZQvll2Nbo18S4Rf0EhbvTbysZObpYaEVMLHku6duTO4CH6HSsc9IeH
	TqQ889wiUnaU5eONu9av9MIR9Jl0qSPpHRWOzMjCmPFI8vDmZ+GUXF9Gy/eoiJ4H64GJl3
	MlVyNyYC9Gtbi8IlPgnVjZLRQ3WRjdEToy8KBez0N/SUWORU0KIVEmcYd0NMTw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797049170;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=K+Qxfl/eprGEQ30GC/ZqX3Wbs+jxgt8eRb4NQ6v4Ccs=;
	b=+ATErzuiV8e5SQD9L1hB5Fkl70oWv8XH8OSfycycohRis4iv0RHaf/iNCoE7Y/fSjraa9i
	itr+ROCqwo8UTAAg==
From: "tip-bot2 for Tony Luck" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: x86/cache] x86/resctrl: Centralize monitoring feature enumeration
Cc: Tony Luck <tony.luck@intel.com>, "Borislav Petkov (AMD)" <bp@alien8.de>,
 Reinette Chatre <reinette.chatre@intel.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261019205031.16977-4-tony.luck@intel.com>
References: <20261019205031.16977-4-tony.luck@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179704917004.3375513.9149824958334540860.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the x86/cache branch of tip:

Commit-ID:     de912b49535ce05535e3506bc037de3a5a7ec29a
Gitweb:        https://git.kernel.org/tip/de912b49535ce05535e3506bc037de3a5a7=
ec29a
Author:        Tony Luck <tony.luck@intel.com>
AuthorDate:    Mon, 19 Oct 2026 13:50:10 -07:00
Committer:     Borislav Petkov (AMD) <bp@alien8.de>
CommitterDate: Fri, 11 Dec 2026 19:15:04 -08:00

x86/resctrl: Centralize monitoring feature enumeration

The original "perf" implementation of Intel Cache QoS Monitoring (CQM)
put parameters from CPUID into fields of the cpuinfo_x86 structure. The
perf implementation was reverted and replaced by resctrl. The enumerated
parameters remained in the boot_cpu_data structure.

resctrl is the only consumer of these values, yet it depends on generic
x86 CPU setup to enumerate them.

Centralize all L3 monitoring enumeration within resctrl in preparation for
removal of resctrl fields from struct cpuinfo_x86. The Intel MBM correction
factor quirk remains the only reader of the cached values.

Signed-off-by: Tony Luck <tony.luck@intel.com>
Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
Reviewed-by: Reinette Chatre <reinette.chatre@intel.com>
Link: https://patch.msgid.link/20261019205031.16977-4-tony.luck@intel.com
---
 arch/x86/include/asm/resctrl.h        |  9 +++----
 arch/x86/kernel/cpu/resctrl/monitor.c | 32 +++++++++++++++++++++++---
 2 files changed, 33 insertions(+), 8 deletions(-)

diff --git a/arch/x86/include/asm/resctrl.h b/arch/x86/include/asm/resctrl.h
index 8f6edcd..c9f9db9 100644
--- a/arch/x86/include/asm/resctrl.h
+++ b/arch/x86/include/asm/resctrl.h
@@ -44,6 +44,7 @@ DECLARE_PER_CPU(struct resctrl_pqr_state, pqr_state);
=20
 extern bool rdt_alloc_capable;
 extern bool rdt_mon_capable;
+extern unsigned int rdt_l3_mon_scale;
=20
 DECLARE_STATIC_KEY_FALSE(rdt_enable_key);
 DECLARE_STATIC_KEY_FALSE(rdt_alloc_enable_key);
@@ -132,11 +133,9 @@ static inline void __resctrl_sched_in(struct task_struct=
 *tsk)
=20
 static inline unsigned int resctrl_arch_round_mon_val(unsigned int val)
 {
-	unsigned int scale =3D boot_cpu_data.x86_cache_occ_scale;
-
-	/* h/w works in units of "boot_cpu_data.x86_cache_occ_scale" */
-	val /=3D scale;
-	return val * scale;
+	/* Round down to nearest h/w monitoring unit */
+	val /=3D rdt_l3_mon_scale;
+	return val * rdt_l3_mon_scale;
 }
=20
 static inline void resctrl_arch_set_cpu_default_closid_rmid(int cpu, u32 clo=
sid,
diff --git a/arch/x86/kernel/cpu/resctrl/monitor.c b/arch/x86/kernel/cpu/resc=
trl/monitor.c
index cd09bdf..d3841f5 100644
--- a/arch/x86/kernel/cpu/resctrl/monitor.c
+++ b/arch/x86/kernel/cpu/resctrl/monitor.c
@@ -32,6 +32,11 @@
  */
 bool rdt_mon_capable;
=20
+/*
+ * Scale factor to convert L3 monitor events to bytes.
+ */
+unsigned int __ro_after_init rdt_l3_mon_scale;
+
 #define CF(cf)	((unsigned long)(1048576 * (cf) + 0.5))
=20
 static int snc_nodes_per_l3_cache =3D 1;
@@ -418,16 +423,37 @@ static __init int snc_get_config(void)
=20
 int __init rdt_get_l3_mon_config(struct rdt_resource *r)
 {
-	unsigned int mbm_offset =3D boot_cpu_data.x86_cache_mbm_width_offset;
 	struct rdt_hw_resource *hw_res =3D resctrl_to_arch_res(r);
+	unsigned int mbm_offset;
 	unsigned int threshold;
 	u32 eax, ebx, ecx, edx;
+	u32 num_rmid;
+
+	/* Resource monitoring leaf is 0xf. L3 monitoring details in subleaf 1 */
+	cpuid_count(0xf, 1, &eax, &ebx, &ecx, &edx);
+	mbm_offset =3D eax & GENMASK(7, 0);
+	rdt_l3_mon_scale =3D ebx;
+	num_rmid =3D ecx + 1;
+
+	if (!mbm_offset) {
+		switch (boot_cpu_data.x86_vendor) {
+		case X86_VENDOR_AMD:
+			mbm_offset =3D MBM_CNTR_WIDTH_OFFSET_AMD;
+			break;
+		case X86_VENDOR_HYGON:
+			mbm_offset =3D MBM_CNTR_WIDTH_OFFSET_HYGON;
+			break;
+		default:
+			/* Leave mbm_offset as 0 */
+			break;
+		}
+	}
=20
 	snc_nodes_per_l3_cache =3D snc_get_config();
=20
 	resctrl_rmid_realloc_limit =3D boot_cpu_data.x86_cache_size * 1024;
-	hw_res->mon_scale =3D boot_cpu_data.x86_cache_occ_scale / snc_nodes_per_l3_=
cache;
-	r->mon.num_rmid =3D (boot_cpu_data.x86_cache_max_rmid + 1) / snc_nodes_per_=
l3_cache;
+	hw_res->mon_scale =3D rdt_l3_mon_scale / snc_nodes_per_l3_cache;
+	r->mon.num_rmid =3D num_rmid / snc_nodes_per_l3_cache;
 	hw_res->mbm_width =3D MBM_CNTR_WIDTH_BASE;
=20
 	if (mbm_offset > 0 && mbm_offset <=3D MBM_CNTR_WIDTH_OFFSET_MAX)
