Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796321191;
	b=zwZKOhUidO298PtgFMk0OpQIxTI4gEGg3p/TGAEsHcNUWoZB5NB6lds+/rhsCHwBtwFA
	 bACCg6k/ECOAWuMoSU8rYm+RuLehUkmTU0NZW98qA3fdqsim6Fsa8Gocvd5BTaLiT1Xm0
	 9NfIjNtMn4wMKnhv7QqjcHCmkRLeLLY1pUZMdY1sYtP/XTz2Km1PtRI3btF1IkbvRdYjp
	 RtQeiSW2Qimt/s0mMRavAGUuYPeUR6YGQT2BjdaeXffNjBrk9d3efw+rlAW/hbMtgV2WN
	 Pcbmd9zdlPXE+GGy5mhjyy0ShYSOLaPtHGlT6XNaGHHwXDlqqQSvA/QYXPOFnFvxCeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321191;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=voR0M+STn30Yo0xF+P2Sag1u4jbBPQ1nh/GCCLXzxyY=;
	b=X8jiIoXy0FjUFp5D0uevvZDwLm3aUE/9Yqujfox0TVlkIY1DksHB/Z0wNrsMCQwEvAre
	 KwahPOQCuyItrVaJcYAgE2xJBmdlwDXghCkfTvifMcN8zSNOyfkh/V72m4/nK4P4U9D13
	 49liORjkXxuSZDIJ/ol1FvuBy8FW4q2YJGsgevhLXZUTAr6CgyBQLii+LIAlOPFCGKy8v
	 umJpcIdJM0Ja6SlEANC+AOGPEodMXyEBL+tWbfPur/eH2CLgJxeeBxzopQvuC4EK4M+6F
	 g0u0AbRliiCDFfQG082/Ae+ha8i9wtvi07afvNvFtc3We0EI8GgIE0ZQEH8Z6XTDxpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=PihUSDR3;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=XQTKDptI;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57FC5606A322;
	Thu,  3 Dec 2026 18:06:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57FC5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=PihUSDR3;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=XQTKDptI
Date: Thu, 03 Dec 2026 18:06:27 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796321189;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=voR0M+STn30Yo0xF+P2Sag1u4jbBPQ1nh/GCCLXzxyY=;
	b=PihUSDR31barVWkayFO9ovw2we5W8Ou/pqJTWk8K8N/aS7MjtWK84I+4fMPvTOJDNooMPA
	5tbqrbLO6Eu0aPlnDvMMJWlpsJRaGRovKTyZFvG3OkH0nMU91Pb4rWvACcDQLRJ1fCNED3
	D8IBMzBtM1IvUhwXb6u7Ex45Agw8ZH8RTDKXWsx+4kxGxeq2dv1QYSiQfCROlC5Qyoe671
	3LRy2RmbojJ84UHfjF000mqVE3H39ghmlOb6mzYJGDhT/MwBiXQ4WAOBLbK+yRtvAkwTZ7
	YVzSofQ+CW14SwIe2JhqhJ6tqd17bj9uT60thtTE+u6XDG67288VjxJColkQIg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796321189;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=voR0M+STn30Yo0xF+P2Sag1u4jbBPQ1nh/GCCLXzxyY=;
	b=XQTKDptIWFlM9C+XL85qCUosAANeqMiXch+ft4N/vt968n4fTm2EGxLPlcWmV9m4/FFLBc
	jC82VNSR8M7qbrDA==
From: "tip-bot2 for Pratik R. Sampat" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: x86/sev] x86/sev: Add guest support for Enhanced SMT Protection
Cc: "Pratik R. Sampat" <prsampat@amd.com>,
 "Borislav Petkov (AMD)" <bp@alien8.de>,
 Tom Lendacky <thomas.lendacky@amd.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To:
 <4dd1bdbceacf5ebbde07899f8b20e052435ee2eb.1794935627.git.prsampat@amd.com>
References:
 <4dd1bdbceacf5ebbde07899f8b20e052435ee2eb.1794935627.git.prsampat@amd.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179632118714.1190409.4660688354656460337.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the x86/sev branch of tip:

Commit-ID:     0d4aa2a4f846391aad4ba8c14f42096a42b41635
Gitweb:        https://git.kernel.org/tip/0d4aa2a4f846391aad4ba8c14f42096a42b=
41635
Author:        Pratik R. Sampat <prsampat@amd.com>
AuthorDate:    Tue, 17 Nov 2026 17:56:59=20
Committer:     Borislav Petkov (AMD) <bp@alien8.de>
CommitterDate: Thu, 03 Dec 2026 09:42:20 -08:00

x86/sev: Add guest support for Enhanced SMT Protection

Enhanced SMT Protection requires every VMSA to carry the vCPU's identity and
the mask of SMT siblings it may co-run with. The guest builds the VMSA itself
when bringing up an AP, so populate both fields there, before the page is
turned into a VMSA and while it is still writable.

  [ bp: Massage, move the threads trusting each-other to a comment in
    the code. ]

