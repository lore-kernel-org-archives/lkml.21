Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660611;
	b=uOo41yavU62qRtPo//YvCjyGL3t1QZEgJfTKuzZfV1xbY0ilJndTPeDfDvW9hzuTFJsD
	 1w0sm9H3TQHaZ8wIeT17O7afpgaoj9CTU+ONFVFHVRUrSvB63J5SnHLca3LgXkiYVnjnO
	 wV11LwwyTUGE4hvQ4G4z+U2AruMt5akFP2Hg4juPiLoWsXl6udjjdxtwymJAWcBSWvkyJ
	 GVit6laLvkqCnG2Ff8OXh7owVb14HzE7Bgz7dsFigkieU2CV5bNsA+ckZ/Lggta+EJzIh
	 gpCK2SFQ1ULHiQvU/2DlYScbc7F5Yix1892AUjNQFLd9XuqCLjqHA/FgXmheoizlVxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660611;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=x0RrAlsREgJ2dIdpJh2CtV101RiacNI0nJ8XhTr3UgM=;
	b=gc+v8zaVpzsUvuEQtwSmajCllogR9VU9Aj+3/6XWnXthiUMAkJpfWzs6Jtxh17XNouzA
	 c6O69d/y4q3kEEsEpDppIwRJolhwPjXzqFxSMGxpLyhzvtTkyucYFK0lvvBeo5qknuCsE
	 UMEnFHfpT7RLXl28tcVKyaMGKo4Bt/xPdEXqdHrjL0Bup8eswpHpe0pdx/9zqqwwhchW/
	 nty+LXUSNHPvs/+dIMRm3hAPNVN7wPl/M/GE1xtJsa4EUNndZxNPY6vO8Ffj29Ae8+jcg
	 0o2aHYwiuRvfp5ONguiliyk8/DKjsyPaMNqeZgtUrLVrvYu40jCamHWewY/qTcZpS1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=jtehxPc3;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=dX1G6Pj4;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A094660A261B;
	Mon,  7 Dec 2026 16:23:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A094660A261B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=jtehxPc3;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=dX1G6Pj4
Date: Mon, 07 Dec 2026 16:23:27 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796660609;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=x0RrAlsREgJ2dIdpJh2CtV101RiacNI0nJ8XhTr3UgM=;
	b=jtehxPc3eDx3WvZsIFyc4EnXeWXlCpHwzW39cmbyyE/rtjCgbLwKRMULSpQD7hFkjmmrir
	D5nlnt/SMOQDhJOIEw+ihrNjZkH+meZCUkFpzwD3VhnakGTYbz1D008vdghAf5RvY+su+o
	NJlaG69KpZQeo1T53oeyeIhJGl4Lc6WquHzqxCiAgsW5vPnKqb/QDg5TY2DnJ1wA0mnD6T
	a7O6aaq6ICKBxGKEJrAOQa49a8VebOYnwHartTy3Qs2zxq0/n/8PMc/UZ2mXxdzJ7dCTuo
	1Ik+8sqxObOIfnsMaRj3rW/ZoSp7/t5saDcm2k8nRksAhwmbxbmgmzdTDKOjtQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796660609;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=x0RrAlsREgJ2dIdpJh2CtV101RiacNI0nJ8XhTr3UgM=;
	b=dX1G6Pj40bIwTRXIt7+8p/6rKJEzGPahjpUsiikHj34XZGx2S13faXhTeSGAbMvvyiRNzG
	OMWIz7vqG38kVUBA==
From: "tip-bot2 for Mathieu Desnoyers" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: core/rseq] sched/mmcid: Give no concurrency ID to user workers
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Thomas Gleixner <tglx@kernel.org>, Karl Mehltretter <kmehltretter@gmail.com>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: =?utf-8?q?=3Ca90ebc59893e6a994c5f93523e688e611960536a=2E1796169?=
 =?utf-8?q?827=2Egit=2Emathieu=2Edesnoyers=40efficios=2Ecom=3E?=
References: =?utf-8?q?=3Ca90ebc59893e6a994c5f93523e688e611960536a=2E17961698?=
 =?utf-8?q?27=2Egit=2Emathieu=2Edesnoyers=40efficios=2Ecom=3E?=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179666060771.2286038.5366453171932539435.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the core/rseq branch of tip:

Commit-ID:     4f38d23edb2494f07295bbe4d10e6abbb7ffa590
Gitweb:        https://git.kernel.org/tip/4f38d23edb2494f07295bbe4d10e6abbb7f=
fa590
Author:        Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
AuthorDate:    Tue, 01 Dec 2026 19:27:52 -05:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 07 Dec 2026 17:18:38 +01:00

sched/mmcid: Give no concurrency ID to user workers

The workers of io_uring and vhost are PF_USER_WORKER tasks. They are
threads of the process they work for, created with CLONE_VM. They run
a kernel function until they exit. They never return to user space and
have no rseq area, so nothing reads their CID.

But sched_mm_cid_fork() makes them users of the CIDs, like every task
with an mm. The kernel aims to keep the CIDs below the smaller of two
counts: the users, and the CPUs they may run on. User space can then
keep compact per-CPU data indexed by CID. A worker adds to both counts.
In per task mode, it also keeps a CID which the threads of the process
cannot use.

An io_uring SQPOLL thread without a fixed CPU sets its affinity to all
online CPUs when it starts. set_cpus_allowed_ptr() does not limit this
to the cpuset of the process. The allowed CPUs of the mm only grow, so
they stay wide after the worker exits. The CIDs then spread over more
values than the process has CPUs. They stay below the number of
possible CPUs, so nothing breaks.

In testing, a process in a cpuset of two CPUs created an io_uring with
an SQPOLL thread. Its three threads then read mm_cid values up to 3.
The Sashiko AI review found this case.

Skip user workers in sched_mm_cid_fork(). Their mm_cid.active then
stays 0, so mm_update_cpus_allowed() ignores their affinity changes.
Kernel threads are already skipped, as they have no mm. With this
change, the three threads read mm_cid values of at most 1.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Tested-by: Karl Mehltretter <kmehltretter@gmail.com>
Link: https://patch.msgid.link/a90ebc59893e6a994c5f93523e688e611960536a.17961=
69827.git.mathieu.desnoyers@efficios.com
---
 kernel/sched/core.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index fea9aec..2da00ea 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -11028,7 +11028,11 @@ static void sched_mm_cid_fork(struct task_struct *t)
 	struct mm_struct *mm =3D t->mm;
 	bool percpu;
=20
-	if (!mm)
+	/*
+	 * A user worker (io_uring, vhost) never returns to user space and
+	 * has no rseq area. It needs no CID.
+	 */
+	if (!mm || (t->flags & PF_USER_WORKER))
 		return;
=20
 	WARN_ON_ONCE(t->mm_cid.cid !=3D MM_CID_UNSET);
