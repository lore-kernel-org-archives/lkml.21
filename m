Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415990;
	b=5mbeHztpQwndMzfi5t8Q5yJleZg9z9ASVX14FKZJF7Yf8bBENyk8cAilWslZF2f39Q6P
	 oqSOBnEBJO0hCwkMrajAFIb4+XsyGGhLxnn7sHm7Mo3m0SGQTHE5lDRyuvgMpVCOVZTkj
	 DFP0yS0Q9YCMxQaSunSZ+mbHZOjcOOOPEfH+GWexDpDV1LE+VzopdEUVBHT39U24y011j
	 KcXIMjcey6dmT1Aicy19CilhS7960GeBSSoxOv80h+hC3tu7+U715Gj09cCe8j9ahIhdJ
	 6+Xy1nS3uUT7e925ETdd+u35oDkOT+zoyFSU/Nj7pFuKknxyv5Ai/clyxuV5TsOC8uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415990;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=lt4J3OyKETneLoXls2BmsW9fQoCNSGi/J4qQimKRZnI=;
	b=c9g3PpFk8oYaaJODPQrSYKfzkaSgkF9AGsaVRgO+NCLA3ikl4339W25Qi59TGcZfeSb4
	 WeIBGGFr9tBT27pQuDa0Ef3kXt/enV/uogb6tykGOB53PAN55Ws2xy24BZBJ8SInidUWn
	 eSY6jDYYXwDmr1Vk+6/YEAr4ve+O6Z3K0IsY2KEaKK3MFXBob6JQlLoikM0sVCMXoMdLK
	 kaIDsM/yFe85Pq4UGZS7r45ARfzgcz3ktOjvt3q8N8Dwr+FMegyd8f5coxz9PjmFJn3AH
	 oY2yy/vuNozRVbNTpgIawnG/Ezg/54ov/sjh2wRn85/j8yFOGhwvA8zhs/GddGNtdow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=AA+Otox+;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=O44rBCvK;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BD0C606A68C;
	Wed, 16 Dec 2026 10:13:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BD0C606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=AA+Otox+;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=O44rBCvK
Date: Wed, 16 Dec 2026 10:13:06 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797415986;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lt4J3OyKETneLoXls2BmsW9fQoCNSGi/J4qQimKRZnI=;
	b=AA+Otox+vKyOEkyiYnY26tH+DUr233Zysl3Amg7oEYlk7Q/meKWlu/TqSuj9kXpJDhz1lh
	jTtmONk4zp4gUHHXUq5wAYNVLLZpSZTb11aO6QUaG9SCSgwTidoFCscQbWKpq/+4dvDqgf
	5EpYpiVpBhJLbz0r2fZpl4LDpbdB60s7rnuQiEEgLZhN6YcBX/z8P1TgrJAYsg5DrVEMJz
	GFbuM1Un6QDu6LduqLGdaeIzKvo/jYn+NSCtQWf8vYXtNxWDjZvnoE833ee7YGEeBjjWlI
	XPWIZQ1KsQzH9b2e6oUsZ9Q8M5XXlHlbIU/tBhF1OukGT1RSNdVzxQACLbUZMA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797415986;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lt4J3OyKETneLoXls2BmsW9fQoCNSGi/J4qQimKRZnI=;
	b=O44rBCvKaWD1ethh6zyshbQVaFozY3FJTRSpWmkTW+TLX5PDqp8NKlKA14peSMVAu/n6LK
	hhdZKgrmYRgJwVBQ==
From: "tip-bot2 for Zide Chen" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: perf/core] perf/x86/intel/uncore: Program upper dword in generic ops
Cc: Zide Chen <zide.chen@intel.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Dapeng Mi <dapeng1.mi@linux.intel.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261215193523.985078-9-zide.chen@intel.com>
References: <20261215193523.985078-9-zide.chen@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179741598629.3929465.12991012046406134489.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/core branch of tip:

Commit-ID:     9e8faef39d1337f653916221a0e028da3da8ceb8
Gitweb:        https://git.kernel.org/tip/9e8faef39d1337f653916221a0e028da3da=
8ceb8
Author:        Zide Chen <zide.chen@intel.com>
AuthorDate:    Tue, 15 Dec 2026 12:35:17 -07:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Wed, 16 Dec 2026 09:55:36 +01:00

perf/x86/intel/uncore: Program upper dword in generic ops

Generic MMIO and PCI {enable,disable}_event() callbacks only write to
the lower 32 bits of counter control registers, truncating DMR MMIO
events that use config bits 32 and up, and forcing extra custom ops
on other types that support 64-bit registers.

Add uncore_box_has_ext_event_ctl() to check whether a box supports
upper control dwords: event_mask_ext indicates that the type supports
it, while ctl_offs8 serves as a safety guard against clobbering
neighboring registers on 4-byte stride units.

Add uncore_{pci,mmio}_{write,clear}_event_ctl() helpers and use them
in the generic PCI and MMIO ops to safely write and clear the upper 32
bits. Fixed counters keep the plain 32-bit clear in the MMIO disable
path, mirroring the fixed counter special case in the MMIO enable path.

This fixes the truncation on DMR MMIO, allows custom ops like
spr_uncore_pci_ops to be dropped, and handles 64-bit control registers
in a generic way for any type that sets both ctl_offs8 and event_mask_ext.

