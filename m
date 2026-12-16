Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415991;
	b=Tfb4yeVsqBrXlLMXtkRVKVMxeJO4n+XqlwQD4za9ErWgJYHKs9ccANCP8NFyJExHjv9k
	 Aa3gMuxSnsZxmJdUUi9NL+E1Uf3MnAa52eB731P2w2TZXrmm+KBagDSf/YL+v4iHMncuT
	 KaHKLZk5fqL0HDMxNi6aYuB9rNdp0KYX37fBgi1tBOY84zkkeNjZvCwYr7ieeZFALzqv6
	 qK3MfGFMtFvINq0MN7sqnMABjd9WbwG0OyVVcZcp7/Z5NGnq7bABBYjQ9mvEmp9an6bvZ
	 y8B90OJGXJMHJuM+UihxfDQACaL5BvxExJ8+Cdy6/Erdwxe/NoXwbH3aqKPRfjVLTRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415991;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=mHXaWvBVvVfcMrO+wlTCEdgxhpXPzULqNlvgYPTdNp0=;
	b=Xe4uYizcZIKYv3sNhHZwNgmd9iBm7L0PG5gNg+oxs19DNP/AzYlFMATPkritekX9Yer+
	 Fd4ubGklbnIpZNVIISGIFK1LDzfoUPOdG++FbxAhAbAEnI5RKRrx+g8uL1/2RFr8oIXOm
	 Iavurwqe4Reb4IUfiY+FA6BO+sYnO8FwjpwWKYzIgNvN1vwAIphxs/gVAbAPCBcWBb7pi
	 HJLzpJ40Arv2a0zLVmM6iP3lvhpcwgXn6Etzsmg5daZj44EUB666pVVMqfM1xJhAQJywB
	 TjA6RieuFldIaSyL9VnPS6XDBZNdRQrG1FwFsdj5xac5StEJzJ457eBUjYtnaO2ds9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="1Cath/9l";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="mnTum/VG";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6AA860A2614;
	Wed, 16 Dec 2026 10:13:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6AA860A2614
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=1Cath/9l;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=mnTum/VG
Date: Wed, 16 Dec 2026 10:13:06 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797415987;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mHXaWvBVvVfcMrO+wlTCEdgxhpXPzULqNlvgYPTdNp0=;
	b=1Cath/9l5kraOmekuhRd5xnrwbYIGJYdy5HIV8ophsZKfXsUwIhuC6QOpjjRM0YxkmlA5y
	98mRdng0LAKsU2JayMECKgSXHPdYmLoC6dkiaj9U+n4PA7beKIYoRlByuX94D1pHGP9DPd
	qczhi82CKvMpFL4c/+Rki5ReRXZx8ngt+y5DHqwR0GQCW0DpDOHDhcyVZ68HdwJv+tcuiX
	1m2G8LzP2QkNszIPOEUTdzu1sCOleQSaLkycP76SSJ9u7o2UJdgreJTOXisTqKOZ5Swb7k
	8F+vqEgtfPSAIxuQO4LZwi6PUFeqAnEOQSRVgwDRNGjxsD5knn4mLkMn5SO1Dw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797415987;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mHXaWvBVvVfcMrO+wlTCEdgxhpXPzULqNlvgYPTdNp0=;
	b=mnTum/VGkRkAW8UEAdW0OGp3VY9uD/+1cRhN2Lrl8lZmmPCBVPrNnn3P1j+CQqvGG0yAt1
	uw56dZzu4MqvNqAA==
From: "tip-bot2 for Zide Chen" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: perf/core] perf/x86/intel/uncore: Drop spr_uncore_mmio_ops for
 generic MMIO
Cc: Zide Chen <zide.chen@intel.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Dapeng Mi <dapeng1.mi@linux.intel.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261215193523.985078-7-zide.chen@intel.com>
References: <20261215193523.985078-7-zide.chen@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179741598696.3929465.2306699168544415939.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/core branch of tip:

Commit-ID:     7f8557968ae07441882246cb8c1705cd19ee6ee9
Gitweb:        https://git.kernel.org/tip/7f8557968ae07441882246cb8c1705cd19e=
e6ee9
Author:        Zide Chen <zide.chen@intel.com>
AuthorDate:    Tue, 15 Dec 2026 12:35:15 -07:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Wed, 16 Dec 2026 09:55:36 +01:00

perf/x86/intel/uncore: Drop spr_uncore_mmio_ops for generic MMIO

Under the discovery PMON architecture, programmable counters count as
long as the box is unfrozen via the box control register and a valid
event encoding is programmed.

However, fixed counters have no event select or unit mask fields, and
require the enable bit (GENERIC_PMON_CTL_EN, bit 22) to be set to
start counting.

Move fixed counter handling into intel_generic_uncore_mmio_enable_event(),
making spr_uncore_mmio_enable_event() and spr_uncore_mmio_ops redundant.
Because GENERIC_PMON_CTL_EN is the same bit (bit 22) as SNBEP_PMON_CTL_EN,
IMC types behave exactly as before. Drop spr_uncore_mmio_ops and let IMC
types inherit generic MMIO ops from discovery.

