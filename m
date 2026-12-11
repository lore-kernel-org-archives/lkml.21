Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002759;
	b=1TJil+p+Zetj40QdYJtcvR+ctv5uqdKO13iT5BHAV3sJiUeNlR0MtjbGEqmRaqXcscIe
	 Y9oeih1vv4QGHe5VXz3KIYMnCAMpdOchlLiXUQhXy4NSGqK9Y/E/IUacsZUKV8MTgtLEx
	 PPWka8jgM6lHmGJtLnr82Ve0rFjP/v3RKR/mg0SNJCGtajAovNh/V52KtPbGHIKrGE6Jm
	 ryTsbKMqiIB626BjoZqv+HIUPhkX3kc9h3Legobd/Ec9vIPOwACKNpPkAWcYq9rnpXuk/
	 9G5+0S8Je4q+AOckK0SxqwayWc1OrVjBndQzdH4eh5/oR/r4Pt0LfSDvbhuinpIMX2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002759;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=pr5bUkBQS4iZdaQMqMehndgC2yoEujI3bUPsjdVu5LA=;
	b=42xdUzijQfKbNnC9T0PSCLCxcvkFsdxsNH6AahiWqtgl3JNSli9FMDcaBHc4hrIlzMJB
	 YNv06LeA1Q7mKHa9WygIWAile15MrNTrgUfpMMC3w87t/quFs+FAKYoroQ96EXNmXRVuA
	 KAyw3weYN6ScKAZGaQI5G04KJACNEqKVCC7YdShhhEYfdM9u9/S6JkmodBSLG1OyqbAfx
	 Q9cN+jqpNDLBD5VkxSovfFou/Ku5AbH8Ky0qvlEhzwwg7c7HzVExv9riN22SX39T+3R9X
	 AICwjcVtu7vp2nUQgrhrFfFdmTwYBBGcgYhpS+it7JeMFfKPzHANJjZt6SEWbp4G+hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=KYoCNP4Y;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Sx+edXaj;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 556BE606A32F;
	Fri, 11 Dec 2026 15:25:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 556BE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=KYoCNP4Y;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Sx+edXaj
Date: Fri, 11 Dec 2026 15:25:56 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797002756;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pr5bUkBQS4iZdaQMqMehndgC2yoEujI3bUPsjdVu5LA=;
	b=KYoCNP4YEfw0T5VRkjAODpYN6PLhtkiVKbCPXkLv5pQPX9pLosIDVaHZbLwBjCf3GnWLpH
	Iqygcwu8IoOKINIhNMsVzPS0QrFBzTEkViy2WLGgd5V9BrVVlGEb1M9UomwwrPCIeKTqM1
	Ln4HVdtpgyFIRvaUyGNaMBdR5Zr9lNLTxZ8iFFLlKu2svbErssRFmH5EUUCxt+iiRHxe0g
	QuT1IIevLKY2hyTERbgfNeMpeIeamRb2i9Qt+5cVthmWpQiYiHP4IMq2m+Q9PHuWhPC7e9
	Dx/MXpHH7r75LRvguMCXtZ34vRDJAE02BhzFOR7bpoOF/x/jUXTiNdAiWWC4bw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797002756;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pr5bUkBQS4iZdaQMqMehndgC2yoEujI3bUPsjdVu5LA=;
	b=Sx+edXajZe+ZVzej3BRVehGZudbSJoE4/mPrmWbOaq+SbNQJvBo4i6SoNxvo6jQApkgvP5
	8T8LsxGC9DvMj5CQ==
From: "tip-bot2 for Vishal Verma" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: x86/tdx] x86/tdx: Remove the early #VE handler
Cc: Vishal Verma <vishal.l.verma@intel.com>,
 Dave Hansen <dave.hansen@linux.intel.com>,
 Rick Edgecombe <rick.p.edgecombe@intel.com>,
 "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
 Nikolay Borisov <nik.borisov@suse.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To:
 <20261202-b4-tdx_remove_early_ve_handler-v3-1-54c340e251a7@intel.com>
References:
 <20261202-b4-tdx_remove_early_ve_handler-v3-1-54c340e251a7@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179700275657.3159326.15482115056368421723.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the x86/tdx branch of tip:

Commit-ID:     d08f234842259acb454d660e64655a30484b4d7b
Gitweb:        https://git.kernel.org/tip/d08f234842259acb454d660e64655a30484=
b4d7b
Author:        Vishal Verma <vishal.l.verma@intel.com>
AuthorDate:    Wed, 02 Dec 2026 11:53:34 -07:00
Committer:     Dave Hansen <dave.hansen@linux.intel.com>
CommitterDate: Fri, 11 Dec 2026 07:02:21 -08:00

