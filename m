Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415989;
	b=nWlROYRFFCmOfXkfKbd0z+zO+g8VOyUB/biCzPtYN9KQ0I4xw42nKh2+PzmJpGJDcT7H
	 GQOQDUCtretU6sFZdy1hLgRzx0zsBewZUIgWlXeFnJ3o95hCJGriYou9o7d8drOS3Jf+j
	 eJRmblXgbQAStHG+bzDgtej4Syu9BuzWZbu32/jSLXf4diKQHOXLOkcwM5matKXlYEyDa
	 Sk0Yr3GvLXB4VylsE+E2iMylBgLINXKlB6xahsVBbghfLOS6qSeb0M97WNNc89blYHNd1
	 z+arN2JsD6xKHzJBoKS9Y5pCTA3p//+zQCjw+r0s8ZXkaXgukTLLTdH6BKMdG0GbBJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415989;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=me1/CjLSMTNECQ0MeEEhaAQqFXHTAD1hPDXmDyZ2XpA=;
	b=MLIOY4rUXliF/vZ6rKA9/sIhH7vT0VUKQJ5flaHf3a4kE6yECTpMY1aB8xXJj06r8Mhl
	 n07EIjsgtLnUEGaqKJhoRsk8pavrBB4Q5yTO6TPnH7qQ6H54kbhoS8rEzzg7SOUZ9+c50
	 NxdbL8HoF3B1XTmH2YieCI/dMcPsejWW0Thb5m6wBzuKxEm3A+OCHsPCvpSIPiOvZwypL
	 r5YPRaK0ZgxeILijCEsmFVT+t7hgXyMwYVxNp9a39MbMVyOOzuFbCtpTFzgq/wzIIlIUM
	 BUObEp6z8Dj3LkhJDpO0BDvdEI3OHkSVvqePu3scF7j74bvjtivB+EtlSTE/FNIKcYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ox+h5XnI;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=3CHRMzUs;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0F12606A6BF;
	Wed, 16 Dec 2026 10:13:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0F12606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ox+h5XnI;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=3CHRMzUs
Date: Wed, 16 Dec 2026 10:13:04 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797415984;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=me1/CjLSMTNECQ0MeEEhaAQqFXHTAD1hPDXmDyZ2XpA=;
	b=ox+h5XnI9IrejtRtj7zpaGpNBZunUFhwJrFs/oGkiFgzEZhy5vMpFQiKxPGCuVIEdHONr8
	BLWcbpiUs8m+PuZrDI8vFFUDqyXwSsF7GUcrmyXPP0pz+WMnd5T2QjdaX+Is/Len51ugDx
	LEwyJE05cXwIJzip/7gC3OZ4cJZra+F82nNHuq/B/iDy3S+nbu+uJ4y9Vgl7Eb7A7827X4
	bPKukxxw83FCk1Bi61FiPvO3BtwFMitZmPo41JY3HZI8b1INPYH5rGmOLG7yaZ33K4M1Sj
	PQe42h8NTX97Mm9k7NKBkTa+VqznYRurdghWjKcOs3kUwhPn/cwfx53AcaLymQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797415984;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=me1/CjLSMTNECQ0MeEEhaAQqFXHTAD1hPDXmDyZ2XpA=;
	b=3CHRMzUsdQlDdnLb5Wfkm37HyQ9xlAJ7sWzOHTmN65FLDUJMcj7fAx4XVgwh6Q/6DJiPk3
	jn+R6I4zvQXFdGDQ==
From: "tip-bot2 for Dapeng Mi" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: perf/core] perf/x86/intel: Validate LBR XSAVE state before
 updating LBR stack
Cc: Dapeng Mi <dapeng1.mi@linux.intel.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261118031453.1353625-3-dapeng1.mi@linux.intel.com>
References: <20261118031453.1353625-3-dapeng1.mi@linux.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179741598455.3929465.15530957121035054450.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/core branch of tip:

Commit-ID:     308e2d835a2bf3c004b6fb6af876a91665917b8d
Gitweb:        https://git.kernel.org/tip/308e2d835a2bf3c004b6fb6af876a916659=
17b8d
Author:        Dapeng Mi <dapeng1.mi@linux.intel.com>
AuthorDate:    Wed, 18 Nov 2026 11:14:31 +08:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Wed, 16 Dec 2026 09:55:39 +01:00

perf/x86/intel: Validate LBR XSAVE state before updating LBR stack

intel_pmu_arch_lbr_read_xsave() did not verify whether LBR data was
actually present in the XSAVE area. When the LBR state was in the INIT
state, the hardware might not have written valid data to the XSAVE
buffer, allowing stale or incomplete data to be cached.

Add an explicit presence check for the LBR XSAVE state before updating
the cached LBR stack. Also clear the cached LBR stack in
intel_pmu_lbr_reset() to prevent stale entries from being reused across
context switches and similar transitions.

Fixes: c085fb877467 ("perf/x86/intel/lbr: Support XSAVES for arch LBR read")
Signed-off-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261118031453.1353625-3-dapeng1.mi@linux.inte=
l.com
---
 arch/x86/events/intel/lbr.c |  9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/arch/x86/events/intel/lbr.c b/arch/x86/events/intel/lbr.c
index 0b446d8..3d41385 100644
--- a/arch/x86/events/intel/lbr.c
+++ b/arch/x86/events/intel/lbr.c
@@ -198,6 +198,7 @@ void intel_pmu_lbr_reset(void)
=20
 	x86_pmu.lbr_reset();
=20
+	cpuc->lbr_stack.nr =3D 0;
 	cpuc->last_task_ctx =3D NULL;
 	cpuc->last_log_id =3D 0;
 	if (!cpu_feature_enabled(X86_FEATURE_ARCH_LBR) && cpuc->lbr_select)
@@ -1010,9 +1011,15 @@ static void intel_pmu_arch_lbr_read_xsave(struct cpu_h=
w_events *cpuc)
 		intel_pmu_store_lbr(cpuc, NULL);
 		return;
 	}
+	xsave->header.xfeatures =3D 0;
 	xsaves(&xsave->xsave, XFEATURE_MASK_LBR);
=20
-	intel_pmu_store_lbr(cpuc, xsave->lbr.entries);
+	if (xsave->header.xfeatures & XFEATURE_MASK_LBR) {
+		intel_pmu_store_lbr(cpuc, xsave->lbr.entries);
+	} else {
+		/* Clear the LBR stack to avoid leaking stale entries. */
+		cpuc->lbr_stack.nr =3D 0;
+	}
 }
=20
 void intel_pmu_lbr_read(void)
