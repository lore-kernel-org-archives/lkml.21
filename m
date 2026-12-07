Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637797;
	b=TQzAm5RHcO8/lqxdf9ICZTJxw/hFkElD+6NN+Vz9pc3vETchZCCpeFlwWCJBSg/I1phq
	 4FwejJRxZ8IKKm12h7TsccZWcS8SKT7aDUx3vBRDM4OXVUlIlcLCt8TI0HN3w9WdR4hDW
	 BiP7eaio5nZrcWdve1FKHq5R2j+E/p1Pdq+L/tDJsqODSW/8rdbogaUw/v+lsigqJw/1g
	 7+B/vRgXovRj4G0A3UtBeGM3kVC8r1Yfn6hQ1CsHNPPd7QC/cTJSyt90ty6XaosL+2WbX
	 ge9XH3IyNOeuUtge5TRH8CjE7DxwB8hTZFY2qRaixo2eYX6Uzae95dUM0p5DgKeClkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637797;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=NCJPv1p6YjHfl33h1ZhaE8c9e7DD3GYmxFhxCBZug/A=;
	b=ycgS/c8zleM9HNhyROZWSE9WphnaCNvEqAtgCxKl1QOS0wtMRSzJYchDIFuwJrHVCuGs
	 fu5vCQjxi2AO8plDi7+0v+ySR06xx5ieb0bwh/85lBSZE6LMHtKljHoJI6oKSPJqFHi9f
	 Dy1YK9hEjdmsRNeyoEEtHI/D5hKfHmtPVHUMP6SHY9TCeOUVct4zwyb3r6i51eppvm5TZ
	 dodRZw0sAPPPsOekymD9Y1XZPanq50iHuZL8fsf8BEvr9NQriZOHwgevbv1LCIlyzDJ1Q
	 j6rGUMer0xDhOniNG88EXtHvRn2Dv97VuX1lOb9uTUlBJeiKv1rkuaMv4YSncXUCCrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="B/1zsZiz";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=rAe7tHyP;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36381606A321;
	Mon,  7 Dec 2026 10:03:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36381606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=B/1zsZiz;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=rAe7tHyP
Date: Mon, 07 Dec 2026 10:03:07 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796637789;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NCJPv1p6YjHfl33h1ZhaE8c9e7DD3GYmxFhxCBZug/A=;
	b=B/1zsZizPv+fzd4ytwawryVpgb1canRU5SkkLyn2vHIr602CuqEaEN0zqpLJAkh6oB6EY/
	ewpeqdUbR/EmFViqDdsVvZKIcsIbmmTgdVowyvKtBeFKofWz1eis9TlCkgvpnG+RRUKff9
	GKsVbuAwafTs6Z0yXxbaoZoxirPLIv9la0hBUGD4kbqRRc7q4iB1HdoU6wRvdfrNfNxY5W
	tfyEn7SI1JWBPnyFt7mffIuRnn7boiBRirwVUQuIjR2Fy8jXVwQUDPOJFgzTY5Dh7hpesm
	DDxbEHJtf5hWP24WkaPWiPBy+QPiCnE1lTX5gsYpLM/Wj7ap9wIyPClD7kgfnw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796637789;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NCJPv1p6YjHfl33h1ZhaE8c9e7DD3GYmxFhxCBZug/A=;
	b=rAe7tHyPoJSSxTZEq0/6BU+a9Y8X5cxW8FF7p8FTVxT3ZqzmVvaiI2NgaUlcr12CXovdkw
	EzKCr9LbCmGy/wBw==
From: "tip-bot2 for Chuyi Zhou" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: sched/urgent] sched/fair: Use the task's cfs_rq for PELT on
 delayed wakeup
Cc: Chuyi Zhou <zhouchuyi@bytedance.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Kayra Cizmeci <kayracizmeci@gmail.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261204122046.2745532-1-zhouchuyi@bytedance.com>
References: <20261204122046.2745532-1-zhouchuyi@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179663778762.2286038.2053280868072657103.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/urgent branch of tip:

Commit-ID:     0cc4c16b6375e4194f70d15f2395b2a12f466537
Gitweb:        https://git.kernel.org/tip/0cc4c16b6375e4194f70d15f2395b2a12f4=
66537
Author:        Chuyi Zhou <zhouchuyi@bytedance.com>
AuthorDate:    Fri, 04 Dec 2026 20:20:46 +08:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Mon, 07 Dec 2026 11:00:40 +01:00

sched/fair: Use the task's cfs_rq for PELT on delayed wakeup

A task's PELT averages are tracked on its group's cfs_rq. With CFS
bandwidth control, that runqueue's PELT clock excludes time spent
throttled.

When a task marked for delayed dequeue wakes up, requeue_delayed_entity()
uses the root cfs_rq for EEVDF placement and also passes it to
update_load_avg(). If the group was previously throttled, the root clock
can advance the task's last_update_time past the group clock. The next
update on the group clock can then see a negative delta and reset the
timestamp without accumulating load.

Pass the task's cfs_rq to update_load_avg() on delayed wakeup.

[peterz: rename requeue_delayed_entity()]
Fixes: 85570f10a4c6 ("sched/eevdf: Move to a single runqueue")
Signed-off-by: Chuyi Zhou <zhouchuyi@bytedance.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Reviewed-by: Kayra Cizmeci <kayracizmeci@gmail.com>
Link: https://patch.msgid.link/20261204122046.2745532-1-zhouchuyi@bytedance.c=
om
---
 kernel/sched/fair.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 8a55571..cf9133e 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -8073,7 +8073,7 @@ static int choose_idle_cpu(int cpu, struct task_struct =
*p)
 }
=20
 static void
-requeue_delayed_entity(struct cfs_rq *cfs_rq, struct sched_entity *se)
+requeue_delayed_task(struct cfs_rq *cfs_rq, struct sched_entity *se)
 {
 	/*
 	 * se->sched_delayed should imply: se->on_rq =3D=3D 1.
@@ -8093,7 +8093,7 @@ requeue_delayed_entity(struct cfs_rq *cfs_rq, struct sc=
hed_entity *se)
 		cfs_rq->h_nr_queued++;
 	}
=20
-	update_load_avg(cfs_rq, se, 0);
+	update_load_avg(cfs_rq_of(se), se, 0);
 	clear_delayed(se);
 }
=20
@@ -8105,7 +8105,7 @@ static unsigned long enqueue_hierarchy(struct task_stru=
ct *p, int flags)
 	int h_nr_runnable =3D 1;
=20
 	/*
-	 * Accounted via requeue_delayed_entity() calling
+	 * Accounted via requeue_delayed_task() calling
 	 * clear_delayed() when delayed task wakes up.
 	 */
 	if (se->sched_delayed)
@@ -8178,7 +8178,7 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p,=
 int flags)
 	update_curr_eevdf(cfs_rq);
=20
 	if (flags & ENQUEUE_DELAYED) {
-		requeue_delayed_entity(cfs_rq, se);
+		requeue_delayed_task(cfs_rq, se);
 		return;
 	}
=20
