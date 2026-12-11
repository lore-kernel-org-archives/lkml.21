Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796948563;
	b=lpu1kdOO0kP8uxur4+fsgLUT75j/mzdt/Jb2KBKA9qYigpFsYxJNrSMNh4Z3u4IqW4WV
	 GfjkqAqpKt08xfQHj8X9L5HqgMfZJA1W2SbxD6RLkDEblGVXCKveL2rbD7QU8eOG7nnvn
	 My01eZR1WKsf8YeO7WRGKOhA1q1KaiftpI3MM2g4QPGv/ndlJYCe15bTNHuixQbnPrNwg
	 DHIsiXHfdRLIJ7N4yf97k55m+IaDeII0SISEhYLmCZAHsI3NbkeLzg3FEEpd9tciOVbTr
	 F81LkenwVe1tyAO4V7WtWID6szgevxNwmV1YY+w0D6WWmyvC9R4nDD9qIvoYYMFgRsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796948563;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=d5lEowngy3BxGajqENkwKSgmmJ3KKdPcOOpOWmJpjec=;
	b=MGXnSGx49CgibfyGyKxLkoOxg0pV/eYUXmTT5yvIhTICbk1hnJ8CrdMGv2JQHZod9ee5
	 jcxcCovD4ycqWXi6Rh4a69waJ0Ocdfd+DdAmwrx/2i0q2f5FSpB8A8VSJUVhslziGUZwz
	 nrIKfbFXBkw9tL02IcX0qLcOaDiVjsIB0mFrDlFDPeaS02Ho9ILReahXclm4MAMgQqXe5
	 ipQDCakQn6P/QFYwbc/m6jdWsY8yOM7njkREIv/trM+bAc4nl9bBeJnk99H75rggBYOws
	 j8J2KFBtCrSeCi0eZQXAYG/g45rm6vx2nvUybHN2nlDBH1RfYRS6cWyMsWAm4m1iZmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=SAmUZkIL;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="o/V3xBeU";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98E92606A31D;
	Fri, 11 Dec 2026 00:22:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98E92606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=SAmUZkIL;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=o/V3xBeU
Date: Fri, 11 Dec 2026 00:22:39 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796948560;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=d5lEowngy3BxGajqENkwKSgmmJ3KKdPcOOpOWmJpjec=;
	b=SAmUZkIL4NvNEzDJCldw9ajCO1sdts4hJjDXQznUOEqKN95vA1L+goYtraHas0Tl1uVAtP
	4A/o839Ts2ENVJLTMmN/xuCJd6EzCh2wK61lzPyHrLP5PMUK+Dt6PGVWj0n1IfVyLXLf20
	8GAlxoWBzXZY9SmqNweCLKscBFUf0eng6jx/cVHT9GTQsLIekrNcJrqHpDd0EzCj2rfC2R
	8JZi2kiltYuzlavBfu5n7xMY982dwVXuMIt9GPbjhqvwqFBpjRziKMdGF4rSTBxqH8T/U7
	pajnKKQeU/ViTQoemkK4lj/JUchjvS2f4LJQh92hvOWBRnWpI/NizWcSxRBoMg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796948560;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=d5lEowngy3BxGajqENkwKSgmmJ3KKdPcOOpOWmJpjec=;
	b=o/V3xBeUhIwqg+37Y2lCEzU6RBzxnZi2gqZCUZ7U+EWFyscBEL1vMI0msAhXVMj6EBF9xG
	XhyrciZky5VO5+Dw==
From: "tip-bot2 for Vishal Verma" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: x86/tdx] x86/tdx: Move port I/O definitions to a shared header
Cc: Vishal Verma <vishal.l.verma@intel.com>,
 Dave Hansen <dave.hansen@linux.intel.com>,
 "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
 Rick Edgecombe <rick.p.edgecombe@intel.com>,
 Nikolay Borisov <nik.borisov@suse.com>,
 Rick Edgecombe <rick.p.edgecome@intel.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261202-b4-tdx_earlyprintk_tdcalls-v6-1-779b5ae3a85d@intel.com>
References: <20261202-b4-tdx_earlyprintk_tdcalls-v6-1-779b5ae3a85d@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179694855974.3159326.12046588330881232735.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the x86/tdx branch of tip:

Commit-ID:     4a928264064af1c7961ffe0b171aed7ae0bf53ef
Gitweb:        https://git.kernel.org/tip/4a928264064af1c7961ffe0b171aed7ae0b=
f53ef
Author:        Vishal Verma <vishal.l.verma@intel.com>
AuthorDate:    Wed, 02 Dec 2026 12:59:35 -07:00
Committer:     Dave Hansen <dave.hansen@linux.intel.com>
CommitterDate: Thu, 10 Dec 2026 16:16:48 -08:00

x86/tdx: Move port I/O definitions to a shared header

