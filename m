Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415988;
	b=aIBEbKlsiHF2VjtyZMFPWmezhSXCc9BdEYIABSkwMNfgM1WznuHS9BUzxxbci0GOkWmO
	 05ob//EOr8GXdwWautd/ej3Gbzq9nemTtFdO9kxFvBaGHuR4yhYQ0FZaXZEhSWjFFZxrs
	 XWCPk3M3Wlbf8AU4QvvA8ggoL2UZmbe0TL6fySJAVMQadUaU5eFXFQR1VkEedQ5JiK+G8
	 NPE9QgGo9OQhTbzfgNLlP697+f3i/BKOMUX3DCtRRkaIKrP9wB4P5UqPv5wEKQ5c4rSI7
	 4jSyuJxkIgaiTlZK0tXlJqUFltBH2LnALydX/GuK0ZJOpHOUjJ6XemaeXUoRTN+CG/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415988;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=eHd8IIJr5V7ZfzhT8llWt9x5zBM0UJvTOspA+RpuYo4=;
	b=sypDavg9cdljRcgcpk3K6CGzOmySQrXJDSLdvqRMSuD4kqDAMAEidSlfFdLouXUO9KkU
	 9MG/kp0FcAlYJzAosRfrlvSkTOkNtXoD6Bgv/6xshSXJRtG8CYlNW65P2ZTZ/+ifOyNO3
	 YvrRSr0aAsmxhbDirra7bvvOH7b5Pb7/Tb+ZDCa4Ws5smqdd46hgiWpfCZzMZJu1qt1UM
	 1CbY4VOUHymU3vdYWh18S8dlzBvUcl7Cm8xb3OfRltgWOYAKoJ18/Nl6IwGKfrxSsNATq
	 pEZt+cABGxLjwd4cDADcs89pZQ4Xt/Mi0gwVZytyfHRVZ0LHzAO9NH+8M4ncUGMLO1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=3gAqZTDt;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=TzslP4ne;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EED8606A6A6;
	Wed, 16 Dec 2026 10:13:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EED8606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=3gAqZTDt;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=TzslP4ne
Date: Wed, 16 Dec 2026 10:13:01 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797415982;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=eHd8IIJr5V7ZfzhT8llWt9x5zBM0UJvTOspA+RpuYo4=;
	b=3gAqZTDtgLJ12glnoA4gFJjCMTSxsWgPTOnReuCoQ1I4szf6uvpxf0KPcc3UBnoG04bQ0/
	AbAl5Qp94vnsYLAmK7MDzc9a4EnB0JdViAnYOo8MoyyD9YL8PYVQNo0AWBkAQRp5zc30ra
	+iyYOfbuUztS8WaGICubk8EM8nVF2P2TrBvc2EqRtuHRM4CcqXuPSGkcW+N4ATV9gMP6WY
	PlxmVziTr5X7cu3JU8RcVQf8xeNFSdaa/Ht4ro4DpNi5YUTGf4WnY8JO3khpNK99CrOMIM
	IEDtQeOP5/vZM+hqP8cuIdOYeL7Gg/h6hBC9Gv1aeNkhdNTVtEiJBW7Vkbkx6Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797415982;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=eHd8IIJr5V7ZfzhT8llWt9x5zBM0UJvTOspA+RpuYo4=;
	b=TzslP4nemBoO8sNlpSEwmazaijg1E4I32XmfajLpkMHfRU0bIIVwalmMpKMIUxXHH1UxlA
	0ATAFMtwwtWGX4Cg==
From: "tip-bot2 for Dapeng Mi" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: perf/core] perf/x86/intel: Account LBR user counts for pure
 branch counter events
Cc: Dapeng Mi <dapeng1.mi@linux.intel.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261118031453.1353625-17-dapeng1.mi@linux.intel.com>
References: <20261118031453.1353625-17-dapeng1.mi@linux.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179741598172.3929465.9386224148788979660.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/core branch of tip:

