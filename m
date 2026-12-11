Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796948563;
	b=gxJ4G6E6cDiTAOYyMt9GkhK4GhsP/lwCrLnola3KB04GWKmb8hZvT6NqXpjVoGpaGtMX
	 mrJrZe8M//oFm0qGKDD9YNhWHTHNKCv2tgwfuyi79hp1N9P2UB///MeSnB+LFFjMl4i0M
	 Pq5GV2yTMcwesEIBy7uaG0foXjO7A+Y7j22dOBWtk3mWfUAAiPo1r8QysAp2T1s+wyhpa
	 vkNP8kkm/w683EJFMt73fvRUQKWLkdf41ykKKK64jsbb0Dphi4gCrR3r5RUdoK4ZmQTMv
	 z6bNn7N0GxCKkdvYVTaNIGNR4G1gEYGbihZLhd16ZR7lTZqE37O+INQUlCGqkuTPLkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796948563;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=OSdwlZWbuDT6kzj+936cTIqZx9aoJf06pnXOqJhfnE8=;
	b=H+eOKMWi7dJ6oym/swTHpi8/890iYuUscqxjf1zXhIICzQpL8ImtouUCcSSLD34OKWrf
	 Bx4mKvkjCP10Ad/5+feJgCJ/nLodhWclgqzyLQZO2cnhPR1HKJrPh69cer35hyDQb7dng
	 4lYE89cRAWX83+8fzYqxQ+bIqKXUNaOVMZLYsu6dA9kTZXu9z/2IhmgfD9sPQ+vrZr4y6
	 fwniSna5vY4DAvGUFrx13hiG5Df38Lbt0ZcoExtmlODofkDcx7XUEZZwuGH1NnyAUWArn
	 xauq4bnmag6XAgeISRHyKkUebM9uWmjr7Xj3mSC59g9bOujQ7zDmvaLX/8/++UpEwDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="P/2LA1cu";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=LWArDphN;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79C93606A31A;
	Fri, 11 Dec 2026 00:22:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79C93606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=P/2LA1cu;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=LWArDphN
Date: Fri, 11 Dec 2026 00:22:39 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796948560;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OSdwlZWbuDT6kzj+936cTIqZx9aoJf06pnXOqJhfnE8=;
	b=P/2LA1cupX3+Bh3LJMFCrH7WcG7eG/z3PLOHlK51g7nrFdauReIoHiBuHgKh1+2ifqjnal
	8UsxZy38btMiTnh34rBiUcj7LA+sXPEtM5Fpx2tt3JKnvHiT3BsHRfIcrLk+BXwgRMNm61
	uMwttSGkA5wuvvAQAa5RU8IXoVFtEDpikvDd8MEBYfywzvGbrK7f8bP1YdgkXEkODKOrKS
	zbe6g45FAx6ad3CL+jcyEkoMKzRxOnfMSVcs7cVUL5De//f9KcpHb3e3CPGmKUN/MutglX
	U7cdPNMLUZ0u/9bEeBnSoXoOVG4C89YV6q0YulHrbTOzzqSHP9/wnnuHupA4tg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796948560;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OSdwlZWbuDT6kzj+936cTIqZx9aoJf06pnXOqJhfnE8=;
	b=LWArDphNAYA5H95SGvMecZIniSK2SHsVbOa0hRiJo8KSCJKpGzRKGkoZffSoBpUi5vSQ+j
	yTDAy2oi9RZtHVCA==
From: "tip-bot2 for Vishal Verma" <tip-bot2@linutronix.de>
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
Message-ID: <179694855953.3159326.15312988009002220364.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the x86/tdx branch of tip:

Commit-ID:     65963893bd90ac2377a02af11d847fb97c8dbb83
Gitweb:        https://git.kernel.org/tip/65963893bd90ac2377a02af11d847fb97c8=
dbb83
Author:        Vishal Verma <vishal.l.verma@intel.com>
AuthorDate:    Wed, 02 Dec 2026 12:59:36 -07:00
Committer:     Dave Hansen <dave.hansen@linux.intel.com>
CommitterDate: Thu, 10 Dec 2026 16:16:49 -08:00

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