In preparation for adding a 'tdx' option for early_printk which uses
direct TDVMCALLs for I/O, factor out the PORT_READ and PORT_WRITE
definitions from arch/x86/coco/tdx/tdx.c into
arch/x86/include/asm/shared/tdx.h, and namespace them with 'TDVMCALL_'.

The decompressor also used 0/1 literals in its tdx_io_{in,out} helpers -
switch those to use the new definitions.

Signed-off-by: Vishal Verma <vishal.l.verma@intel.com>
Signed-off-by: Dave Hansen <dave.hansen@linux.intel.com>
Reviewed-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
Reviewed-by: Rick Edgecombe <rick.p.edgecombe@intel.com>
Reviewed-by: Nikolay Borisov <nik.borisov@suse.com>
Reviewed-by: Rick Edgecombe <rick.p.edgecome@intel.com>
Link: https://patch.msgid.link/20261202-b4-tdx_earlyprintk_tdcalls-v6-1-779b5=
ae3a85d@intel.com
---
 arch/x86/boot/compressed/tdx.c    | 4 ++--
 arch/x86/coco/tdx/tdx.c           | 8 ++------
 arch/x86/include/asm/shared/tdx.h | 6 ++++++
 3 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/arch/x86/boot/compressed/tdx.c b/arch/x86/boot/compressed/tdx.c
index 8451d6a..ed278ba 100644
--- a/arch/x86/boot/compressed/tdx.c
+++ b/arch/x86/boot/compressed/tdx.c
@@ -22,7 +22,7 @@ static inline unsigned int tdx_io_in(int size, u16 port)
 		.r10 =3D TDX_HYPERCALL_STANDARD,
 		.r11 =3D hcall_func(EXIT_REASON_IO_INSTRUCTION),
 		.r12 =3D size,
-		.r13 =3D 0,
+		.r13 =3D TDVMCALL_PORT_READ,
 		.r14 =3D port,
 	};
=20
@@ -38,7 +38,7 @@ static inline void tdx_io_out(int size, u16 port, u32 value)
 		.r10 =3D TDX_HYPERCALL_STANDARD,
 		.r11 =3D hcall_func(EXIT_REASON_IO_INSTRUCTION),
 		.r12 =3D size,
-		.r13 =3D 1,
+		.r13 =3D TDVMCALL_PORT_WRITE,
 		.r14 =3D port,
 		.r15 =3D value,
 	};
diff --git a/arch/x86/coco/tdx/tdx.c b/arch/x86/coco/tdx/tdx.c
index 2881420..271218c 100644
--- a/arch/x86/coco/tdx/tdx.c
+++ b/arch/x86/coco/tdx/tdx.c
@@ -24,10 +24,6 @@
 #define EPT_READ	0
 #define EPT_WRITE	1
=20
-/* Port I/O direction */
-#define PORT_READ	0
-#define PORT_WRITE	1
-
 /* See Exit Qualification for I/O Instructions in VMX documentation */
 #define VE_IS_IO_IN(e)		((e) & BIT(3))
 #define VE_GET_IO_SIZE(e)	(((e) & GENMASK(2, 0)) + 1)
@@ -673,7 +669,7 @@ static bool handle_in(struct pt_regs *regs, int size, int=
 port)
 		.r10 =3D TDX_HYPERCALL_STANDARD,
 		.r11 =3D hcall_func(EXIT_REASON_IO_INSTRUCTION),
 		.r12 =3D size,
-		.r13 =3D PORT_READ,
+		.r13 =3D TDVMCALL_PORT_READ,
 		.r14 =3D port,
 	};
 	bool success;
@@ -702,7 +698,7 @@ static bool handle_out(struct pt_regs *regs, int size, in=
t port)
 	 * "TDG.VP.VMCALL<Instruction.IO>".
 	 */
 	return !_tdx_hypercall(hcall_func(EXIT_REASON_IO_INSTRUCTION), size,
-			       PORT_WRITE, port, regs->ax & mask);
+			       TDVMCALL_PORT_WRITE, port, regs->ax & mask);
 }
=20
 /*
diff --git a/arch/x86/include/asm/shared/tdx.h b/arch/x86/include/asm/shared/=
tdx.h
index 56d7410..3d1656a 100644
--- a/arch/x86/include/asm/shared/tdx.h
+++ b/arch/x86/include/asm/shared/tdx.h
@@ -86,6 +86,12 @@
 #define TDVMCALL_STATUS_SUBFUNC_UNSUPPORTED	0x8000000000000003ULL
=20
 /*
+ * TDG.VP.VMCALL<Instruction.IO> direction (passed in R13)
+ */
+#define TDVMCALL_PORT_READ		0
+#define TDVMCALL_PORT_WRITE		1
+
+/*
  * Bitmasks of exposed registers (with VMM).
  */
 #define TDX_RDX		BIT(2)
