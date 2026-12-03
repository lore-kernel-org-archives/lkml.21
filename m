Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796321192;
	b=tA3RYabosE8gXbfp/hsufBjFO5OAttaZmRo4VQf1lM4bSSEawi2DBTZQDFElOo6rtaxf
	 hkV4uzkaXAh8x44CL9z75FGDYEt2v7J8oHNzp4ETgxR4A996ygkTsgyLyk0IK6vXthIiQ
	 vDDi1vlYYIlHCyj5rTtDv1sVm6yL2gSePP1WO7I539jWsjZ5I8iQW9cBu42t34ef+WKWu
	 dg4EPuf46GOgts7NR96Sm1OaHWQyqSy041QSVt8FbIAeS5FE1WjOJgM5+oY6tDyk5r3um
	 tl5oZDviPfyNwK326WENVIPFXosJ0iwQqfD2J/6RoaBuuFkNaaxTrtglbtZ8FBNWWmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321192;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:MIME-Version:Message-ID:Robot-ID:Robot-Unsubscribe:
	 Precedence:Content-Type:Content-Transfer-Encoding;
	bh=6ocX5Z0DBUU+p4lkYHJU5YqO5JvCSvzwpnwOvS1aFZw=;
	b=jS1KatGn0qLund1dVKmFdsGN8FktvHaEuyxPK88iiVE9xuQ8NGcPZuYHkRT44UkN8Fa4
	 AuKBYOEOC1h3tO+SKOoN1Nj6fD+G0/ZmdITgNlTtl+ckmMbTa64PbVvb/GJipAeuU9HYK
	 JRcTACsh0bYoXwjogW2u/mcb4QOs4LO+MXAhGRmxHQp8gbvhZwA35HFIiYYy9lkrY7K05
	 TXvJbThqsNAKOvFMN9ObMM8FG6YMg3HnhD3LGUBcVCwamGbKGWrurFOI4rJYhWotNsWmR
	 SCcgBZIYPaXwD/XXZWCwZeZeGugENzGa7L5Jq3TbKPqhLMcJ8Zc9tfsHA+biRKd86Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Spry1aHQ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=yM35bq5q;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9A65606A32C;
	Thu,  3 Dec 2026 18:06:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9A65606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Spry1aHQ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=yM35bq5q
Date: Thu, 03 Dec 2026 18:06:28 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796321190;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:  content-transfer-encoding:content-transfer-encoding;
	bh=6ocX5Z0DBUU+p4lkYHJU5YqO5JvCSvzwpnwOvS1aFZw=;
	b=Spry1aHQfHQ/5GAZgvGZ+rFprQDNxSE0MaWdSkM9Vkc+RCHOCpDiBA1IyzG8kEHqoZBJIb
	9Bs1AmTVcv786sn6HtsD8eg7G++zo4Aa7j9mfHp7WhRFd3HGH62ccMgPBrMG88oJV3sEoW
	ZkcjlyO2D1dQ1IxYj7lDzdyS3m45PvJX0BSm96e+JwNnu5rXnkAhbeZf/BicBazZeFUuSE
	k2nDHc6J5+kCgTupZ3rHWxmUUMfcq5i8KX2c9tTu3JySKNrBMpQw+ydyDpYKIDfdzXEH2A
	pt2LqMThpE9oDgkyiUE+EzkZuFMf717BdmaJhTWCZIyeqCPQJgNeByLwe8heXg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796321190;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:  content-transfer-encoding:content-transfer-encoding;
	bh=6ocX5Z0DBUU+p4lkYHJU5YqO5JvCSvzwpnwOvS1aFZw=;
	b=yM35bq5qe/M3R43wEeo7cDyh3u72QZrUxEMPCG2OyD1MBWqREri+5+kzxoEPlebiy7XUrC
	5IyOmVF3MG/pq5Cg==
From: "tip-bot2 for Pratik R. Sampat" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: x86/sev] x86/sev: Add Enhanced SMT Protection fields to the VMSA
Cc: "Pratik R. Sampat" <prsampat@amd.com>,
 "Borislav Petkov (AMD)" <bp@alien8.de>,
 Tom Lendacky <thomas.lendacky@amd.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179632118876.1190409.5434353420271642332.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the x86/sev branch of tip:

Commit-ID:     8509996df26124d9c36fad4d1541115c31036876
Gitweb:        https://git.kernel.org/tip/8509996df26124d9c36fad4d1541115c310=
36876
Author:        Pratik R. Sampat <prsampat@amd.com>
AuthorDate:    Tue, 17 Nov 2026 17:56:58=20
Committer:     Borislav Petkov (AMD) <bp@alien8.de>
CommitterDate: Thu, 03 Dec 2026 09:32:36 -08:00

x86/sev: Add Enhanced SMT Protection fields to the VMSA

Enhanced SMT Protection (ESMTP) adds two VMSA fields that carry an SEV-SNP
vCPU's co-residency policy. VCPU_ID identifies the vCPU within the guest and
VCPU_SIBLING_MASK selects which of its peers it may share a physical core
with. Two ESMTP vCPUs of the same guest are legal siblings when their
VCPU_SIBLING_MASK values match and their VCPU_IDs agree outside that mask.

Add both fields to struct sev_es_save_area so that the guest can
populate them in the AP VMSAs it builds and the hypervisor can populate
them in the VMSAs it builds.

Refer to the AMD64 APM Vol 2, section "AMD64 Enhanced SMT Protection".

Signed-off-by: Pratik R. Sampat <prsampat@amd.com>
Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
Reviewed-by: Tom Lendacky <thomas.lendacky@amd.com>
Link: https://lore.kernel.org/r/cover.1794935627.git.prsampat@amd.com
---
 arch/x86/include/asm/svm.h | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/arch/x86/include/asm/svm.h b/arch/x86/include/asm/svm.h
index 83fd49b..aceb405 100644
--- a/arch/x86/include/asm/svm.h
+++ b/arch/x86/include/asm/svm.h
@@ -486,6 +486,11 @@ struct sev_es_save_area {
 	u8 fpreg_x87[80];
 	u8 fpreg_xmm[256];
 	u8 fpreg_ymm[256];
+	u8 reserved_0x670[560];
+
+	/* Enhanced SMT Protection */
+	u32 vcpu_id;
+	u32 vcpu_sibling_mask;
 } __packed;
=20
 struct ghcb_save_area {
@@ -558,7 +563,7 @@ struct vmcb {
=20
 #define EXPECTED_VMCB_SAVE_AREA_SIZE		744
 #define EXPECTED_GHCB_SAVE_AREA_SIZE		1032
-#define EXPECTED_SEV_ES_SAVE_AREA_SIZE		1648
+#define EXPECTED_SEV_ES_SAVE_AREA_SIZE		2216
 #define EXPECTED_VMCB_CONTROL_AREA_SIZE		1024
 #define EXPECTED_GHCB_SIZE			PAGE_SIZE
=20
@@ -593,6 +598,7 @@ static inline void __unused_size_checks(void)
 	BUILD_BUG_RESERVED_OFFSET(sev_es_save_area, 0x320);
 	BUILD_BUG_RESERVED_OFFSET(sev_es_save_area, 0x380);
 	BUILD_BUG_RESERVED_OFFSET(sev_es_save_area, 0x3f0);
+	BUILD_BUG_RESERVED_OFFSET(sev_es_save_area, 0x670);
=20
 	BUILD_BUG_RESERVED_OFFSET(ghcb_save_area, 0x0);
 	BUILD_BUG_RESERVED_OFFSET(ghcb_save_area, 0xcc);
