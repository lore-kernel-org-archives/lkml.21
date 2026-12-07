Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638458;
	b=Vmb35Ka9hfg+fL3HdOKbo/Bm3/b8Zh43mxJT3xPmdva1s6EX/GrMS/x+bYzHfmJlW7MO
	 IkuCtMlLjXSFM22ks/sNoj+S1USlxjPHN/F1Uf6GD3DjRZmSyIwiOizPsnQ9pNbijmBOh
	 eLGtEeBbl1p4dA8vu+Hsi4Q9IgyPSg8IhG34iL4KyPQ/QxqIRBx52VY/aCooOlOJzai8r
	 QP7tqEEpPAwXY3k9wp5wob83LFm/ga/kM5BN4YwZYE/vSvSNnjMX6GXcBuRU1usWEmEKg
	 Rwvu6ckuKS4ToGZHyKNs/gFHSdS+Cb1H8WSczAqOzSnQbrkVKwr14j7thy0SHgJ8CEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638458;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=KTWtJ7CsmX9W1gI5TLGPQbbyffTn/FfMZ5euWm5rT0Q=;
	b=E4ViWDwFM1GFl7/S+jHUvf5MFNsAcrHgIx7AsVhUbqQyo0bm1rhhLdgln+n4bbPwzVjy
	 0diETDGE5DsOR1uiCbyOWPrRUQmEO1UUjGpX+U21I9ZyFg52BeV90g9JC2HVWvjC4Xkqp
	 aZ0gn93zbwW+rNyM/7Jcq0VclHZefWd8nL5a78n4DwvibilmM+emXcKSrw0xCvGRCoaUI
	 Sj8Hg8raxE0xk+BaLxD77S2LMT6a3uD5bWbvoHOGQNwcs8BF0cCUyAjSQEas/PPI55zvI
	 fqh22wMqIA+BKWUqp+njs/VwGt7amjOZvPVDXB8aQj3uvG0Je07RDm8v7T02QZM2sCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=tgZta3lq;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=eSNAEIFT;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22DD3606A336;
	Mon,  7 Dec 2026 10:14:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22DD3606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=tgZta3lq;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=eSNAEIFT
Date: Mon, 07 Dec 2026 10:14:15 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796638456;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KTWtJ7CsmX9W1gI5TLGPQbbyffTn/FfMZ5euWm5rT0Q=;
	b=tgZta3lqo6292pvDHzd9q+nggc7QiOmXYai9aSvNEXxrIB+DbKOEQCoD5KqqmypZEHp/W7
	7DT4PCGJ8VkXyZMnKKvChdz59V32JBqe3S8O9pANNtdtQxn58+4yicKo9IIPiLkO4tM6c3
	AvuaB/Y7A9Awlwp4VQWUYVkwn/4BQNWTlVBzy43n0iZLhDHxgNlQSoGkaBH8ocqG6icFyu
	zVEiT2Kqr+dD485oODbDNcGM0O3bGRmZagtniMPS8+nu0MhiBDYxNmiEbNyF0JO+kdUICw
	w6mzmBWXZ2PkbSJ+cwKdxOEoimXZLlDyHw5yGbetaioZsqEwZteyuzuX7KmqLA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796638456;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KTWtJ7CsmX9W1gI5TLGPQbbyffTn/FfMZ5euWm5rT0Q=;
	b=eSNAEIFTgjwJB4Argc1b1X8w+dcS5KInnCkqtU4/lUNjbfYSxdyRQB5NTqab9J+I9irjNu
	3M53nqyC9L+FUSCg==
From: "tip-bot2 for Srikar Dronamraju" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: sched/core] sched/fair: Exclude delayed-dequeued tasks from
 sum_nr_running
Cc: Srikar Dronamraju <srikar@linux.ibm.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261120014946.1355234-6-srikar@linux.ibm.com>
References: <20261120014946.1355234-6-srikar@linux.ibm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179663845503.2286038.17590532439199518039.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/core branch of tip:

Commit-ID:     9c43e16434b291fbbd0b5899233ea1537cfc5f9f
Gitweb:        https://git.kernel.org/tip/9c43e16434b291fbbd0b5899233ea1537cf=
c5f9f
Author:        Srikar Dronamraju <srikar@linux.ibm.com>
AuthorDate:    Fri, 20 Nov 2026 07:19:48 +05:30
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Mon, 07 Dec 2026 11:00:42 +01:00

sched/fair: Exclude delayed-dequeued tasks from sum_nr_running

Delayed dequeue keeps a sleeping task on the CFS runqueue until its
accumulated lag is repaid. While such tasks remain accounted in
rq->nr_running, they are no longer runnable and are not eligible to
consume CPU time.

update_sg_lb_stats() currently uses rq->nr_running when computing
sum_nr_running. As a result, delayed-dequeued tasks contribute to group
load statistics even though they are effectively sleeping. This can
inflate the apparent load of a group and influence load balancing
decisions.

Other metrics collected by update_sg_lb_stats(), such as group_runnable
and h_nr_runnable, already focus on runnable work. Counting delayed
entities in sum_nr_running makes it inconsistent with the rest of the
load-balancing statistics.

Exclude cfs_h_nr_delayed() tasks from sum_nr_running so that load
balancing decisions are based on runnable tasks rather than entities
waiting to complete delayed dequeue accounting.

Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261120014946.1355234-6-srikar@linux.ibm.com
---
 kernel/sched/fair.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index cd13759..fa2b162 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -12277,7 +12277,7 @@ static inline void update_sg_lb_stats(struct lb_env *=
env,
 		sgs->group_runnable +=3D cpu_runnable(rq);
 		sgs->sum_h_nr_running +=3D rq->cfs.h_nr_runnable;
=20
-		nr_running =3D rq->nr_running;
+		nr_running =3D rq->nr_running - cfs_h_nr_delayed(rq);
 		sgs->sum_nr_running +=3D nr_running;
=20
 		if (cpu_overutilized(i))