x86/tdx: Remove the early #VE handler

tdx_early_handle_ve() emulates port I/O for #VEs taken before
idt_setup_early_traps() installs the real #VE gate. Per commit
32e72854fa5f ("x86/tdx: Port I/O: Add early boot support"), it exists to
support earlyprintk's serial driver.

"earlyprintk=3D" and "earlycon=3D" are both early_param() handlers, so no
console can be registered before parse_early_param(), which runs from
setup_arch(), after idt_setup_early_traps() has replaced the early IDT.
Nothing in the window between idt_setup_early_handler() and
idt_setup_early_traps() does port I/O, so this emulation doesn't ever
get called.

Remove the handler. Any #VE in the early window now falls through to
early_fixup_exception().

Signed-off-by: Vishal Verma <vishal.l.verma@intel.com>
Signed-off-by: Dave Hansen <dave.hansen@linux.intel.com>
Reviewed-by: Rick Edgecombe <rick.p.edgecombe@intel.com>
Reviewed-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
Reviewed-by: Nikolay Borisov <nik.borisov@suse.com>
Link: https://patch.msgid.link/20261202-b4-tdx_remove_early_ve_handler-v3-1-5=
4c340e251a7@intel.com
---
 arch/x86/coco/tdx/tdx.c    | 22 ----------------------
 arch/x86/include/asm/tdx.h |  4 ----
 arch/x86/kernel/head64.c   |  3 ---
 3 files changed, 29 deletions(-)

diff --git a/arch/x86/coco/tdx/tdx.c b/arch/x86/coco/tdx/tdx.c
index 8bacbef..2881420 100644
--- a/arch/x86/coco/tdx/tdx.c
+++ b/arch/x86/coco/tdx/tdx.c
@@ -737,28 +737,6 @@ static int handle_io(struct pt_regs *regs, struct ve_inf=
o *ve)
 	return ve_instr_len(ve);
 }
=20
-/*
- * Early #VE exception handler. Only handles a subset of port I/O.
- * Intended only for earlyprintk. If failed, return false.
- */
-__init bool tdx_early_handle_ve(struct pt_regs *regs)
-{
-	struct ve_info ve;
-	int insn_len;
-
-	tdx_get_ve_info(&ve);
-
-	if (ve.exit_reason !=3D EXIT_REASON_IO_INSTRUCTION)
-		return false;
-
-	insn_len =3D handle_io(regs, &ve);
-	if (insn_len < 0)
-		return false;
-
-	regs->ip +=3D insn_len;
-	return true;
-}
-
 void tdx_get_ve_info(struct ve_info *ve)
 {
 	struct tdx_module_args args =3D {};
diff --git a/arch/x86/include/asm/tdx.h b/arch/x86/include/asm/tdx.h
index 1fcfaed..3f7a96b 100644
--- a/arch/x86/include/asm/tdx.h
+++ b/arch/x86/include/asm/tdx.h
@@ -76,8 +76,6 @@ bool tdx_handle_virt_exception(struct pt_regs *regs, struct=
 ve_info *ve);
=20
 void tdx_halt(void);
=20
-bool tdx_early_handle_ve(struct pt_regs *regs);
-
 int tdx_mcall_get_report0(u8 *reportdata, u8 *tdreport);
=20
 int tdx_mcall_extend_rtmr(u8 index, u8 *data);
@@ -94,8 +92,6 @@ void __init tdx_dump_td_ctls(u64 td_ctls);
 static inline void tdx_early_init(void) { };
 static inline void tdx_halt(void) { };
=20
-static inline bool tdx_early_handle_ve(struct pt_regs *regs) { return false;=
 }
-
 #endif /* CONFIG_INTEL_TDX_GUEST */
=20
 #if defined(CONFIG_KVM_GUEST) && defined(CONFIG_INTEL_TDX_GUEST)
diff --git a/arch/x86/kernel/head64.c b/arch/x86/kernel/head64.c
index fd28b53..7b8b13f 100644
--- a/arch/x86/kernel/head64.c
+++ b/arch/x86/kernel/head64.c
@@ -166,9 +166,6 @@ void __init do_early_exception(struct pt_regs *regs, int =
trapnr)
 	    trapnr =3D=3D X86_TRAP_VC && handle_vc_boot_ghcb(regs))
 		return;
=20
-	if (trapnr =3D=3D X86_TRAP_VE && tdx_early_handle_ve(regs))
-		return;
-
 	early_fixup_exception(regs, trapnr);
 }
=20
