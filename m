Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415985;
	b=bF6tEPqz3rGrW4VSn8OD4KqKOGW+4HzYnoTlmi979JUG4ISTPyRfB13CMnaHu7j6KwNb
	 LSg5GdHiAiWToVYqINQqW8LRN1B0eohFrR/NYHrk6l+gfS4fwZNfe6k2jmv7SmT+/11tU
	 P+Si5NmgLDc3oiS8fXtRKrrFHixQztoJLJr8lgdDKDbw8QQgik48Vwzg/nGQCWwS1QZEs
	 2ryAbj/mGxEJXB0Jf9WKEGSV+HhDhhRxhUphIXFDvyAYLxUIL/AnsUsMc2BDIvF/zKBbG
	 QzDarc1HfCXtevRyPOBSP8fOPi9RGdr+bCqnjMn5UihjSbhO7StQUJgJRPOmXF0/1VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415985;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=QvC6rm4IrElxoQVJPLVR7iPLVLSkP0jdsCgq9/WuDYw=;
	b=gUWjS42INTcfzxt3rn3mN+JHHei/nIpU3WkMRSqnFE7ClX2Ne6cgPfOnEYpoLMmdu5ep
	 VNfGpef7GodkLFgYRdI9JiuAXvYccSc8slS1VKOfpdaGTYgWyTMq5nk6mnkmHPtEpAbHR
	 jA68CK1eMkgYEwQ/3z4bLYqk+Xks0W8MU2QaTOmoRxHc/Ap6qx8M5e6nu2LXFnWg05Pj7
	 2lCnFVf8YBoBkvlCWCwdOl0SS6l4amLWpGu6ibCHeKe9zu0HaZ5o04ImYCVrm3xFoHbi2
	 aWe1zayLfgnnUy/DCxWMKtBxjTBjBisaHe2eTKeqSUI252zfqMa59k/RGq3x1xVk6LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=NWUMfP3Q;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=xvyphcXY;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBFDB606A322;
	Wed, 16 Dec 2026 10:13:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBFDB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=NWUMfP3Q;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=xvyphcXY
Date: Wed, 16 Dec 2026 10:13:00 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797415980;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QvC6rm4IrElxoQVJPLVR7iPLVLSkP0jdsCgq9/WuDYw=;
	b=NWUMfP3QLLKVIwflolIXmm4sZ5fWwMU0pqOkLGO+9QpeIF9/GxmUV/OskoZEyq8wTirA9D
	5Oer402UNXpNIEsqxIMctsX4+aYQ4SUoEHvVqP+phYBp2zwqOxM75EKyypR7NUQIEs70Yn
	XFYpzRr5tuh5wtk5pEn2/evAXdtYJLzmo4R4IFTF4jAjrRUTlhsvyz/UY2RkwphrBR4XRS
	3qJKguVO9H4G50O6nUEox5lSOU/RU/zXyaAW1PzsZCgcwJH4lHb8WjOdihj6ls9u8RQS4k
	K1FqRqCsSqZ5YPu/JNkLfOlJ/yOivH8VW0XgnZ8GH0o2/Wwjb60+fjikcFIHHw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797415980;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QvC6rm4IrElxoQVJPLVR7iPLVLSkP0jdsCgq9/WuDYw=;
	b=xvyphcXY6xGqvkfnLd336vM5qk+lgL/Lafx3FWgs5e8BG3N4D4KfyrD8ZqBjdZoNFNNfVX
	q9Am2Ud/7BlvzqCw==
From: "tip-bot2 for Dapeng Mi" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: perf/core] perf/x86/intel: Refresh LBR stack for LBR counter
 events in PMI handler
Cc: Sashiko <sashiko-bot@kernel.org>, Dapeng Mi <dapeng1.mi@linux.intel.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261118031453.1353625-22-dapeng1.mi@linux.intel.com>
References: <20261118031453.1353625-22-dapeng1.mi@linux.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179741598043.3929465.777112827398286698.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/core branch of tip:

Commit-ID:     13358c649a350a25f743752c5650c5a9dbad0848
Gitweb:        https://git.kernel.org/tip/13358c649a350a25f743752c5650c5a9dba=
d0848
Author:        Dapeng Mi <dapeng1.mi@linux.intel.com>
AuthorDate:    Wed, 18 Nov 2026 11:14:50 +08:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Wed, 16 Dec 2026 09:55:45 +01:00

perf/x86/intel: Refresh LBR stack for LBR counter events in PMI handler

When handling an LBR counter event, the raw LBR counters in the reserved
field of each LBR entry are cleared after the stack is processed and
reported to userspace. This prevents raw counter data from leaking.

However, if multiple events overflow in the same PMI, an LBR counter
event may not be the first one processed. In that case, the raw LBR
counters may already have been cleared by the previous LBR event, so the
later LBR counter event cannot read the correct values.

Refresh the LBR stack before processing an LBR counter event when
multiple events are handled in a single PMI. This restores the correct
raw LBR counter data for the event in this corner case.

This situation is rare, so the extra refresh should have negligible
performance impact.

Fixes: 33744916196b ("perf/x86/intel: Support branch counters logging")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261118031453.1353625-22-dapeng1.mi@linux.int=
el.com
---
 arch/x86/events/intel/core.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/arch/x86/events/intel/core.c b/arch/x86/events/intel/core.c
index 5f44095..9561b2e 100644
--- a/arch/x86/events/intel/core.c
+++ b/arch/x86/events/intel/core.c
@@ -3906,8 +3906,9 @@ static int handle_pmi_common(struct pt_regs *regs, u64 =
status)
 {
 	struct perf_sample_data data __uninitialized; /* optimization */
 	struct cpu_hw_events *cpuc =3D this_cpu_ptr(&cpu_hw_events);
-	int bit;
+	bool lbr_counter_cleared =3D false;
 	int handled =3D 0;
+	int bit;
=20
 	inc_perf_irq_stat();
=20
@@ -4080,12 +4081,19 @@ static int handle_pmi_common(struct pt_regs *regs, u6=
4 status)
 		perf_sample_data_init(&data, 0, last_period);
=20
 		if (has_branch_stack(event)) {
-			if (!cpuc->lbr_stack_live) {
+			/*
+			 * Re-read the LBR stack if it no longer holds the live state,
+			 * or if an earlier LBR event already cleared the raw counters
+			 * that this event needs.
+			 */
+			if (!cpuc->lbr_stack_live ||
+			    (lbr_counter_cleared && is_branch_counters_group(event))) {
 				intel_pmu_lbr_read(cpu_lbr_stack(cpuc),
 						   cpuc->lbr_counters);
 				cpuc->lbr_stack_live =3D true;
 			}
 			intel_pmu_lbr_save_brstack(&data, cpuc, event);
+			lbr_counter_cleared =3D true;
 		}
=20
 		x86_pmu_clear_perf_regs(regs);
