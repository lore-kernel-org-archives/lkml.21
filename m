Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415987;
	b=zUskSkO1hn/6gis9AqxKJ/durGbAjdofGkFS+VUQYkT34czlJBmuNqP+EZnm/ZvLzgTP
	 FSh3jGO3wiJvKTuaZupw3JbCkEEQg4w8mOPZp/L6bjsrHHQf5ve8wsTLVOo/47w/JNM4h
	 loS2YonJdY9EIzW9YWPsAt8XRDyocwl403IrEYaWPRJqmisK8mw28zVA/Gjw7srWnUYeE
	 ca3mjP1ZHfsu4MG76n7yCinLhG2jrSJy/R3p5RVsVXcfxFzmFoVFfILOjEGpmyOCrKf+y
	 3UeRBwHNJwXgGDeBkhu0kreLufxzlnrp/EuKX+Osy+WDuKmXKvJS0Xzp6UE+HQy3Kfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415987;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=pGpLmlV7ThMFHXgZMIcAeevxdfOYnEIg6eTd8v2XjMI=;
	b=kxlYn6IoARy2cSz0e6vkCNtOHg+xiH28w1kXyMDyjKdq5TgqyNl5P+zBCggK6As5CUsp
	 EKTY1fNlP8JYVuSh49wyMdvMSyWi7MwYWJwSWTebHvUoP6frnc3e41EcMV4ILrARRVP79
	 EmmRL3AGSAEXKBVK3lSekjIJ2v3yg8YpF+NUJYZFSbZWq+SMgztrkuzJ7tf9G2Scsgbif
	 VJ8B36uHxI9OvbiIBgkRGIzdPMNTnU5IBrGi01+RkGojgVAgvjO+zI3YCpWWb9mhEOgaF
	 U6y86KbK4tOePX1IdGjI8ZYSqDc+q/AXaai9ujblYJUnOvT+JwNOySQgKm2rp6ODajw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=bbKQrx+2;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=rH6EO++n;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D187D606A698;
	Wed, 16 Dec 2026 10:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D187D606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=bbKQrx+2;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=rH6EO++n
Date: Wed, 16 Dec 2026 10:13:00 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797415982;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pGpLmlV7ThMFHXgZMIcAeevxdfOYnEIg6eTd8v2XjMI=;
	b=bbKQrx+2LqZpApFf+dNVntyIRH72MvH6uxLHhZVqH54EUDYyd1bV3hLmRimuEbOg4yoM/+
	dHVZ3LgzApoQfw9anlg4gPJZURjFcqgYrdLo0aEyS57vQ1V1IgPG1PQBoiptb1BsynYo+s
	FloyN6geVAuF6br+Zf3ZxmP4NP+rHIXs3aMSoXRV7KocGPEM5n8SMjXUtoDtV+zjEjE5T3
	hZPgECHDlyOFwRi8llWUcQeESHHFLDhYnBCFG+6gXJjb0A0sv5w8mwY1XcCxC4WWEobSxg
	S5NH9UyFzpGWBOs2Fiu4jsRfjykD5wHS+lHn3ce3rrm0jPqPTG+stBNB71CF5A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797415982;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pGpLmlV7ThMFHXgZMIcAeevxdfOYnEIg6eTd8v2XjMI=;
	b=rH6EO++nERKT2gYrqCNROTcheIU0WCibLZPrGg/VQ4KztBDxTeszs9b2QV7TGNyWbLfFOF
	Q0GQx6TdZ68HRkCw==
From: "tip-bot2 for Dapeng Mi" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: perf/core] perf/x86/intel: Drain PEBS buffer for branch events
 with PEBS LBR users
Cc: Sashiko <sashiko-bot@kernel.org>, Dapeng Mi <dapeng1.mi@linux.intel.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261118031453.1353625-20-dapeng1.mi@linux.intel.com>
References: <20261118031453.1353625-20-dapeng1.mi@linux.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179741598084.3929465.1736364562200589658.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/core branch of tip:

Commit-ID:     2b3f361d2b1bccbc60725d4c503be2063d1a528f
Gitweb:        https://git.kernel.org/tip/2b3f361d2b1bccbc60725d4c503be2063d1=
a528f
Author:        Dapeng Mi <dapeng1.mi@linux.intel.com>
AuthorDate:    Wed, 18 Nov 2026 11:14:48 +08:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Wed, 16 Dec 2026 09:55:44 +01:00

