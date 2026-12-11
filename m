Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002759;
	b=nOAkZY+c+BvXl6nEDnYz/Mj3qYTEa2vwV5l+vtYECvkuw73SsP0MgU/NriYDaN2GU79i
	 67HAajB9a+22un0OnQ2MPdZCekCHIZBg2Zw0LT8DlotnWITGQUNPAoGCtPJ6XCVYRRLor
	 VuRjKDMTS3p/Ija0D+zO6bAudkZcQ0j5p1vLCh4LX7bv0bbnqk/O0NlTMo/qhQhx/rH0L
	 W1Ep6UCByKDFPSksUz6g3ovRWiWlFfkBY4CWggsd46DaXljQr6GKthglGhO2VR3D9yueG
	 HKLTp1/sgke7I1AOs6cH8VtbIKEsnkD2FLtdoaCshW9XAYZntuvxJWwZfeOn4XpzGyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002759;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=bj9lAO2lWgCaUu73S4QGuAfdGV4OduwM+NO/iTg+JwY=;
	b=j7+DBpwGvMqihExvfaSi5Quwe6+7BCMpFNy6FRKrE970QJclEc2mAtmC2b7+1jo4jZBA
	 u+I6DV1YRKGWDUsczpio3BAAo/JRG7aiHCOgHSdkj9wLNDL9vyHqIIgLW8SCiN9h3Rs/X
	 2NjjD8Z9yI4PY5CBoAMWLRimFDFLROqIqCOWYc6xhllIR74sEIdOpwjoU/tu6LudeguLU
	 5XisRuqhndKNh9aQAxml1SstGsKUgyckix2XZJX7AFdoaerzlRe+0h9RI9BDqIwUey6I+
	 md2t15ksbCLPO3SGeESqav+UQq30qbn2WrKnAJhkogzhkj5fl08qhAVxq9BRHUZWblA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=x1EJxY6V;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ieNGQlh0;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BE18606A32E;
	Fri, 11 Dec 2026 15:25:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BE18606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=x1EJxY6V;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ieNGQlh0
Date: Fri, 11 Dec 2026 15:25:55 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797002756;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bj9lAO2lWgCaUu73S4QGuAfdGV4OduwM+NO/iTg+JwY=;
	b=x1EJxY6VoJjrI/+KULgfawSDbP6K0+NeMFnZ6vWTt5FxpZx0zPZMiSBAKhwsbKq3cSYCk+
	IDeaCesi1AAu314TTZWH9rNwp9l7YEUkS4M0BwOsje0o48OrTL6zHsaOP0rUTQg2jnZqFz
	Ib0CzjxPm4CNZ91fBVPeo8Na4Y+mXnu0UL7AzcU2/k7mGUFohBGlCJMgdCp3wqVOLCpg9m
	pNVdlnIBjphtrkzI/07D4CV+JEB5oqmDxhXxnopAbYw82ii3tl6fOEQh+AqJkFn84H7sC+
	jPuvmYHKbphYJfU/kFf7sJM0dkxhrWz/+8jmBIFqTajVdWmH6edG372Z/xq9Vg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797002756;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bj9lAO2lWgCaUu73S4QGuAfdGV4OduwM+NO/iTg+JwY=;
	b=ieNGQlh0NygTEl5ErqjrzihA1tJExm/NRPWa04apOvchqlUMjIA17m7BwsK6KRKliAxvFJ
	40BocKqUS+0U1uBQ==
From: "tip-bot2 for Chao Gao" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: x86/tdx] x86/early_printk: Add earlyprintk=tdx to drive the
 UART with TDVMCALLs
Cc: Vishal Verma <vishal.l.verma@intel.com>,
 Dave Hansen <dave.hansen@linux.intel.com>,
 "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
 Rick Edgecombe <rick.p.edgecombe@intel.com>,
 Nikolay Borisov <nik.borisov@suse.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261202-b4-tdx_earlyprintk_tdcalls-v6-2-779b5ae3a85d@intel.com>
References: <20261202-b4-tdx_earlyprintk_tdcalls-v6-2-779b5ae3a85d@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179700275598.3159326.7110142735887769347.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the x86/tdx branch of tip:

