Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797049173;
	b=P//QgItpfR4ttG+Zt7AlFERVbnj0HqDn/PcsfmRx0zUgtGL44aOxfpQV4hIKve3fjI3j
	 ZTLFPZ8+4TMcZcRxW0rXYrmzWetpSD5N4SN134PITVCzGLCddPw6t58RYSDZarYQE6HP+
	 ksur+XTtpAwfTieJvB7zAyQ8CcIXgZNrKtf/gp31iDNi0UFP5+Uh19FWwWWurEAM2ZGPd
	 A/jsQ53cCiaEsGPZmvxWOcQ7/5qHmDcVaXprPvYYefjVYmJy9cWRBp1x+oLhSktvFn6T/
	 UaYIWvi8SCy2t67knkcsJ9o5IjlBoBmsICTyKAuEa0morIGA0T5TvW6+JhDtzQDvUFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797049173;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=AKqtH1osgfmeOw3bPPsx78ghIDc1obuFeL2V4QT1FX4=;
	b=rr9uzyDkyU/agePTQpu7kuKddgjmHCxqvM+vBuVt7vCULpV/3I93jJQbx4DXci86yxkA
	 a2PjDbfISL0jgp9G+uGkusAz8EmXwzpg1T0wEaPGI4WdPl1629rY3pM/phUIy7muU8YG6
	 +cd1bBVG2qKN5nALkroRWuq+5b5Hi3jEa0vnVdhIKQOy1+40RT3qkL9ET6r0ADaBAlteC
	 KpR2Sybym6dl5oA4ZdpBiOzh6+nf3II6VP5BvZokJOWqGPTC/6m8XWYLLby/AsHtiDd+p
	 +b3ckC3cuMzu9os/5PhQ3C4XW1qRS5J3xD/buu6gyMI4WP7p5P7NXZtEqg3v3zzw8ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=dOF8nt28;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="JshvVO/Q";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57638606A31A;
	Sat, 12 Dec 2026 04:19:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57638606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=dOF8nt28;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=JshvVO/Q
Date: Sat, 12 Dec 2026 04:19:29 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797049170;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=AKqtH1osgfmeOw3bPPsx78ghIDc1obuFeL2V4QT1FX4=;
	b=dOF8nt283WgbiOyQXbROKboJT6oFgUSF8qU+KiIE0rmSeqzw+HhxG7awhOIqLNzy7mpBSF
	cnrAv+SQ7RAXhdrADNQDU23u82gSLJ6mCNCpELFp5aIeGDwoLU9g2Un87D7IfTF1sqEIWz
	GGUCwyA9qcH9Jp5Bd1DwV7w/Z+qtWxw4QZ3SNWBBjZxkTGFt6TkE9wHuhU0uJ+C0H656Jt
	TwK0SKSetwFUFTaMe+ko0HQvFDfTdNRHLJbOF23w3fUI25QL+H5tW6bUtW5nwGxMgC7uk2
	Ff+wojNRgAPCyW6AFq/jwyAwpMCV8nalBscdERbWYH9a8+TTQCb7pQelI8fjsQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797049170;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=AKqtH1osgfmeOw3bPPsx78ghIDc1obuFeL2V4QT1FX4=;
	b=JshvVO/QccrHttAMCUgvcGxVhNJQyTXGS2WnV7r+eIzpD6+D66QnhtR0UO60Yr1HBNVJaw
	8iV3UhSHukHgjcBQ==
From: "tip-bot2 for Tony Luck" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: x86/cache] x86/resctrl: Delete resctrl_cpu_detect()
Cc: Tony Luck <tony.luck@intel.com>, "Borislav Petkov (AMD)" <bp@alien8.de>,
 Reinette Chatre <reinette.chatre@intel.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261019205031.16977-6-tony.luck@intel.com>
References: <20261019205031.16977-6-tony.luck@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179704916968.3375513.11175437915468997534.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the x86/cache branch of tip:

Commit-ID:     be0954c007cb729c66922ca313d6a8f51a55b070
Gitweb:        https://git.kernel.org/tip/be0954c007cb729c66922ca313d6a8f51a5=
5b070
Author:        Tony Luck <tony.luck@intel.com>
AuthorDate:    Mon, 19 Oct 2026 13:50:12 -07:00
Committer:     Borislav Petkov (AMD) <bp@alien8.de>
CommitterDate: Fri, 11 Dec 2026 19:47:05 -08:00

