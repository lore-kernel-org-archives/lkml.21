Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415989;
	b=ZQ5EM6oDI9rcRK4W0h8T2c4aZid4Tk5ra8kKbxszIccAn5A4sqbyuX+NIflfr5o8a2S4
	 scsofCVQowAYvXjAgyDt602eOkGtiUJztEt0Rr4TCNWRhLKaWD0/f1xeNoNMRRA1j6jZp
	 r6oSE/Dm+PYo9maQQSA8wvBNvYk2zpB2G4paUBim43x0QcDOyAUcU12Pkd8hr5f4osnAc
	 8L3E1pIPQcSChjRy/SdcSNyp66TZ0tws9osfxRjzmdl5dzRKSkhwk3kH76QlU7X5ikCC1
	 HAKv8t868WnEROhlbBZbjcMUfHdZGTBZw5X6TdpLboeX/8zbHnJ6/Jg13/lzQPvvfhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415989;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=yJvFyvP6wWtE4YaQiZHr7glxW75CGhjWRDVRnRcLFro=;
	b=Cee8Yjbd6alUq+dwadAieDesYNi1Vo7WXSSCn1SzV08O4r+peMSA3DT0YkScK90oYm5h
	 WuTwEx8t4J6F3prmuoMWNRBDxzUGzy8EIRIG8n6AE+dDnFdRVPfXoga1n+JxeXYrpuesK
	 DxxnVhv7XNb0vlSvVnpfunUKMItbzJdOoq6tb9KAo8A9P0YD5srqZbFzddYFVXY8kNhJz
	 5OM7Zf0O2yXg5uiG36x9yLfIqJtuwoX6s88UwAxBG2xHeAyumS+Ys1jCHuHLLrbLo2RNm
	 Gd1mhT1+q+0Sp48/MkFHtKcYJDKal/4fwItBVDLq3tOjIPs6ET5UoUxiBA3GlBktGRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=WMUJBDtk;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=zKJ3ukPD;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A89B6606A688;
	Wed, 16 Dec 2026 10:13:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A89B6606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=WMUJBDtk;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=zKJ3ukPD
Date: Wed, 16 Dec 2026 10:13:03 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797415983;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yJvFyvP6wWtE4YaQiZHr7glxW75CGhjWRDVRnRcLFro=;
	b=WMUJBDtkm2JVPVjAwBD0jxKY9OWBd1EzNFb5nPqB61+I+T65Mh1sRKtpDKeYh3f58+AlAM
	/H2z2aRBApM4AO9gZ/0kTPUlxHq9NP6JEW1CWcKNSzsizQUwHWeVqf6gV6llOwv+kUj1do
	CX3/126LIEle0WEof2JKmaV4aZF5o7Cd42NWqJij/RrP4+9N6ml1LiQ56LatVQDjJU2QvV
	7byt3ArQ7+yY9rLynp/mBWxNNlkNPU5gk/c5Ma/JoyT/bt1CA/6kLqfdr+9LJRQOz3EQ/R
	HNmpmTPpoIFScOlYjyIfLPCXBpmyz70PhjHRVVVtSMGvh7If20bTh/1rjkW8xQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797415983;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yJvFyvP6wWtE4YaQiZHr7glxW75CGhjWRDVRnRcLFro=;
	b=zKJ3ukPDDk/1lFlGS9B3i5hMIAjQGgf5q64m1j4Eh5qEE1w9tpmSuWVcfrW6QCjxvp4b/b
	KohQboht/l8IPWDw==
From: "tip-bot2 for Dapeng Mi" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: perf/core] perf/x86/intel: Keep LBR frozen throughout PMI handling
Cc: Sashiko <sashiko-bot@kernel.org>, Dapeng Mi <dapeng1.mi@linux.intel.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261118031453.1353625-10-dapeng1.mi@linux.intel.com>
References: <20261118031453.1353625-10-dapeng1.mi@linux.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179741598315.3929465.6358027398237019757.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/core branch of tip:

Commit-ID:     97300ff89a8e59254fc032176558ede0cd62969e
Gitweb:        https://git.kernel.org/tip/97300ff89a8e59254fc032176558ede0cd6=
2969e
Author:        Dapeng Mi <dapeng1.mi@linux.intel.com>
AuthorDate:    Wed, 18 Nov 2026 11:14:38 +08:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Wed, 16 Dec 2026 09:55:41 +01:00

perf/x86/intel: Keep LBR frozen throughout PMI handling

On PMU version 4 and later, the streamlined freeze sets
PERF_GLOBAL_STATUS.LBR_FRZ to freeze LBR when a counter overflows.
However, the current PMI handler clears the LBR freeze bit too early,
allowing branch operations that occur during PMI handling to be recorded
into the LBR stack.

This can pollute or overwrite the intended branch snapshot, especially
when bpf_get_branch_snapshot() is invoked from bpf_overflow_handler().
In that case, branches recorded while processing the PMI are mixed into
the original LBR data.

Defer unfreezing until after PMI handling completes so the LBR remains
frozen for the entire PMI path and no branch activity from the handler
is recorded.

Fixes: 425507fa5f32 ("perf/x86/intel/lbr: Optimize v4 LBR unfreezing")
Closes: https://lore.kernel.org/all/sashiko-outbox-179823@kernel.org/
Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261118031453.1353625-10-dapeng1.mi@linux.int=
el.com
---
 arch/x86/events/intel/core.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/arch/x86/events/intel/core.c b/arch/x86/events/intel/core.c
index b901ce1..91592cc 100644
--- a/arch/x86/events/intel/core.c
+++ b/arch/x86/events/intel/core.c
@@ -4063,7 +4063,13 @@ static int intel_pmu_handle_irq(struct pt_regs *regs)
 	loops =3D 0;
 again:
 	intel_pmu_lbr_read();
-	intel_pmu_ack_status(status);
+
+	/*
+	 * Keep the LBR state frozen throughout PMI handling so that the PMI
+	 * processing itself does not pollute the LBR state.
+	 */
+	intel_pmu_ack_status(status & ~GLOBAL_STATUS_LBRS_FROZEN);
+
 	if (++loops > 100) {
 		static bool warned;
=20
@@ -4082,10 +4088,13 @@ again:
 	 * Repeat if there is more work to be done:
 	 */
 	status =3D intel_pmu_get_status();
-	if (status)
+	if (status & ~GLOBAL_STATUS_LBRS_FROZEN)
 		goto again;
=20
 done:
+	if (status & GLOBAL_STATUS_LBRS_FROZEN)
+		intel_pmu_ack_status(status & GLOBAL_STATUS_LBRS_FROZEN);
+
 	if (mid_ack)
 		apic_write(APIC_LVTPC, APIC_DM_NMI);
 	/* Only restore PMU state when it's active. See x86_pmu_disable(). */
