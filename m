Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738842;
	b=ZF2/LAIDCKlT/tXlsonaYAwbzPKzTYaFzSsBTC905tH+fa1egX6dzgffMXUouejhHPzX
	 y3gw7G8oAfqBWdN/k5PCrE7dGEGY/Wk16sGSx12vktE6Xoxi442hiSYubunbyg6rZXa5D
	 SwWIJbN9jNEAEFT2eWVw+4eKx4HCTWEC5K8L9G8uL4YMm5sYJntJDnnQDSiNdpWExMrw4
	 bhdWwt+aNf3RwfyWRbO3Z3H1XUnYbV+oYUdK9CwUlRMPtblntWdUOm0IdGEBT8ot/ZGPu
	 JiHnn3Id0rj2ARH/g1J8pO+kGpJs5WFErYk9op7Tq4e5poSQTPGZFkrk4oaApG/Ucaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738842;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=CZEIJuPxy6ruYjNmQh3DHOolQkLsYkaOUE0uVsbORfQ=;
	b=yYyNjSClOUP+7suvQGhp1jpZ8L60jG4NJQgktK2jdLCdcDHRQW1BVMGfuqyweKjmx1YW
	 hI/NjvLwhP5hlS8i30z+p15Kvb8BygX7ofqx2wOvHlmyMLw8LlzqPAyPF7d9qJZK/2Rjy
	 Z54biNOyaDX2GsRRIq1cY0wCSsqqF2P+pdF5We6LtA0Izvwzx60EFMlwHizuzbPlZkd0I
	 Pnw7NdclVSuTj/6qwmZLZMtXSbaMLcK3+aMOttq/3DVG7qOvkpRNx359M0D3aCKswSUSg
	 iYjU77xRITqgWJXbSPJQnKoLDlFjLWPs575i39z9/Hxl+lOUpnHQGY4+IP0sSx3mv1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=YpvcJvu6;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=FxPxuSwt;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E531606A699;
	Tue,  8 Dec 2026 14:07:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E531606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=YpvcJvu6;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=FxPxuSwt
Date: Tue, 08 Dec 2026 14:07:16 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796738839;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CZEIJuPxy6ruYjNmQh3DHOolQkLsYkaOUE0uVsbORfQ=;
	b=YpvcJvu67ExyqqW5x2LZBWAyw0LbftW5W0CbQ5dnQMjMT9C6DWkoJFw6aJfTSm3elWnf9z
	g0+rqIEjEcNGm2ZzepCu1OqQPAxWEzspHnxlbwcaABfJdKsEWKcWUpg9UG026c87UKzhk6
	Vg8pbbjAvO9f5g+QwtD8JUWX8g2FDCmwcJ9MWu+p0O+v76bflaQsLLiqYg22Es4QIILQ2s
	4HzcLUwQRu7AP5Kj5GOc1IvNO3RCYTv/iFxL9my6zJs7TjJt6Skigwb2ZUxhnTAd0iNWPO
	9u2OrzdSCp6n6W07+RwyL59suXbBJAe2xv8l+AnVDa30S2zVNNleUkUO/abuNQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796738839;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CZEIJuPxy6ruYjNmQh3DHOolQkLsYkaOUE0uVsbORfQ=;
	b=FxPxuSwttT101FED/NAxFT6AT2q3kLDeRjtznDPnQR7HA31yk4dHofcoXrDc4MafgaW3Mu
	EMQC20g9yqD0R5Cw==
From: "tip-bot2 for Andrea Righi" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: sched/core] sched/numa: Only pick a fair task as a swap partner
Cc: Vladimir Vdovin <deliran@verdict.gg>,
 Peter Zijlstra <peterz@infradead.org>, Andrea Righi <arighi@nvidia.com>,
 Ingo Molnar <mingo@kernel.org>, Balbir Singh <balbirs@nvidia.com>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261124070011.2498455-4-arighi@nvidia.com>
References: <20261124070011.2498455-4-arighi@nvidia.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179673883629.2286038.5797297398153684717.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/core branch of tip:

Commit-ID:     af472be82873f9e0f184a44ec22aabb3a88c9577
Gitweb:        https://git.kernel.org/tip/af472be82873f9e0f184a44ec22aabb3a88=
c9577
Author:        Andrea Righi <arighi@nvidia.com>
AuthorDate:    Tue, 24 Nov 2026 07:59:09 +01:00
Committer:     Ingo Molnar <mingo@kernel.org>
CommitterDate: Tue, 08 Dec 2026 15:00:05 +01:00

sched/numa: Only pick a fair task as a swap partner

When NUMA balancing migrates a fair task, task_numa_compare() considers
the task currently running on the destination CPU as a swap partner and,
if it picks it, migrate_swap() moves that task to the source CPU.

The task running on the destination CPU may belong to a different
scheduling class: an RT or deadline task, or, with sched_ext in partial
mode, a task owned by a BPF scheduler. Moving such a task is wrong for
two reasons:

 - its placement is driven by its own class (push/pull for RT and
   deadline, the BPF scheduler for sched_ext), which fair would override;

 - the swap is weighed on task_h_load(cur), but the load average of a
   task outside the fair class isn't updated, so the decision is based on
   whatever load the task had when it left fair.

Treat a task outside the fair class like a kthread: never swap it, but
still allow the migrating task to move to the destination CPU alone.

Fixes: fb13c7ee0ed3 ("sched/numa: Use a system-wide search to find swap/migra=
tion candidates")
Reported-by: Vladimir Vdovin <deliran@verdict.gg>
Suggested-by: Peter Zijlstra <peterz@infradead.org>
Signed-off-by: Andrea Righi <arighi@nvidia.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Acked-by: Balbir Singh <balbirs@nvidia.com>
Link: https://lore.kernel.org/r/20261002124559.10367-1-deliran@verdict.gg
Link: https://patch.msgid.link/20261124070011.2498455-4-arighi@nvidia.com
---
 kernel/sched/fair.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index d387946..ea90e0c 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -3223,8 +3223,14 @@ static bool task_numa_compare(struct task_numa_env *en=
v,
=20
 	rcu_read_lock();
 	cur =3D rcu_dereference_all(dst_rq->curr);
+	/*
+	 * Only swap with a fair task: the placement of a task in any other
+	 * class is driven by that class, and its load, which the swap is
+	 * weighed on, isn't tracked by fair. Moving the task alone to the
+	 * destination is still allowed.
+	 */
 	if (cur && ((cur->flags & (PF_EXITING | PF_KTHREAD)) ||
-		    !cur->mm))
+		    !cur->mm || cur->sched_class !=3D &fair_sched_class))
 		cur =3D NULL;
=20
 	/*
