Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797049173;
	b=Jxe/V/wKGIxfEzX7qWS+Plvw/LLOvc6wF+748hHxWs8HBvcbeoPR4w3QcuzJJ4HtJ5Tt
	 odmyrt0k6DeQP34B38JaDu+FCQHzuWeJbmsAxGTbob0BfugaMomQ88Vm5eNWzyZy9raqX
	 GT7HVR7msCAAgAKqVY9llbzncNzD4Aq71pUCZR7jWD7NaiqrVW3BJ+so6Apj1wUe7f2Du
	 yEYYIzkLfYQzengCMlcsTFe+SSTQFzIT51g02QeMHtLEMOTFbvoujey3gdP0gYzj4CjOd
	 T0w1xAKPhTBoVKvc2RMhrmMzm14GjEvSQ++I+IDFOAI7lT+TKSXEXo8+yFiFEcGOT3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797049173;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=Uw5aJuo5YQrgciEn3tzO/qjCnVJ/aZrKh1FYJ2Mvsac=;
	b=Sp5LyZacy2dQCrELdGJiDtw+h9GXy4voTGI2OHopge1wGuEYvlknupOe3Y8shFKyvfBa
	 YvFZI2qBMZ646SgNWL3ph14YfIpbNaJTP1Z36qkjPZOm/Npk6/UZqBwOinMLtOtrkvTOS
	 wLZ89VNrX0iPZ+J9bS6RbKVak3/WlJDj7ZNQqjD4K5jTlgKQAk4Fo66Zx9f1gqvy/ooXk
	 raLAT5L4EacGkyAF5SxtZXj8Fs1qShPLaAOIrHgKfGWTbdImnmTPIWrbKqklLOhNquJTF
	 TPnRsZ5cFvlgEzUU+mmq7JZu/FSw1fdpjo5qpMdwD+ccYCtDJC+2arVJ7XT3Qu4wGcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=xQEhn2TS;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=dDK5LhxZ;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 576CD606A31D;
	Sat, 12 Dec 2026 04:19:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 576CD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=xQEhn2TS;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=dDK5LhxZ
Date: Sat, 12 Dec 2026 04:19:29 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797049170;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Uw5aJuo5YQrgciEn3tzO/qjCnVJ/aZrKh1FYJ2Mvsac=;
	b=xQEhn2TSMn8T1Hu2eOjjZV1CNrWAHdpzJ4XD+jtjBSFgEgqdZFww3Vu7z4kW/hQs+gRbal
	ksXhblB8a98hxhfkxKoMLKNBz6Ob5kGASF2SVyfC6wMwZwFfezdByV890L3gbd5yrQEn04
	5d9ByaIAYnbjVBCcG+FFuYid61GqQr6umz80zsOu+yELioW6YgbxADYmSlRydHN8679gKg
	pUbnRiHvqD8KJjCjMgJ7Efwtv61P5LPfKZCDmTvOh7d6rb4SEYp4tLdxL6lYmcSLhUKCJ1
	Wc9Yh5J7oYYrnd6VlOKkKJkRMalNnYqK3cR3jOiCM2kF+XCRdvDFjcfgxP16BQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797049170;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Uw5aJuo5YQrgciEn3tzO/qjCnVJ/aZrKh1FYJ2Mvsac=;
	b=dDK5LhxZ9sChiMmxj92HIIfYbuOr/88z9K5NZR+ZRiQl46ham2Kc+rHsBp6S5yufs9bI1n
	2uGF6FWRUg8SjKCQ==
From: "tip-bot2 for Tony Luck" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: x86/cache] x86/cpuid: Define Intel RDT enumeration leaves
Cc: Tony Luck <tony.luck@intel.com>, "Borislav Petkov (AMD)" <bp@alien8.de>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <axw_cRam-BZt4V--@agluck-desk3>
References: <axw_cRam-BZt4V--@agluck-desk3>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179704916941.3375513.15749383178821949721.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the x86/cache branch of tip:

Commit-ID:     4eda883fd24d2c663211d61c23f9daa8fc8ef98f
Gitweb:        https://git.kernel.org/tip/4eda883fd24d2c663211d61c23f9daa8fc8=
ef98f
Author:        Tony Luck <tony.luck@intel.com>
AuthorDate:    Fri, 11 Dec 2026 10:22:41 -08:00
Committer:     Borislav Petkov (AMD) <bp@alien8.de>
CommitterDate: Fri, 11 Dec 2026 19:54:04 -08:00

