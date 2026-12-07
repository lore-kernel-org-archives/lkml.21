Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638462;
	b=4ilwI4CKI7sSeI9Zat+wD2+lhIewDBF6gAwz7+1LmIlbWNgwyPfAApwTS8D+V9LAQSra
	 i8hgWNkV/bbJVOk8WVtczC51NGBCDwRGWdo0vgvkYPmHqjyW+X+q3ma3zSnEh98pUE88Y
	 b+rdxsXql818k+peF8qu21kuptuZa3F8+XwEpaiDDSsrN1x2O+1oFA4rhGjyDQ2/0zQ29
	 HjqJB4ZZ6FqrwYx4lzxHRLDOaHSTfiGhRt3RNDTTie9xN641IrQdYMmHKsk+UqVFCakK5
	 5ovm+5TeAJPJKKpfpEhbHEYHMnYQvhw7Xd8fkmOnIXEvyeTFLR6Bwib17BPKg++StcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638462;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=GieX2oFjJ13SUOTsmKeg0NsRaJ0Mnq71tB1Fzi4rDFY=;
	b=4kBRu80cyRU5qITHz194QZjApAOkGeeNcBDs8OwLau6Psrv8Q0JC3vP6yFJaUWGLlOHa
	 wwtPmVi4gU+/TUiErA/SxTkluoyoX6uWTmkmKBx6W2dAO5MTgYWe4mGKBCu6lPbHtI6XK
	 1N36/rTfAZc5Ok66whRuJOyO3PsSenbU/qzI+IGMxODMfhJuagmzRcireiQ8heJKJY+Jb
	 tsy53yxv6RIQOd+YJtlHd/BXvi9vEsCGUgRrjtwG8FbJuCtOvVybo1fpEMpYzPNPTiOT2
	 pKLhkLB1YhKsY/32L8/7EyNaCl4jpvm6uw+tyVQBohPYdLi7VicgUyCQRUceORqCUlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=b25ctYwz;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Ukni4WOp;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 886DF606A33E;
	Mon,  7 Dec 2026 10:14:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 886DF606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=b25ctYwz;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Ukni4WOp
Date: Mon, 07 Dec 2026 10:14:18 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796638460;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GieX2oFjJ13SUOTsmKeg0NsRaJ0Mnq71tB1Fzi4rDFY=;
	b=b25ctYwzC6ITrXJ71FoNEoHDnVZlKaXE509mxcX1WflLmUbSxzEihJRCKIBEvctpgGqqfM
	kG99yzjJKB/GQFvVNDVcledFaVljGMdKWjh6m9hol3dscS7FlR9P2kMju34RkP/OWw3Fpu
	Qk/Oyo/gTVyZQNnGhTXHAHHoWm35xrxGJRBCsubmKn4rP/bsxZcEtZB3HPAHwJqynng+iE
	H10fItiLf8Woy54ct7IUu8dVAm8VtsJToRrUqFIGO2974LhZy8MXYRz7UrjTarS7eG2IYe
	SHYu89hCC7SS7QXvuw2Kj/+183NuYhWmQFBelYaQmK5mTGwmTvmWa4+YBu1qDA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796638460;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GieX2oFjJ13SUOTsmKeg0NsRaJ0Mnq71tB1Fzi4rDFY=;
	b=Ukni4WOpBcfqDIdiZ18lLWyyy2nnPke3GMDqqQNIt7HL9+0Qsa+5vupjtKpIXUopJDcE15
	B8M5ro+nUd1bsABw==
From: "tip-bot2 for Vincent Guittot" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: sched/core] sched/fair: Use task_delayed everywhere in __dequeue_task()
Cc: Vincent Guittot <vincent.guittot@linaro.org>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Kayra Cizmeci <kayracizmeci@gmail.com>, Li kunyu <likunyu@open-hieco.net>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261126164036.1938852-1-vincent.guittot@linaro.org>
References: <20261126164036.1938852-1-vincent.guittot@linaro.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179663845838.2286038.10796338925712029110.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/core branch of tip:

Commit-ID:     81ce3d904f518e858df98c26c3f676596ce1de9f
Gitweb:        https://git.kernel.org/tip/81ce3d904f518e858df98c26c3f676596ce=
1de9f
Author:        Vincent Guittot <vincent.guittot@linaro.org>
AuthorDate:    Thu, 26 Nov 2026 17:40:36 +01:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Mon, 07 Dec 2026 11:00:42 +01:00

sched/fair: Use task_delayed everywhere in __dequeue_task()

Reuse task_delayed instead of checking flags bit

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Reviewed-by: Kayra Cizmeci <kayracizmeci@gmail.com>
Reviewed-by: Li kunyu <likunyu@open-hieco.net>
Link: https://patch.msgid.link/20261126164036.1938852-1-vincent.guittot@linar=
o.org
---
 kernel/sched/fair.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 2d9d3d6..258648f 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -8354,7 +8354,7 @@ static bool __dequeue_task(struct rq *rq, struct task_s=
truct *p, int flags)
 	update_curr_eevdf(cfs_rq);
 	update_entity_lag(cfs_rq, se);
=20
-	if (flags & DEQUEUE_DELAYED) {
+	if (task_delayed) {
 		WARN_ON_ONCE(!se->sched_delayed);
 	} else {
 		bool delay =3D task_sleep;