Signed-off-by: Zide Chen <zide.chen@intel.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
Link: https://patch.msgid.link/20261215193523.985078-9-zide.chen@intel.com
---
 arch/x86/events/intel/uncore.h           | 44 +++++++++++++++++++++++-
 arch/x86/events/intel/uncore_discovery.c | 15 ++++----
 2 files changed, 53 insertions(+), 6 deletions(-)

diff --git a/arch/x86/events/intel/uncore.h b/arch/x86/events/intel/uncore.h
index c889493..e8a864f 100644
--- a/arch/x86/events/intel/uncore.h
+++ b/arch/x86/events/intel/uncore.h
@@ -338,6 +338,50 @@ unsigned uncore_pci_perf_ctr(struct intel_uncore_box *bo=
x, int idx)
 	return idx * 8 + box->pmu->type->perf_ctr;
 }
=20
+static inline bool uncore_box_has_ext_event_ctl(struct intel_uncore_box *box)
+{
+	return box->pmu->type->ctl_offs8 && box->pmu->type->event_mask_ext;
+}
+
+static inline void uncore_pci_write_event_ctl(struct intel_uncore_box *box,
+					      struct hw_perf_event *hwc, u64 config)
+{
+	/* Upper dword first so the counter does not use stale filters. */
+	if (uncore_box_has_ext_event_ctl(box))
+		pci_write_config_dword(box->pci_dev, hwc->config_base + 4,
+				       upper_32_bits(config));
+	pci_write_config_dword(box->pci_dev, hwc->config_base,
+			       lower_32_bits(config));
+}
+
+static inline void uncore_pci_clear_event_ctl(struct intel_uncore_box *box,
+					      struct hw_perf_event *hwc)
+{
+	/* Stop the counter before clearing upper dword filters. */
+	pci_write_config_dword(box->pci_dev, hwc->config_base, 0);
+	if (uncore_box_has_ext_event_ctl(box))
+		pci_write_config_dword(box->pci_dev, hwc->config_base + 4, 0);
+}
+
+static inline void uncore_mmio_write_event_ctl(struct intel_uncore_box *box,
+					       struct hw_perf_event *hwc, u64 config)
+{
+	/* Upper dword first so the counter does not use stale filters. */
+	if (uncore_box_has_ext_event_ctl(box))
+		writel(upper_32_bits(config),
+		       box->io_addr + hwc->config_base + 4);
+	writel(lower_32_bits(config), box->io_addr + hwc->config_base);
+}
+
+static inline void uncore_mmio_clear_event_ctl(struct intel_uncore_box *box,
+					       struct hw_perf_event *hwc)
+{
+	/* Stop the counter before clearing upper dword filters. */
+	writel(0, box->io_addr + hwc->config_base);
+	if (uncore_box_has_ext_event_ctl(box))
+		writel(0, box->io_addr + hwc->config_base + 4);
+}
+
 static inline unsigned uncore_msr_box_offset(struct intel_uncore_box *box)
 {
 	struct intel_uncore_pmu *pmu =3D box->pmu;
diff --git a/arch/x86/events/intel/uncore_discovery.c b/arch/x86/events/intel=
/uncore_discovery.c
index 4387764..31b65d2 100644
--- a/arch/x86/events/intel/uncore_discovery.c
+++ b/arch/x86/events/intel/uncore_discovery.c
@@ -609,19 +609,17 @@ void intel_generic_uncore_pci_enable_box(struct intel_u=
ncore_box *box)
 static void intel_generic_uncore_pci_enable_event(struct intel_uncore_box *b=
ox,
 					    struct perf_event *event)
 {
-	struct pci_dev *pdev =3D box->pci_dev;
 	struct hw_perf_event *hwc =3D &event->hw;
=20
-	pci_write_config_dword(pdev, hwc->config_base, hwc->config);
+	uncore_pci_write_event_ctl(box, hwc, hwc->config);
 }
=20
 void intel_generic_uncore_pci_disable_event(struct intel_uncore_box *box,
 					    struct perf_event *event)
 {
-	struct pci_dev *pdev =3D box->pci_dev;
 	struct hw_perf_event *hwc =3D &event->hw;
=20
-	pci_write_config_dword(pdev, hwc->config_base, 0);
+	uncore_pci_clear_event_ctl(box, hwc);
 }
=20
 u64 intel_generic_uncore_pci_read_counter(struct intel_uncore_box *box,
@@ -708,7 +706,7 @@ void intel_generic_uncore_mmio_enable_event(struct intel_=
uncore_box *box,
 		return;
 	}
=20
-	writel(hwc->config, box->io_addr + hwc->config_base);
+	uncore_mmio_write_event_ctl(box, hwc, hwc->config);
 }
=20
 void intel_generic_uncore_mmio_disable_event(struct intel_uncore_box *box,
@@ -719,7 +717,12 @@ void intel_generic_uncore_mmio_disable_event(struct inte=
l_uncore_box *box,
 	if (!box->io_addr)
 		return;
=20
-	writel(0, box->io_addr + hwc->config_base);
+	if (uncore_pmc_fixed(hwc->idx)) {
+		writel(0, box->io_addr + hwc->config_base);
+		return;
+	}
+
+	uncore_mmio_clear_event_ctl(box, hwc);
 }
=20
 static struct intel_uncore_ops generic_uncore_mmio_ops =3D {