Commit-ID:     7fd1e68881a4ff06e36ddebb92d5720ae7fb9e43
Gitweb:        https://git.kernel.org/tip/7fd1e68881a4ff06e36ddebb92d5720ae7f=
b9e43
Author:        Chao Gao <chao.gao@intel.com>
AuthorDate:    Wed, 02 Dec 2026 12:59:36 -07:00
Committer:     Dave Hansen <dave.hansen@linux.intel.com>
CommitterDate: Fri, 11 Dec 2026 07:02:22 -08:00

x86/early_printk: Add earlyprintk=3Dtdx to drive the UART with TDVMCALLs

A TDX guest cannot execute port I/O instructions directly, but
earlyprintk's serial console still issues plain inb()/outb() and lets
each one fault into the #VE handler to be emulated as a TDVMCALL.

While that works, it is a roundabout way to get a character out.
early_serial_putc() polls the LSR, and then writes a byte, but since the
TDX guest can't directly do port I/O, a #VE exception is raised. The #VE
handler must call TDG.VP.VEINFO.GET to find out what faulted, and then
it can issue the TDVMCALL that does the actual work.

This makes #VE a functional mechanism for doing I/O, which is not
desirable, is unnecessarily complicated and fragile, and results in
twice the number of calls into the TDX module.

Instead, add an earlyprintk=3Dtdx option, which can issue the TDVMCALLs
directly. Add a pair of tdx_serial_in() and tdx_serial_out() accessors
and set them up in this case.

Note that the output does not appear any earlier - "earlyprintk=3D" is an
early_param(), so the console is still registered from
parse_early_param(). This only changes how the bytes leave the guest
once it is up.

Signed-off-by: Vishal Verma <vishal.l.verma@intel.com>
Signed-off-by: Dave Hansen <dave.hansen@linux.intel.com>
Reviewed-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
Reviewed-by: Rick Edgecombe <rick.p.edgecombe@intel.com>
Reviewed-by: Nikolay Borisov <nik.borisov@suse.com>
Link: https://patch.msgid.link/20261202-b4-tdx_earlyprintk_tdcalls-v6-2-779b5=
ae3a85d@intel.com
---
 Documentation/admin-guide/kernel-parameters.txt |  8 ++++-
 arch/x86/coco/tdx/tdx.c                         | 29 ++++++++++++++++-
 arch/x86/include/asm/tdx.h                      |  4 ++-
 arch/x86/kernel/early_printk.c                  | 20 +++++++++++-
 4 files changed, 61 insertions(+)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/=
admin-guide/kernel-parameters.txt
index 62868c7..39246ed 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -1550,6 +1550,7 @@ Kernel parameters
 			earlyprintk=3Dserial[,ttySn[,baudrate]]
 			earlyprintk=3Dserial[,0x...[,baudrate]]
 			earlyprintk=3DttySn[,baudrate]