Signed-off-by: Pratik R. Sampat <prsampat@amd.com>
Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
Reviewed-by: Tom Lendacky <thomas.lendacky@amd.com>
Link: https://patch.msgid.link/4dd1bdbceacf5ebbde07899f8b20e052435ee2eb.17949=
35627.git.prsampat@amd.com
---
 arch/x86/boot/compressed/sev.c   |  6 ++++--
 arch/x86/coco/sev/core.c         |  9 +++++++++
 arch/x86/include/asm/msr-index.h |  4 +++-
 3 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/arch/x86/boot/compressed/sev.c b/arch/x86/boot/compressed/sev.c
index c6512f2..4e0fa5a 100644
--- a/arch/x86/boot/compressed/sev.c
+++ b/arch/x86/boot/compressed/sev.c
@@ -188,7 +188,8 @@ bool sev_es_check_ghcb_fault(unsigned long address)
 				 MSR_AMD64_SNP_RESERVED_BIT13 |		\
 				 MSR_AMD64_SNP_RESERVED_BIT15 |		\
 				 MSR_AMD64_SNP_SECURE_AVIC |		\
-				 MSR_AMD64_SNP_RESERVED_BITS19_22 |	\
+				 MSR_AMD64_SNP_ESMT_PROT |		\
+				 MSR_AMD64_SNP_RESERVED_BITS20_22 |	\
 				 MSR_AMD64_SNP_RESERVED_MASK)
=20
 #ifdef CONFIG_AMD_SECURE_AVIC
@@ -204,7 +205,8 @@ bool sev_es_check_ghcb_fault(unsigned long address)
  */
 #define SNP_FEATURES_IMPL	(MSR_AMD64_SNP_DEBUG_SWAP |	\
 				 MSR_AMD64_SNP_SECURE_TSC |	\
-				 SNP_FEATURE_SECURE_AVIC)
+				 SNP_FEATURE_SECURE_AVIC |	\
+				 MSR_AMD64_SNP_ESMT_PROT)
=20
 u64 snp_get_unsupported_features(u64 status)
 {
diff --git a/arch/x86/coco/sev/core.c b/arch/x86/coco/sev/core.c
index eb2e853..9631f83 100644
--- a/arch/x86/coco/sev/core.c
+++ b/arch/x86/coco/sev/core.c
@@ -89,6 +89,7 @@ static const char * const sev_status_feat_names[] =3D {
 	[MSR_AMD64_SNP_VMSA_REG_PROT_BIT]	=3D "VMSARegProt",
 	[MSR_AMD64_SNP_SMT_PROT_BIT]		=3D "SMTProt",
 	[MSR_AMD64_SNP_SECURE_AVIC_BIT]		=3D "SecureAVIC",
+	[MSR_AMD64_SNP_ESMT_PROT_BIT]		=3D "ESMTProt",
 	[MSR_AMD64_SNP_IBPB_ON_ENTRY_BIT]	=3D "IBPBOnEntry",
 };
=20
@@ -849,6 +850,14 @@ static int wakeup_cpu_via_vmgexit(u32 apic_id, unsigned =
long start_ip, unsigned=20
 	vmsa->vmpl		=3D snp_vmpl;
 	vmsa->sev_features	=3D sev_status >> 2;
=20
+	if (sev_status & MSR_AMD64_SEV_SNP_ENABLED &&
+	    (sev_status & MSR_AMD64_SNP_ESMT_PROT)) {
+		vmsa->vcpu_id =3D apic_id;
+
+		/* all threads trust each other by default */
+		vmsa->vcpu_sibling_mask =3D U32_MAX;
+	}
+
 	/* Populate AP's TSC scale/offset to get accurate TSC values. */
 	if (cc_platform_has(CC_ATTR_GUEST_SNP_SECURE_TSC)) {
 		vmsa->tsc_scale =3D snp_tsc_scale;
diff --git a/arch/x86/include/asm/msr-index.h b/arch/x86/include/asm/msr-inde=
x.h
index c091482..83517f5 100644
--- a/arch/x86/include/asm/msr-index.h
+++ b/arch/x86/include/asm/msr-index.h
@@ -754,7 +754,9 @@
 #define MSR_AMD64_SNP_SMT_PROT		BIT_ULL(MSR_AMD64_SNP_SMT_PROT_BIT)
 #define MSR_AMD64_SNP_SECURE_AVIC_BIT	18
 #define MSR_AMD64_SNP_SECURE_AVIC	BIT_ULL(MSR_AMD64_SNP_SECURE_AVIC_BIT)
-#define MSR_AMD64_SNP_RESERVED_BITS19_22 GENMASK_ULL(22, 19)
+#define MSR_AMD64_SNP_ESMT_PROT_BIT	19
+#define MSR_AMD64_SNP_ESMT_PROT	BIT_ULL(MSR_AMD64_SNP_ESMT_PROT_BIT)
+#define MSR_AMD64_SNP_RESERVED_BITS20_22 GENMASK_ULL(22, 20)
 #define MSR_AMD64_SNP_IBPB_ON_ENTRY_BIT	23
 #define MSR_AMD64_SNP_IBPB_ON_ENTRY	BIT_ULL(MSR_AMD64_SNP_IBPB_ON_ENTRY_BIT)
 #define MSR_AMD64_SNP_RESV_BIT		24
