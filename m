Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736752;
	b=Nz0sKkoSPXoSnIQyPyiThN5E9ZpyxSFIWiE9LhHRc0nm+CtfMrdd0xi1XvY552uzHPNf
	 J48pLS/p2lFhaNeyYUybiIVEEdkbT/yICmefZINvzXuJ3PrUZhsOwhX/MeNRmZxpCpyZh
	 /EqBj3kE5icRKh6BfFWh5mQiboqCb9iGVHPv5+ajrllq06cgAbnGcop7bOfaVGJ/AYljD
	 u6QU+2NYxfzdzKky5KCeAAh63DN56oyIKR3FLMz0OIr25Omwe07dmR+OpNMqS/RswRg2+
	 e603kORxOcAAq4rxKkDRiLzpeQyJLGTs0ocgK6niEsGaDXqOUSrkwhTwfnL4f+naBYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736752;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=GBgr860jebNlpRTbQ5t0chYCWJ1DAi1Dt3IqrOcxJys=;
	b=RH6kjje+X4czgQ9Pq9i+XFpjOAJ9stC96ERHcMJMUJCLL1FBrpu9KSaLDvHJvSGYSJ4M
	 uajM7nRG+VgvjB8P1hGSWXFKTURPZbGrlW4JHGSdwg4DNayD0mJLANNO8RSxc9XAtwsvM
	 w0npN/1RQMco0WWWY8pae8FyU3F5Tu/rVl+5VhPw87i3R14wV1npxWJ8eTLiGdmD8VPrv
	 ikJ+7GXzXZao2W7dMIbPaByI3ZV8GgtZsNWqIZ1ZNo4NifmdldO7weFi88FWhCqA00U39
	 K0s8cjI1pfUaAYXen2h2b1BxFJO+ZuqS69x/pMQ7RnFEioUE3dNzpchpqGuyaCZx0Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=WpNam5mC;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=dUdf89AV;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2560606A32D;
	Tue,  8 Dec 2026 13:32:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2560606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=WpNam5mC;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=dUdf89AV
Date: Tue, 08 Dec 2026 13:32:27 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796736749;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GBgr860jebNlpRTbQ5t0chYCWJ1DAi1Dt3IqrOcxJys=;
	b=WpNam5mCY9QVZ8nPMQxnlRXZ4+J+EVIbxTmiaVhgSfLGs9hSM3PmRGug2TZ+QKY/iBgmEy
	vkmc/dRYlDgORPGBLjy+h6M5FuxMZNSdNp97R3GOKfKZjPjqQsuzfcQtifGUV1Yy/ZUVmx
	ZHcv7dhyJt21H2j+ZNMkejahF7kKwcdPBiR05l6VO/rDrEXOK3nbiElLz/IZ7j3awKp/Z0
	u55N/5N4xGEwmAchWpokWQ1UKdkMnl+EP0P3tSoPZRFYNTXAwE04z1jdmLxboRumEe71Y/
	8aGIhoU2+pZFadMSs6Cvl9uy9YwcvLdcj+OMSpbni9+nh2vMsSCQClIiX0JjiA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796736749;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GBgr860jebNlpRTbQ5t0chYCWJ1DAi1Dt3IqrOcxJys=;
	b=dUdf89AVfo6o2gg4kjLVuWhQucAOjSgZevOIWs4K2e9pkOEz0y2KjFBrI4BC+tsHvebMNA
	YOw2dDw1JuK+FNDA==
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
Message-ID: <179673674765.2286038.16228818224738299015.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/core branch of tip:

Commit-ID:     f8f53e3d250249d178e5e087781eca4b3780aa7d
Gitweb:        https://git.kernel.org/tip/f8f53e3d250249d178e5e087781eca4b378=
0aa7d
Author:        Andrea Righi <arighi@nvidia.com>
AuthorDate:    Tue, 24 Nov 2026 07:59:09 +01:00
Committer:     Ingo Molnar <mingo@kernel.org>
CommitterDate: Tue, 08 Dec 2026 14:23:40 +01:00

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
