Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738878;
	b=QDIhLA5QM5jtU6Z8/QGUHM3mcrMRhq9np6kjrCXTbaPnSH06RaJI6XfljXZSuekcwWCM
	 shsU4bGpemdaeZS5dbETOHqgSGoVuBgp1xKmcEJKx3FdKmn+iXpPXW92Xn1o27hYt6010
	 2//0ZcjxzzQlUX9noaX53eM7VC+2W28tqltd+fQRrEBh7M+5zEJIeFllb7iorVcuQce2u
	 bJRhe0I9HaDgR5UcTTpSw8N0p5wnrP5MMAkKKpsrQF3ohuG0j7i+xAKvSEZsdvzRc6RNU
	 oRKvuceOxQxkBMUi80tJr2ADZb6rIPigS/i3ao5pkpjdlpKlMDFG7dRHv2Jemzbxrtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738878;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=lbL9IahJwv1REIxNA/dsWBYY4JxndJFkw+iyAVpdtww=;
	b=ncz7WCLdjyHsTo1lSSDrk903J7SYCpduHKr0ZkExCjmLsD/1DWgDd20FVih1CDa4clm8
	 ZkqBp4SRSKPY2BtjlZ+LAXFAy4avljKe1psrW4aXi3hO6IFiiP7ars0mj/7Lv/Wg1g8Cg
	 hjxihN5sIh+0jzhuywiuJrrIak/s+iqqOI44W7/fS8Bf9nz9TUjLEVlNXB9L9K7PgHyCD
	 z9jGGj1CV5FNq8RMk/+mwPKGD9UX2dNMKq3Sk1nK7XM1Y5zBMDRH7PrAVQr1Ml9PNYL+Q
	 1aQbt2D9krqo1TSDiN7GuU5ZDUIadW1LZcCBOPdtIBQ4wg9xayntcUNcRKn6049hY9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="cgztv/jw";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="LOG8rFv/";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D160606A335;
	Tue,  8 Dec 2026 14:07:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D160606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=cgztv/jw;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=LOG8rFv/
Date: Tue, 08 Dec 2026 14:07:52 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796738874;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lbL9IahJwv1REIxNA/dsWBYY4JxndJFkw+iyAVpdtww=;
	b=cgztv/jw/lnTUl/x5qtOCqVW4pDFjctieZYn1It0kVIm7NNPhSoDlVvcn1AWyZdgkeXrpt
	b16xfAtC8C+nvrHfWU6/V3Gpfc1OmtqrIufZHoJ+u3Vte8wBSrcq8s0qNth/D54qp6u3lv
	l5KthoEcO4dfyXvrgR8ElhK+yal7AMj+IWO1sEE3KD/pVn73fImcel0DxOos0eLh1K5qDK
	AwUBoJop9rjbkV3wiAltwpAhCCG/RMwyVNMsag7DCwUgVs7L4NFMvdXVtw9idgBo+8N49Y
	qzvCe1aezj6F0yvIEU+7cYkEac/ybyfcGHcedza/IMBJJWlbrBl7p14f5ldJJw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796738874;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lbL9IahJwv1REIxNA/dsWBYY4JxndJFkw+iyAVpdtww=;
	b=LOG8rFv/ojM4vDfrki6AgYkgTQLaCRgGTb79siFn+wwr/ieX9ZFx2IyAy72H81tAxjtC+3
	FjrNeXbDuSJnMcBw==
From: "tip-bot2 for Srikar Dronamraju" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: sched/core] sched/fair: Use runnable task imbalance for
 asymmetric groups
Cc: Srikar Dronamraju <srikar@linux.ibm.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Ingo Molnar <mingo@kernel.org>, x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261120014946.1355234-7-srikar@linux.ibm.com>
References: <20261120014946.1355234-7-srikar@linux.ibm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179673887276.2286038.10105335628298524897.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/core branch of tip:

Commit-ID:     305ff902a21e35fcf199088dde3f4f6c7375fa7c
Gitweb:        https://git.kernel.org/tip/305ff902a21e35fcf199088dde3f4f6c737=
5fa7c
Author:        Srikar Dronamraju <srikar@linux.ibm.com>
AuthorDate:    Fri, 20 Nov 2026 07:19:49 +05:30
Committer:     Ingo Molnar <mingo@kernel.org>
CommitterDate: Tue, 08 Dec 2026 14:53:37 +01:00

sched/fair: Use runnable task imbalance for asymmetric groups

The current load-balancing logic uses idle CPU counts to estimate
imbalance when SD_PREFER_SIBLING is not set. This works reasonably well
when groups within a sched_domain are symmetric, since the number of
idle CPUs closely tracks the distribution of runnable tasks.

However, idle CPU counts become misleading when groups contain different
numbers of cores. A larger group naturally has more idle CPUs than a
smaller group, even when its workload is proportionally heavier.

Consider a sched_domain containing two groups:

  Group A: 2 cores, 1 runnable task
  Group B: 4 cores, 4 runnable tasks

Although Group B is more heavily loaded, it may still report more idle
CPUs simply because it contains more cores. Balancing decisions based on
idle CPU counts can therefore favor the larger group and pull additional
work toward it.

The scheduler already uses runnable task distribution when
SD_PREFER_SIBLING is enabled, as this provides a more accurate view of
load distribution between groups. Apply the same approach when groups
have different numbers of cores and calculate imbalance based on
runnable tasks instead of idle CPU counts.

This improves load balancing on asymmetric topologies and avoids
overestimating the capacity available in larger groups.

Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Link: https://patch.msgid.link/20261120014946.1355234-7-srikar@linux.ibm.com
---
 kernel/sched/fair.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 9fd0611..2318094 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -13146,7 +13146,8 @@ static inline void calculate_imbalance(struct lb_env =
*env, struct sd_lb_stats *s
 			return;
 		}
=20
-		if (busiest->group_weight =3D=3D 1 || sds->prefer_sibling) {
+		if (busiest->group_weight =3D=3D 1 || sds->prefer_sibling ||
+				sds->busiest->cores !=3D sds->local->cores) {
 			/*
 			 * When prefer sibling, evenly spread running tasks on
 			 * groups.