Commit-ID:     528fd405d2604c0158163fae7fef12c8c80f95c7
Gitweb:        https://git.kernel.org/tip/528fd405d2604c0158163fae7fef12c8c80=
f95c7
Author:        Dapeng Mi <dapeng1.mi@linux.intel.com>
AuthorDate:    Wed, 18 Nov 2026 11:14:45 +08:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Wed, 16 Dec 2026 09:55:43 +01:00

perf/x86/intel: Account LBR user counts for pure branch counter events

intel_pmu_hw_config() clears PERF_X86_EVENT_NEEDS_BRANCH_STACK for pure
branch counter events. As a result, intel_pmu_add_event() and
intel_pmu_del_event() do not account lbr_users and lbr_pebs_users
correctly for these events.

Add intel_pmu_account_pure_branch_counter() to adjust the LBR user counts
when pure branch counter events are added or removed.

Fixes: 33744916196b ("perf/x86/intel: Support branch counters logging")
Signed-off-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261118031453.1353625-17-dapeng1.mi@linux.int=
el.com
---
 arch/x86/events/intel/core.c | 39 +++++++++++++++++++++++++++++++++++-
 1 file changed, 39 insertions(+)

diff --git a/arch/x86/events/intel/core.c b/arch/x86/events/intel/core.c
index 5e5efb9..3a87a51 100644
--- a/arch/x86/events/intel/core.c
+++ b/arch/x86/events/intel/core.c
@@ -3168,10 +3168,47 @@ static __always_inline bool intel_pmu_needs_branch_st=
ack(struct perf_event *even
 	return event->hw.flags & PERF_X86_EVENT_NEEDS_BRANCH_STACK;
 }
=20
+static inline bool is_pure_branch_counter(struct perf_event *event)
+{
+	return is_sampling_event(event) &&
+	       has_branch_stack(event) &&
+	       branch_sample_counters(event) &&
+	       !intel_pmu_needs_branch_stack(event);
+}
+
+/*
+ * A pure branch counter event clears PERF_X86_EVENT_NEEDS_BRANCH_STACK,
+ * so intel_pmu_lbr_add()/intel_pmu_lbr_del() do not update lbr_users
+ * and lbr_pebs_users. Handle the accounting explicitly here instead.
+ * See intel_pmu_hw_config() for details.
+ */
+static void
+intel_pmu_account_pure_branch_counter(struct perf_event *event, bool add)
+{
+	struct cpu_hw_events *cpuc =3D this_cpu_ptr(&cpu_hw_events);
+
+	if (!x86_pmu.lbr_nr)
+		return;
+
+	if (add) {
+		cpuc->lbr_users++;
+		if (intel_pmu_has_pebs_lbr(event->pmu) && event->attr.precise_ip)
+			cpuc->lbr_pebs_users++;
+	} else {
+		cpuc->lbr_users--;
+		if (intel_pmu_has_pebs_lbr(event->pmu) && event->attr.precise_ip)
+			cpuc->lbr_pebs_users--;
+		WARN_ON_ONCE(cpuc->lbr_users < 0);
+		WARN_ON_ONCE(cpuc->lbr_pebs_users < 0);
+	}
+}
+
 static void intel_pmu_del_event(struct perf_event *event)
 {
 	if (intel_pmu_needs_branch_stack(event))
 		intel_pmu_lbr_del(event);
+	if (is_pure_branch_counter(event))
+		intel_pmu_account_pure_branch_counter(event, false);
 	if (event->attr.precise_ip)
 		intel_pmu_pebs_del(event);
 	if (is_pebs_counter_event_group(event) ||
@@ -3734,6 +3771,8 @@ static void intel_pmu_add_event(struct perf_event *even=
t)
 		intel_pmu_pebs_add(event);
 	if (intel_pmu_needs_branch_stack(event))
 		intel_pmu_lbr_add(event);
+	if (is_pure_branch_counter(event))
+		intel_pmu_account_pure_branch_counter(event, true);
 	if (is_pebs_counter_event_group(event) ||
 	    is_acr_event_group(event))
 		this_cpu_ptr(&cpu_hw_events)->n_late_setup++;
