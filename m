Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415988;
	b=TE3NlXyj3xe8i2pUcaS0CWsrKqx1LPUx+T6DTdNDk47KRprTltdOY3JDwz2M6lHOhiKU
	 GH9rROa20IQOv2HqHotMIGA4C2QBUDDKAJ1Xui5QRsNgPJVNGKSCkdsfgn0x0Fr4ngTvR
	 ABC5JPihGCf9prPGPNaijJj3KCT3dkmPZ+rbI1biSXrw1yM2seX5gp5p91GpfIlAjR6Yh
	 RxsrXmtik8SW+if2Sar5sdf2QTWT+pMB6qDhcwcuFRrypmvVJ/lKzXUbUR0S4bNZcW4Zg
	 N5Vt6mJL5C4HvkjhZs+atf3vfYi2SFJQKoz5BmxbNy3Dydu91s4Gz4AAFVUifVhFesA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415988;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=cQhKlCIAj80GaY8mPvEwOYjgEtb7PN3fFLC+XIZmCww=;
	b=u1VkwnuvEpvsJtIyqUCUASbt9PreqSCcAaODdkzLrxKTIVUodtKdOyRdXGvHa6OcMxPh
	 UIxxNbMoeHdxLWxk4bfVGb/80g6AbNZ0wKv6N0b3tyz5nAqHUIUQ5TjX807Y0IIUt+MdC
	 ooZ2bozatP9jJ6iXx/m6Oo26qQjNOJm+C5/dftpHgCEvaVSQ/Jm8qSrNjQKXPjURX7twE
	 2XqaDbwzaIjajpOeKPsY0zdQhaa4vZoOwXahUPC2P9ZnsvjkxQH22A1Ma9jI5uHjc7USG
	 I5P/PMa796uSPrwLGFt25gNrh9QjlOyiNy0ygcitcHE031NoajuOl77O+olDS9th6wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=4jhZg9UG;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=LMmL32dy;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D185B606A697;
	Wed, 16 Dec 2026 10:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D185B606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=4jhZg9UG;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=LMmL32dy
Date: Wed, 16 Dec 2026 10:13:01 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797415982;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cQhKlCIAj80GaY8mPvEwOYjgEtb7PN3fFLC+XIZmCww=;
	b=4jhZg9UGcgC7K1lTZJU5NUoGRf7zg7zykTfvvX7CxQWEDntCX8aKeqjbgLITycZ/rBowzh
	BTFqEHXMwq+OdDGb69FKGWj3xUDr1Zf3AlrgSsAXmKLx4GganXzhOFOiBELcvJoMUsxJSH
	T4Z5L9RSZy6/arjzZvMB/Ehd4QAOUl5o/2abFEJQGr4kYHQwEk5AMj8WxksPRqSpmnWa9K
	LbOBkujfSW4hAtdJCOcvtfURyDGGKFP95zmE7yhyWVi/bLLMLW0oS7rcNrBL/6a/jdyx10
	gRJxlnjda6FDB4oaayN1TRWCL2Mh05XvZ/cK/+rWelfqIIIEWWNpgwhsnDxzrw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797415982;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cQhKlCIAj80GaY8mPvEwOYjgEtb7PN3fFLC+XIZmCww=;
	b=LMmL32dypF2/1IFlZSpmuHRdZOpPGJQSw5locLt/PwQSeCs/r2yIQYati48LztEDjmSheS
	N82kLCLDoW70CBBw==
From: "tip-bot2 for Dapeng Mi" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: perf/core] perf/x86/intel: Fix draining of un-overflowed PEBS
 buffer in PMI handler
Cc: Sashiko <sashiko-bot@kernel.org>, Dapeng Mi <dapeng1.mi@linux.intel.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261118031453.1353625-19-dapeng1.mi@linux.intel.com>
References: <20261118031453.1353625-19-dapeng1.mi@linux.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179741598108.3929465.9943978830011790531.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/core branch of tip:

Commit-ID:     ee3e19e7f779ece55462919247922f0bf61361f3
Gitweb:        https://git.kernel.org/tip/ee3e19e7f779ece55462919247922f0bf61=
361f3
Author:        Dapeng Mi <dapeng1.mi@linux.intel.com>
AuthorDate:    Wed, 18 Nov 2026 11:14:47 +08:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Wed, 16 Dec 2026 09:55:44 +01:00

perf/x86/intel: Fix draining of un-overflowed PEBS buffer in PMI handler

When a regular counter which is read by a PEBS counter-event group
overflows, handle_pmi_common() drains the pending PEBS records to
ensure the stale counter snapshots are processed before handling the
counter's overflow. Currently this is done by invoking the
x86_pmu_drain_pebs() static call with a non-NULL regs argument.

This is incorrect. At this point the PEBS buffer has not reached its
interrupt threshold yet (a real PEBS buffer overflow would have
already been handled earlier), and the PMI being serviced belongs to
the regular counter, not to the PEBS events. With a non-NULL regs,
the drained records are processed with perf_event_overflow(), which
charges a PMI to the PEBS events via __perf_event_account_interrupt().
These spurious interrupt counts may falsely trigger the PMI throttling
and unexpectedly disable the PEBS events.

Call intel_pmu_drain_pebs_buffer() instead. It passes a NULL regs to
x86_pmu_drain_pebs(), so the records are emitted with
perf_event_output(), which skips the overflow handling and throttle
accounting.

Fixes: e02e9b0374c3 ("perf/x86/intel: Support PEBS counters snapshotting")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261118031453.1353625-19-dapeng1.mi@linux.int=
el.com
---
 arch/x86/events/intel/core.c | 2 +-
 arch/x86/events/intel/ds.c   | 8 ++++++++
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/arch/x86/events/intel/core.c b/arch/x86/events/intel/core.c
index f514c2d..bf10ed5 100644
--- a/arch/x86/events/intel/core.c
+++ b/arch/x86/events/intel/core.c
@@ -4045,7 +4045,7 @@ static int handle_pmi_common(struct pt_regs *regs, u64 =
status)
 		 * The PEBS buffer has to be drained before handling the A-PMI
 		 */
 		if (is_pebs_counter_event_group(event))
-			static_call(x86_pmu_drain_pebs)(regs, &data);
+			intel_pmu_drain_pebs_buffer();
=20
 		last_period =3D event->hw.last_period;
=20
diff --git a/arch/x86/events/intel/ds.c b/arch/x86/events/intel/ds.c
index b733b58..56f5ac9 100644
--- a/arch/x86/events/intel/ds.c
+++ b/arch/x86/events/intel/ds.c
@@ -1262,6 +1262,14 @@ unlock:
 	return 1;
 }
=20
+/*
+ * Drain the pending PEBS buffer for the current CPU.
+ * This helper should only be used to drain a PEBS buffer which
+ * hasn't overflowed yet, e.g. on a context switch with large PEBS,
+ * because the NULL regs argument passed to x86_pmu_drain_pebs()
+ * makes the records be processed with perf_event_output() rather
+ * than perf_event_overflow().
+ */
 void intel_pmu_drain_pebs_buffer(void)
 {
 	struct cpu_hw_events *cpuc =3D this_cpu_ptr(&cpu_hw_events);