+			earlyprintk=3Dtdx
 			earlyprintk=3Ddbgp[debugController#]
 			earlyprintk=3Dmmio32,membase[,{nocfg|baudrate}]
 			earlyprintk=3Dpciserial[,force],bus:device.function[,{nocfg|baudrate}]
@@ -1563,6 +1564,13 @@ Kernel parameters
 			Use "nocfg" to skip UART configuration, assume
 			BIOS/firmware has configured UART correctly.
=20
+			On x86, "tdx" is a fixed COM1 console, and takes no
+			options. In a TDX guest the port is driven with
+			TDVMCALLs rather than port I/O instructions, avoiding
+			the #VE exception that would otherwise be taken to
+			emulate every access. Outside a TDX guest it falls back
+			to port I/O, behaving like "earlyprintk=3Dserial".
+
 			Append ",keep" to not disable it when the real console
 			takes over.
=20
diff --git a/arch/x86/coco/tdx/tdx.c b/arch/x86/coco/tdx/tdx.c
index 271218c..62ed8f2 100644
--- a/arch/x86/coco/tdx/tdx.c
+++ b/arch/x86/coco/tdx/tdx.c
@@ -212,6 +212,35 @@ int tdx_get_max_quote_size(u64 *max_quote_size)
 EXPORT_SYMBOL_FOR_MODULES(tdx_get_max_quote_size, "tdx-guest");
=20
 /*
+ * early_printk accessors for a TDX guest. Ask the VMM to do the port I/O wi=
th
+ * TDG.VP.VMCALL<Instruction.IO> instead of executing IN/OUT and having the
+ * resulting #VE emulate it.
+ */
+__noendbr unsigned int tdx_serial_in(unsigned long addr, int offset)
+{
+	struct tdx_module_args args =3D {
+		.r10 =3D TDX_HYPERCALL_STANDARD,
+		.r11 =3D hcall_func(EXIT_REASON_IO_INSTRUCTION),
+		.r12 =3D 1,
+		.r13 =3D TDVMCALL_PORT_READ,
+		.r14 =3D addr + offset,
+	};
+
+	if (__tdx_hypercall(&args))
+		return 0xFF;
+
+	return args.r11;
+}
+ANNOTATE_NOENDBR_SYM(tdx_serial_in);
+
+__noendbr void tdx_serial_out(unsigned long addr, int offset, int value)
+{
+	_tdx_hypercall(hcall_func(EXIT_REASON_IO_INSTRUCTION), 1,
+		       TDVMCALL_PORT_WRITE, addr + offset, value);
+}
+ANNOTATE_NOENDBR_SYM(tdx_serial_out);
+
+/*
  * The kernel cannot handle #VEs when accessing normal kernel memory. Ensure
  * that no #VE will be delivered for accesses to TD-private memory.
  *
diff --git a/arch/x86/include/asm/tdx.h b/arch/x86/include/asm/tdx.h
index 3f7a96b..9efdf96 100644
--- a/arch/x86/include/asm/tdx.h
+++ b/arch/x86/include/asm/tdx.h
@@ -94,6 +94,10 @@ static inline void tdx_halt(void) { };
=20
 #endif /* CONFIG_INTEL_TDX_GUEST */
=20
+/* Only referenced when X86_FEATURE_TDX_GUEST is enabled, no stubs needed */
+__noendbr unsigned int tdx_serial_in(unsigned long addr, int offset);
+__noendbr void tdx_serial_out(unsigned long addr, int offset, int value);
+
 #if defined(CONFIG_KVM_GUEST) && defined(CONFIG_INTEL_TDX_GUEST)
 long tdx_kvm_hypercall(unsigned int nr, unsigned long p1, unsigned long p2,
 		       unsigned long p3, unsigned long p4);
diff --git a/arch/x86/kernel/early_printk.c b/arch/x86/kernel/early_printk.c
index cba7530..04dadcd 100644
--- a/arch/x86/kernel/early_printk.c
+++ b/arch/x86/kernel/early_printk.c
@@ -21,6 +21,7 @@
 #include <linux/usb/xhci-dbgp.h>
 #include <asm/pci_x86.h>
 #include <linux/static_call.h>
+#include <asm/tdx.h>
=20
 /* Simple VGA output */
 #define VGABASE		(__ISA_IO_base + 0xb8000)
@@ -196,6 +197,20 @@ static __init void early_serial_init(char *s)
 	early_serial_hw_init(divisor);
 }
=20
+/*
+ * Use early_serial_base (COM1) and same default baud rate as
+ * "earlyprintk=3Dserial"
+ */
+static __init void early_serial_tdx_init(void)
+{
+	if (cpu_feature_enabled(X86_FEATURE_TDX_GUEST)) {
+		static_call_update(serial_in, tdx_serial_in);
+		static_call_update(serial_out, tdx_serial_out);
+	}
+
+	early_serial_hw_init(115200 / DEFAULT_BAUD);
+}
+
 static __noendbr void mem32_serial_out(unsigned long addr, int offset, int v=
alue)
 {
 	u32 __iomem *vaddr =3D (u32 __iomem *)addr;
@@ -414,6 +429,11 @@ static int __init setup_early_printk(char *buf)
 			early_serial_init(buf + 4);
 			early_console_register(&early_serial_console, keep);
 		}
+		if (!strncmp(buf, "tdx", 3)) {
+			early_serial_tdx_init();
+			early_console_register(&early_serial_console, keep);
+			break;
+		}
 #ifdef CONFIG_PCI
 		if (!strncmp(buf, "pciserial", 9)) {
 			buf +=3D 9; /* Keep from match the above "pciserial" */