perf/x86/intel: Drain PEBS buffer for branch events with PEBS LBR users

If an event needs a branch stack while PEBS LBR users are active, the
PEBS buffer may get drained before the event's sample is output. The
drain overwrites the live LBR snapshot read by the PMI handler, so the
stale PEBS LBR stack is reported to userspace instead.

This can happen, for example, when:
- The event belongs to a SAMPLE_READ group that includes a PEBS event
  snapshotting the LBR stack, and a later perf_event_overflow() calls
  perf_output_read_group(), which drains the PEBS buffer via
  intel_pmu_read_event();
- The overflow triggers group throttling, disabling a PEBS LBR event and
  causing intel_pmu_disable_event() to drain the PEBS buffer before the
  live LBR snapshot is output.

Thus, drain the PEBS buffer whenever the overflowed event needs a branch
stack and PEBS LBR users are active.

Fixes: c22497f5838c ("perf/x86/intel: Support adaptive PEBS v4")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261118031453.1353625-20-dapeng1.mi@linux.int=
el.com
---
 arch/x86/events/intel/core.c | 54 +++++++++++++++++++++++++----------
 1 file changed, 39 insertions(+), 15 deletions(-)

diff --git a/arch/x86/events/intel/core.c b/arch/x86/events/intel/core.c
index bf10ed5..0867f47 100644
--- a/arch/x86/events/intel/core.c
+++ b/arch/x86/events/intel/core.c
@@ -4027,24 +4027,48 @@ static int handle_pmi_common(struct pt_regs *regs, u6=
4 status)
 			continue;
=20
 		/*
-		 * There may be unprocessed PEBS records in the PEBS buffer,
-		 * which still stores the previous values.
-		 * Process those records first before handling the latest value.
-		 * For example,
-		 * A is a regular counter
-		 * B is a PEBS event which reads A
-		 * C is a PEBS event
+		 * Drain any pending PEBS records before handling the overflow
+		 * for the event in two cases:
 		 *
-		 * The following can happen:
-		 * B-assist			A=3D1
-		 * C				A=3D2
-		 * B-assist			A=3D3
-		 * A-overflow-PMI		A=3D4
-		 * C-assist-PMI (PEBS buffer)	A=3D5
+		 * 1) The event belongs to a PEBS counter event group. Other
+		 *    PEBS events may record the previous count for this event.
+		 *    If those buffered PEBS records are processed only after
+		 *    intel_pmu_save_and_restart() updates the count, the counter
+		 *    value will be corrupted.
 		 *
-		 * The PEBS buffer has to be drained before handling the A-PMI
+		 *    Example:
+		 *    A =3D regular counter
+		 *    B =3D PEBS event that reads A
+		 *    C =3D PEBS event
+		 *
+		 *    Sequence:
+		 *    B-assist            A=3D1
+		 *    C                   A=3D2
+		 *    B-assist            A=3D3
+		 *    A-overflow-PMI      A=3D4
+		 *    C-assist-PMI (PEBS) A=3D5
+		 *
+		 *    Therefore, the PEBS buffer must be drained before handling
+		 *    the A overflow.
+		 *
+		 * 2) The event needs a branch stack, but active PEBS LBR users
+		 *    may drain the PEBS buffer and overwrite the live LBR
+		 *    snapshot updated by the PMI handler. This can happen,
+		 *    for example, when:
+		 *
+		 *    - the event belongs to a SAMPLE_READ group that includes
+		 *      a PEBS event which snapshots the LBR stack; a later
+		 *      perf_event_overflow() may call perf_output_read_group(),
+		 *      which drains the PEBS buffer via intel_pmu_read_event();
+		 *    - the overflow triggers group throttling, disabling a PEBS
+		 *      LBR event and causing intel_pmu_disable_event() to drain
+		 *      the PEBS buffer before the live LBR snapshot is output.
+		 *
+		 *    Therefore, drain the PEBS buffer whenever the event needs
+		 *    a branch stack and PEBS LBR users are active.
 		 */
-		if (is_pebs_counter_event_group(event))
+		if (is_pebs_counter_event_group(event) ||
+		    (has_branch_stack(event) && cpuc->lbr_pebs_users > 0))
 			intel_pmu_drain_pebs_buffer();
=20
 		last_period =3D event->hw.last_period;