x86/resctrl: Delete resctrl_cpu_detect()

resctrl now enumerates its monitoring properties itself, leaving the resctrl
fields in cpuinfo_x86 without any consumers. These resctrl specific fields
are populated from the vendor CPU identification paths, unnecessarily placing
resctrl details in generic x86 CPU setup.

Delete the unused fields together with the code that populates them, removing
resctrl from early CPU identification.

Signed-off-by: Tony Luck <tony.luck@intel.com>
Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
Reviewed-by: Reinette Chatre <reinette.chatre@intel.com>
Acked-by: Borislav Petkov (AMD) <bp@alien8.de>
Link: https://patch.msgid.link/20261019205031.16977-6-tony.luck@intel.com
---
 arch/x86/include/asm/processor.h   |  4 +---
 arch/x86/include/asm/resctrl.h     |  3 +--
 arch/x86/kernel/cpu/amd.c          |  3 +--
 arch/x86/kernel/cpu/hygon.c        |  3 +--
 arch/x86/kernel/cpu/intel.c        |  7 +-----
 arch/x86/kernel/cpu/resctrl/core.c | 42 +-----------------------------
 6 files changed, 62 deletions(-)

diff --git a/arch/x86/include/asm/processor.h b/arch/x86/include/asm/processo=
r.h
index 77488ff..ba2e8b7 100644
--- a/arch/x86/include/asm/processor.h
+++ b/arch/x86/include/asm/processor.h
@@ -185,10 +185,6 @@ struct cpuinfo_x86 {
 	/* in KB - valid for CPUS which support this call: */
 	unsigned int		x86_cache_size;
 	int			x86_cache_alignment;	/* In bytes */
-	/* Cache QoS architectural values, valid only on the BSP: */
-	int			x86_cache_max_rmid;	/* max index */
-	int			x86_cache_occ_scale;	/* scale to bytes */
-	int			x86_cache_mbm_width_offset;
 	int			x86_power;
 	unsigned long		loops_per_jiffy;
 	/* protected processor identification number */
diff --git a/arch/x86/include/asm/resctrl.h b/arch/x86/include/asm/resctrl.h
index c9f9db9..2031b30 100644
--- a/arch/x86/include/asm/resctrl.h
+++ b/arch/x86/include/asm/resctrl.h
@@ -193,12 +193,9 @@ static inline void resctrl_arch_mon_ctx_free(struct rdt_=
resource *r,
 					     enum resctrl_event_id evtid,
 					     void *ctx) { }
=20
-void resctrl_cpu_detect(struct cpuinfo_x86 *c);
-
 #else
=20
 static inline void resctrl_arch_sched_in(struct task_struct *tsk) {}
-static inline void resctrl_cpu_detect(struct cpuinfo_x86 *c) {}
=20
 #endif /* CONFIG_X86_CPU_RESCTRL */
=20
diff --git a/arch/x86/kernel/cpu/amd.c b/arch/x86/kernel/cpu/amd.c
index 3972966..fd1ec2c 100644
--- a/arch/x86/kernel/cpu/amd.c
+++ b/arch/x86/kernel/cpu/amd.c
@@ -23,7 +23,6 @@
 #include <asm/pci-direct.h>
 #include <asm/delay.h>
 #include <asm/debugreg.h>
-#include <asm/resctrl.h>
 #include <asm/msr.h>
 #include <asm/sev.h>
=20
@@ -475,8 +474,6 @@ static void bsp_init_amd(struct cpuinfo_x86 *c)
 		}
 	}
=20
-	resctrl_cpu_detect(c);
-
 	/* Figure out Zen generations: */
 	switch (c->x86) {
 	case 0x17:
diff --git a/arch/x86/kernel/cpu/hygon.c b/arch/x86/kernel/cpu/hygon.c
index ec51c2b..0f22633 100644
--- a/arch/x86/kernel/cpu/hygon.c
+++ b/arch/x86/kernel/cpu/hygon.c
@@ -17,7 +17,6 @@
 #include <asm/spec-ctrl.h>
 #include <asm/delay.h>
 #include <asm/msr.h>
-#include <asm/resctrl.h>
=20
 #include "cpu.h"
=20
@@ -119,8 +118,6 @@ static void bsp_init_hygon(struct cpuinfo_x86 *c)
 			x86_amd_ls_cfg_ssbd_mask =3D 1ULL << 10;
 		}
 	}
