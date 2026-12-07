Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638468;
	b=Idx85e67N4FI0bxHK0m3hNmNSvQgnKw5y6t2dzsSxirg0Y/+MD/w18yR7Jh1VwUEY+Y4
	 rfStvA+EFMR9OOI85S7PCXch0aZY7lPuOOmSaDiFBaV9C7AKutqOCc9/eZDMUjzAOeqH0
	 KYFXDdy915HY7iF7tChccTwPqwAUemOTxDvifVQFC/hfKZLmtluzUfzqhp+M4As/InWBm
	 yWRWwNV5uZ9rwbyY10ZQD+sSe0FxDblTiam+F75ytYFs/NZLG+BPk7WUOB8EVhiNKzHiX
	 4U7jG7qEg7pPXuXzvnTuPgxqrKZcNbUbAKJ/TJ5xTuLia6b/WNSeSP1zHNczV45l1Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638468;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=f0xmqvPGfdecyU5JUa/OmAc8i1OlVxQ++/6/k8/eYxE=;
	b=u9ep0Jq2jBRzOak8oCM+dYM92l4dVfsqUqYuDaS5DxX1QgPv6E66PrPjHnkRFdDyydvV
	 CKGjN9wIylS6cHvHHhc3KOD+s0pnXdFYsBncrSluMXLHkcROTfLp1CjgKa47ah8lcmR4E
	 8Ts4A+JYMDXhOY8wu9HTWGzXr1oJuoGioTT0ggYDG5jo1xRQeeOxlXe2I9L3FBC7X204I
	 0t/nqd/1w3PqavTmgU+Y92sx1BJ/Ik2n+jV9BplOGiXiJYsC4TSVSUPHerAmp+eveRUpW
	 itqXtOfc/ME48RitEcpRmvg+SI7waNJEOr8KaBx58eism+R+LdipuQ6z6ZGX5Q+bWxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="qOUpr/cG";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=TdSn1znU;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D193606A32D;
	Mon,  7 Dec 2026 10:14:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D193606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=qOUpr/cG;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=TdSn1znU
Date: Mon, 07 Dec 2026 10:14:25 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796638466;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=f0xmqvPGfdecyU5JUa/OmAc8i1OlVxQ++/6/k8/eYxE=;
	b=qOUpr/cGfBD68K+GJZckMKSP1G2ZOTmo2gZeR+Q6B1eN0LY6mrf0OKGE0WZjoiOU8eUXBh
	yW0BLuw/I/eL1xU8FOZpSCsBmyOdKesZZrxmD7eXPP4x6srINBcX8z2R9gTB3/NdCv9X3J
	mcptKj7vTptrmMVe3wlafSP0C7LO/kgyq7Tmm9Aof5fMeIx4al8+jS6qLM374MMKia3XFT
	rpk5afSbpYlMlGv27nRuAzZXCdXL/MEFfQOpKumfMFhc3xhTjp0P8SuTu4n3CRPwghcTg/
	nCkWl30FiE6PMRdZUUwLnuJgHzj/umOBap4BhDz9iB3pJWkY63GK+royQtdlng==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796638466;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=f0xmqvPGfdecyU5JUa/OmAc8i1OlVxQ++/6/k8/eYxE=;
	b=TdSn1znUlNlqoAfjs6EZqFWKxxCQUqbR6Sgz+RaoI5mFdjxjdN6bFFqiJldW2LOdT84gjU
	Vvp76cJWj21gaLAQ==
From: "tip-bot2 for Kuba Piecuch" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: sched/core] sched/core: Skip empty source rqs in try_steal_cookie()
Cc: Kuba Piecuch <jpiecuch@google.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261126182255.4146389-1-jpiecuch@google.com>
References: <20261126182255.4146389-1-jpiecuch@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179663846506.2286038.5975998462416023346.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/core branch of tip:

Commit-ID:     b29a53080db7a78aecd57ddf31af9aa8ea01a588
Gitweb:        https://git.kernel.org/tip/b29a53080db7a78aecd57ddf31af9aa8ea0=
1a588
Author:        Kuba Piecuch <jpiecuch@google.com>
AuthorDate:    Thu, 26 Nov 2026 18:24:26=20
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Mon, 07 Dec 2026 11:00:41 +01:00

sched/core: Skip empty source rqs in try_steal_cookie()

sched_core_balance() walks each CPU of each sched domain of a forced-idle
CPU via steal_cookie_task() -> try_steal_cookie() until a matching-cookie
task is stolen or need_resched() is set.

try_steal_cookie() disables IRQs and acquires double_rq_lock(dst, src)
before inspecting @src, even when src->core_tree is empty and no task can
be stolen from @src. On large machines, a forced-idle balance pass incurs
many IRQ-off double_rq_lock() rounds and remote rq lock contention for
nothing.

Return early if src->core_tree is empty via a lockless data_race() peek
before disabling IRQs and locking both runqueues. Missing a task enqueued
just after the peek is equivalent to missing one enqueued right after
releasing the locks; all remaining checks stay under double_rq_lock().

Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261126182255.4146389-1-jpiecuch@google.com
---
 kernel/sched/core.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 29af453..bc0142b 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -6585,6 +6585,13 @@ static bool try_steal_cookie(int this, int that)
 	unsigned long cookie;
 	bool success =3D false;
=20
+	/*
+	 * Lockless hint: a missed concurrent enqueue is like arriving after
+	 * unlock; a concurrent dequeue is caught under double_rq_lock().
+	 */
+	if (data_race(RB_EMPTY_ROOT(&src->core_tree)))
+		return false;
+
 	guard(irq)();
 	guard(double_rq_lock)(dst, src);
=20