x86/cpuid: Define Intel RDT enumeration leaves

Intel RDT monitoring and allocation use separate symmetric and asymmetric
CPUID leaves. The symmetric leaf numbers are also hard-coded in resctrl.

Define constants for all four leaves and use the symmetric monitoring and
allocation constants instead of numeric leaf values.

  [ bp: Drop unused defines for now. ]

Signed-off-by: Tony Luck <tony.luck@intel.com>
Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
Link: https://patch.msgid.link/axw_cRam-BZt4V--@agluck-desk3
---
 arch/x86/include/asm/cpuid/types.h    | 2 ++
 arch/x86/kernel/cpu/resctrl/core.c    | 4 ++--
 arch/x86/kernel/cpu/resctrl/monitor.c | 2 +-
 3 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/arch/x86/include/asm/cpuid/types.h b/arch/x86/include/asm/cpuid/=
types.h
index 3d0e611..32c65e5 100644
--- a/arch/x86/include/asm/cpuid/types.h
+++ b/arch/x86/include/asm/cpuid/types.h
@@ -28,6 +28,8 @@ enum cpuid_regs_idx {
 #define CPUID_LEAF_MWAIT	0x05
 #define CPUID_LEAF_DCA		0x09
 #define CPUID_LEAF_XSTATE	0x0d
+#define CPUID_LEAF_RDT_M	0x0f
+#define CPUID_LEAF_RDT_A	0x10
 #define CPUID_LEAF_TSC		0x15
 #define CPUID_LEAF_FREQ		0x16
 #define CPUID_LEAF_TILE		0x1d
diff --git a/arch/x86/kernel/cpu/resctrl/core.c b/arch/x86/kernel/cpu/resctrl=
/core.c
index bd6c870..21b200c 100644
--- a/arch/x86/kernel/cpu/resctrl/core.c
+++ b/arch/x86/kernel/cpu/resctrl/core.c
@@ -188,7 +188,7 @@ static __init bool __get_mem_config_intel(struct rdt_reso=
urce *r)
 	union cpuid_0x10_x_edx edx;
 	u32 ebx, ecx, max_delay;
=20
-	cpuid_count(0x00000010, 3, &eax.full, &ebx, &ecx, &edx.full);
+	cpuid_count(CPUID_LEAF_RDT_A, 3, &eax.full, &ebx, &ecx, &edx.full);
 	hw_res->num_closid =3D edx.split.cos_max + 1;
 	max_delay =3D eax.split.max_delay + 1;
=20
@@ -256,7 +256,7 @@ static void rdt_get_cache_alloc_cfg(int idx, struct rdt_r=
esource *r)
 	union cpuid_0x10_x_edx edx;
 	u32 ebx, default_ctrl;
=20
-	cpuid_count(0x00000010, idx, &eax.full, &ebx, &ecx.full, &edx.full);
+	cpuid_count(CPUID_LEAF_RDT_A, idx, &eax.full, &ebx, &ecx.full, &edx.full);
 	hw_res->num_closid =3D edx.split.cos_max + 1;
 	r->cache.cbm_len =3D eax.split.cbm_len + 1;
 	default_ctrl =3D BIT_MASK(eax.split.cbm_len + 1) - 1;
diff --git a/arch/x86/kernel/cpu/resctrl/monitor.c b/arch/x86/kernel/cpu/resc=
trl/monitor.c
index b2f46aa..1f8dbb7 100644
--- a/arch/x86/kernel/cpu/resctrl/monitor.c
+++ b/arch/x86/kernel/cpu/resctrl/monitor.c
@@ -446,7 +446,7 @@ int __init rdt_get_l3_mon_config(struct rdt_resource *r)
 	u32 num_rmid;
=20
 	/* Resource monitoring leaf is 0xf. L3 monitoring details in subleaf 1 */
-	cpuid_count(0xf, 1, &eax, &ebx, &ecx, &edx);
+	cpuid_count(CPUID_LEAF_RDT_M, 1, &eax, &ebx, &ecx, &edx);
 	mbm_offset =3D eax & GENMASK(7, 0);
 	rdt_l3_mon_scale =3D ebx;
 	num_rmid =3D ecx + 1;