No functional change intended.

Signed-off-by: Zide Chen <zide.chen@intel.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
Link: https://patch.msgid.link/20261215193523.985078-7-zide.chen@intel.com
---
 arch/x86/events/intel/uncore_discovery.c |  5 ++++-
 arch/x86/events/intel/uncore_discovery.h |  1 +-
 arch/x86/events/intel/uncore_snbep.c     | 28 +-----------------------
 3 files changed, 7 insertions(+), 27 deletions(-)

diff --git a/arch/x86/events/intel/uncore_discovery.c b/arch/x86/events/intel=
/uncore_discovery.c
index 93f5519..4387764 100644
--- a/arch/x86/events/intel/uncore_discovery.c
+++ b/arch/x86/events/intel/uncore_discovery.c
@@ -703,6 +703,11 @@ void intel_generic_uncore_mmio_enable_event(struct intel=
_uncore_box *box,
 	if (!box->io_addr)
 		return;
=20
+	if (uncore_pmc_fixed(hwc->idx)) {
+		writel(GENERIC_PMON_CTL_EN, box->io_addr + hwc->config_base);
+		return;
+	}
+
 	writel(hwc->config, box->io_addr + hwc->config_base);
 }
=20
diff --git a/arch/x86/events/intel/uncore_discovery.h b/arch/x86/events/intel=
/uncore_discovery.h
index cececf6..b5d5539 100644
--- a/arch/x86/events/intel/uncore_discovery.h
+++ b/arch/x86/events/intel/uncore_discovery.h
@@ -50,6 +50,7 @@
 #define GENERIC_PMON_CTL_EV_SEL_MASK	0x000000ff
 #define GENERIC_PMON_CTL_UMASK_MASK	0x0000ff00
 #define GENERIC_PMON_CTL_EDGE_DET	(1 << 18)
+#define GENERIC_PMON_CTL_EN		(1 << 22)
 #define GENERIC_PMON_CTL_INVERT		(1 << 23)
 #define GENERIC_PMON_CTL_TRESH_MASK	0xff000000
 #define GENERIC_PMON_RAW_EVENT_MASK	(GENERIC_PMON_CTL_EV_SEL_MASK | \
diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/unc=
ore_snbep.c
index c543228..48ee74b 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -5918,30 +5918,6 @@ static struct intel_uncore_type spr_uncore_pcu =3D {
 	.attr_update		=3D uncore_alias_groups,
 };
=20
-static void spr_uncore_mmio_enable_event(struct intel_uncore_box *box,
-					 struct perf_event *event)
-{
-	struct hw_perf_event *hwc =3D &event->hw;
-
-	if (!box->io_addr)
-		return;
-
-	if (uncore_pmc_fixed(hwc->idx))
-		writel(SNBEP_PMON_CTL_EN, box->io_addr + hwc->config_base);
-	else
-		writel(hwc->config, box->io_addr + hwc->config_base);
-}
-
-static struct intel_uncore_ops spr_uncore_mmio_ops =3D {
-	.init_box		=3D intel_generic_uncore_mmio_init_box,
-	.exit_box		=3D uncore_mmio_exit_box,
-	.disable_box		=3D intel_generic_uncore_mmio_disable_box,
-	.enable_box		=3D intel_generic_uncore_mmio_enable_box,
-	.disable_event		=3D intel_generic_uncore_mmio_disable_event,
-	.enable_event		=3D spr_uncore_mmio_enable_event,
-	.read_counter		=3D uncore_mmio_read_counter,
-};
-
 static struct uncore_event_desc spr_uncore_imc_events[] =3D {
 	INTEL_UNCORE_EVENT_DESC(clockticks,      "event=3D0x01,umask=3D0x00"),
 	INTEL_UNCORE_EVENT_DESC(cas_count_read,  "event=3D0x05,umask=3D0xcf"),
@@ -5954,8 +5930,7 @@ static struct uncore_event_desc spr_uncore_imc_events[]=
 =3D {
 };
=20
 #define SPR_UNCORE_MMIO_COMMON_FORMAT()				\
-	SPR_UNCORE_COMMON_FORMAT(),				\
-	.ops			=3D &spr_uncore_mmio_ops
+	SPR_UNCORE_COMMON_FORMAT()
=20
 static struct intel_uncore_type spr_uncore_imc =3D {
 	SPR_UNCORE_MMIO_COMMON_FORMAT(),
@@ -6719,7 +6694,6 @@ static struct intel_uncore_type dmr_uncore_imc =3D {
 	.fixed_ctr_bits		=3D 48,
 	.fixed_ctr		=3D DMR_IMC_PMON_FIXED_CTR,
 	.fixed_ctl		=3D DMR_IMC_PMON_FIXED_CTL,
-	.ops			=3D &spr_uncore_mmio_ops,
 	.format_group		=3D &dmr_imc_uncore_format_group,
 	.attr_update		=3D uncore_alias_groups,
 };