-
-	resctrl_cpu_detect(c);
 }
=20
 static void early_init_hygon(struct cpuinfo_x86 *c)
diff --git a/arch/x86/kernel/cpu/intel.c b/arch/x86/kernel/cpu/intel.c
index 4297ceb..2f09710 100644
--- a/arch/x86/kernel/cpu/intel.c
+++ b/arch/x86/kernel/cpu/intel.c
@@ -22,7 +22,6 @@
 #include <asm/microcode.h>
 #include <asm/msr.h>
 #include <asm/numa.h>
-#include <asm/resctrl.h>
 #include <asm/thermal.h>
 #include <asm/uaccess.h>
=20
@@ -371,11 +370,6 @@ static void early_init_intel(struct cpuinfo_x86 *c)
 		detect_tme_early(c);
 }
=20
-static void bsp_init_intel(struct cpuinfo_x86 *c)
-{
-	resctrl_cpu_detect(c);
-}
-
 #ifdef CONFIG_X86_32
 /*
  *	Early probe support logic for ppro memory erratum #50
@@ -804,7 +798,6 @@ static const struct cpu_dev intel_cpu_dev =3D {
 #endif
 	.c_detect_tlb	=3D intel_detect_tlb,
 	.c_early_init   =3D early_init_intel,
-	.c_bsp_init	=3D bsp_init_intel,
 	.c_init		=3D init_intel,
 	.c_x86_vendor	=3D X86_VENDOR_INTEL,
 };
diff --git a/arch/x86/kernel/cpu/resctrl/core.c b/arch/x86/kernel/cpu/resctrl=
/core.c
index 50b7c5e..bd6c870 100644
--- a/arch/x86/kernel/cpu/resctrl/core.c
+++ b/arch/x86/kernel/cpu/resctrl/core.c
@@ -1053,48 +1053,6 @@ static __init void rdt_init_res_defs(void)
=20
 static enum cpuhp_state rdt_online;
=20
-/* Runs once on the BSP during boot. */
-void resctrl_cpu_detect(struct cpuinfo_x86 *c)
-{
-	if (!cpu_has(c, X86_FEATURE_CQM_LLC) && !cpu_has(c, X86_FEATURE_ABMC)) {
-		c->x86_cache_max_rmid  =3D -1;
-		c->x86_cache_occ_scale =3D -1;
-		c->x86_cache_mbm_width_offset =3D -1;
-		return;
-	}
-
-	/* will be overridden if occupancy monitoring exists */
-	c->x86_cache_max_rmid =3D cpuid_ebx(0xf);
-
-	if (cpu_has(c, X86_FEATURE_CQM_OCCUP_LLC) ||
-	    cpu_has(c, X86_FEATURE_CQM_MBM_TOTAL) ||
-	    cpu_has(c, X86_FEATURE_CQM_MBM_LOCAL) ||
-	    cpu_has(c, X86_FEATURE_ABMC)) {
-		u32 eax, ebx, ecx, edx;
-
-		/* QoS sub-leaf, EAX=3D0Fh, ECX=3D1 */
-		cpuid_count(0xf, 1, &eax, &ebx, &ecx, &edx);
-
-		c->x86_cache_max_rmid  =3D ecx;
-		c->x86_cache_occ_scale =3D ebx;
-		c->x86_cache_mbm_width_offset =3D eax & 0xff;
-
-		if (!c->x86_cache_mbm_width_offset) {
-			switch (c->x86_vendor) {
-			case X86_VENDOR_AMD:
-				c->x86_cache_mbm_width_offset =3D MBM_CNTR_WIDTH_OFFSET_AMD;
-				break;
-			case X86_VENDOR_HYGON:
-				c->x86_cache_mbm_width_offset =3D MBM_CNTR_WIDTH_OFFSET_HYGON;
-				break;
-			default:
-				/* Leave c->x86_cache_mbm_width_offset as 0 */
-				break;
-			}
-		}
-	}
-}
-
 static int __init resctrl_arch_late_init(void)
 {
 	struct rdt_resource *r;
