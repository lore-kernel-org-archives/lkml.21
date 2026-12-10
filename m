Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921315;
	b=HzhWP04b0qvLxHghBny0epe5/qinsk5DO+/AAz4tPjhxC/cBdwQeiHF/fkjWP5TZmMQ+
	 FTihdE7vOSh6mAPxUGRQmWy7zQBBv7VFUWyjk3C3DBTmVHhjesjyFk81zVSqmndOj7XQ0
	 IBv63I5kQeKxPTUzf/jz7m86o110PtL285oXCFYBEnThqUBN+ANvXT477r/eRcG+uLGjj
	 6GHH928awTMSLUqdYnGx1/yI4p+cacufLy/nfawzwC7kX+pFcvLkBgt3dMNqeAGhDHPFZ
	 EYst7YUF5vupR0tuGSlEdsCkUVPDU82igR218yzInjtI7fjPH8wEeljhLB1f0qVPODg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921315;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=3TmaOt49y/6fAfHCEQ6o+4mSjWKyIivHPTzug0/zBMc=;
	b=FBGF2u3eShBgYw0F6ezOazBsIHHGPU2m4iSFzlSOmTeJwIOdx2FR35lDJuht8ymtIuLK
	 kwRBOP5wRH8ksdrisZ4ENaGIUgnI3gwabrAgmLSxQQlEaqzRSXaxtEtVKDiGukjn+1DhZ
	 t1DlRcjjF/fOxRYSGtNZH+mycI6dWwELFb60QVEnHiWRBAbePuqUzUvPPG9I7txfvGPOi
	 gHFm1FMtqGu7bYOEU4O3ShPl54MSajqBUWrkK70j5/PqarZfIA69jKMbLPYkXvF/5UFlL
	 u9EJ89aW5wGoItsqNDl1eqVaNFeijs+1eGP63UqCR4U0Fr9BJPxXPtzOFBx0gJdVRFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=iVAeMckw;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=wU5p1uw7;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A33B1606A31D;
	Thu, 10 Dec 2026 16:48:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A33B1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=iVAeMckw;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=wU5p1uw7
Date: Thu, 10 Dec 2026 16:48:32 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796921312;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3TmaOt49y/6fAfHCEQ6o+4mSjWKyIivHPTzug0/zBMc=;
	b=iVAeMckwuUFLDDRtq7dGzZvxwaPcrSnddalAM8B52VFB5K33xWRvrltK4q+SpJD2065+3F
	PyL7FSe5GazsFCRATA1p0r+A0qvw4QLaDlkaIFYPSQvPpmYtAmn0JZuqdIxvJI5RsZG9cG
	EXOW3382tG/qL0aCai03d6bg3K0fKUUrd7ZLjOF2XqyxOFSFQvhwtMjTtDMEQszS4V98Eg
	47zgGN56gGN3FI+ASv2VMpMEY8UbC3ADQfaBB4+dqsYR4ceEudNmRHa7yDy4hlHIE5UBYz
	ipe6XpZoRBTEOBJF0mfulrk1GNs6qwbLMYX9znwc+qGEOs9FhnzumfNPK/h8zg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796921312;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3TmaOt49y/6fAfHCEQ6o+4mSjWKyIivHPTzug0/zBMc=;
	b=wU5p1uw7BvHIS3/TPHJfaeTGSX/JE2aYKk/A2y487T+KyvlKg8/FKRVHhl8qLPe3K/uw8E
	kEQCYPFxYuxU9nAg==
From: "tip-bot2 for Sascha Bischoff" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: irq/drivers] irqchip/gic-v5: Serialise IRS synchronisation requests
Cc: Sascha Bischoff <sascha.bischoff@arm.com>,
 Thomas Gleixner <tglx@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261209-host_gicv5_fixes-v5-13-1adf97b363aa@arm.com>
References: <20261209-host_gicv5_fixes-v5-13-1adf97b363aa@arm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179692131201.3158169.8992929436949416425.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/drivers branch of tip:

Commit-ID:     0ff77dc2f2ed090ee1c7de01c2b4e68f546f6fd7
Gitweb:        https://git.kernel.org/tip/0ff77dc2f2ed090ee1c7de01c2b4e68f546=
f6fd7
Author:        Sascha Bischoff <sascha.bischoff@arm.com>
AuthorDate:    Wed, 09 Dec 2026 16:41:06=20
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Thu, 10 Dec 2026 16:21:03 +01:00

irqchip/gic-v5: Serialise IRS synchronisation requests

IRS_SYNCR writes are ignored while IRS_SYNC_STATUSR.IDLE is clear.
Concurrent calls to gicv5_irs_syncr() can overlap, causing a request
to be dropped. A caller can then observe the earlier request
completing and assume that its own events have been processed.

The existing host caller is serialised by the LPI irqdomain mutex.
Upcoming KVM callers will not share that serialisation and may run
in atomic context. Serialise the request and completion poll with a
raw spinlock, and use atomic polling.

Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
Link: https://patch.msgid.link/20261209-host_gicv5_fixes-v5-13-1adf97b363aa@a=
rm.com
---
 drivers/irqchip/irq-gic-v5-irs.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/irqchip/irq-gic-v5-irs.c b/drivers/irqchip/irq-gic-v5-ir=
s.c
index 4edf787..ead7656 100644
--- a/drivers/irqchip/irq-gic-v5-irs.c
+++ b/drivers/irqchip/irq-gic-v5-irs.c
@@ -10,6 +10,7 @@
 #include <linux/log2.h>
 #include <linux/of.h>
 #include <linux/of_address.h>
+#include <linux/spinlock.h>
=20
 #include <linux/irqchip.h>
 #include <linux/irqchip/arm-gic-v5.h>
@@ -22,6 +23,8 @@
 #define LPI_ID_BITS_LINEAR		12
=20
 static DEFINE_PER_CPU_READ_MOSTLY(struct gicv5_irs_chip_data *, per_cpu_irs_=
data);
+/* Synchronization requests must not overlap in an IRS Domain. */
+static DEFINE_RAW_SPINLOCK(irs_sync_lock);
 static LIST_HEAD(irs_nodes);
=20
 static u32 irs_readl_relaxed(struct gicv5_irs_chip_data *irs_data,
@@ -507,10 +510,11 @@ void gicv5_irs_syncr(void)
 		return;
=20
 	syncr =3D FIELD_PREP(GICV5_IRS_SYNCR_SYNC, 1);
+	guard(raw_spinlock_irqsave)(&irs_sync_lock);
 	irs_writel_relaxed(irs_data, syncr, GICV5_IRS_SYNCR);
=20
-	gicv5_wait_for_op(irs_data->irs_base, GICV5_IRS_SYNC_STATUSR,
-			  GICV5_IRS_SYNC_STATUSR_IDLE);
+	gicv5_wait_for_op_atomic(irs_data->irs_base, GICV5_IRS_SYNC_STATUSR,
+				 GICV5_IRS_SYNC_STATUSR_IDLE, NULL);
 }
=20
 int gicv5_irs_register_cpu(int cpuid)
