Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640121;
	b=1FuNVVIWv6+Vj4PIOr0VOwETloOmFY7gMUyiX/w+GRjZhwPk3sqGtZelZcCHbQLnqbVD
	 2EgmPhGlpQ1QOGnUAIimZa2Vu3xlDVdWnC4pLIuFWvDbBIyN+juZv4CJyaijiEfZYRrct
	 oLlmVjMIrpJl2c7JkbEHBoSEM1Te1uu5Mu7QJd589nkf5hdwMmZkOSqq4iq+thsr+Zi6M
	 6PJ+cb0TNIPpof1nWx5V8cDJ6Oqg++5g/ckiDOznB9buEKrFqfJQvGMhR4yQUKOcKNhW/
	 NGo5G6BXJ4j4/lt4V3E8e2KmWzqvoQK22c5LjXk5oy4F/RGIU4EVHdciWEVn9bjKpig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640121;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=qZFBYb3XUCuWGHNOdCsy2F6LRKE/uM4C3TWazJdA1NQ=;
	b=1qPOSI9KJ5gJebZH6QyqnzDAZPomriLZhRcHeYFohco/ycwzjuIMnGX2cXGzdzl1cw6n
	 u2TucvMO0f2YteXDJ43ByTNgatQWV6/Ik6nXavv+ypqb22kW13P2GYtTuuHLKO1HvtRWM
	 J+jubDMaBFAhpa5Xba67Yhm1f3BginOR6apNML1SnR2chue6GZW7K0033o4KkWURKTlu+
	 LbLAkaQdnTKOiqwKoh3c9J/+t+giEY7TmbSCpxVwGlvkboSO8QQScXPGlKv1ZlxAfUtam
	 MOTDdzAXSlFe13PHpTWwSD7e7V4AhMB6p7YU7kr3A13m7igdSTbtaJOAmPu+/0ECiPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=SIQMc2pu;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=SPB44m95;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7887606A32F;
	Mon,  7 Dec 2026 10:42:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7887606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=SIQMc2pu;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=SPB44m95
Date: Mon, 07 Dec 2026 10:41:56 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796640118;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qZFBYb3XUCuWGHNOdCsy2F6LRKE/uM4C3TWazJdA1NQ=;
	b=SIQMc2pufYGe0DSI0NqnGWne9IRq6cUD5FgX5Wty8fJB+MYAd7cMq9FHQcsEuad86mMMlw
	sjCR2phqa+KfcqgzIs4L0tdWlVKuWFZPEkm1K9utjD2ixwj/kqmfoTN+lMpWo3acmqJhtN
	lgyrN6T500BT93c7vqIF6FpZdHhSQCTsyKqwSES/LXuM7rac/HmXCGnD1V1NVqoli8okb1
	BhvuD/Jt5gMo6DxULkoUJzr496MlZiVkmnh9uZMd/mV8ZVMMOWBEBrGUuS3/bCaY/JHIZz
	+fS1nvDgJNo/ZfxUK+eFCGw23BIFs2A+jRxVC3jY5pnu+1eLQXkidX2J+PqpBw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796640118;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qZFBYb3XUCuWGHNOdCsy2F6LRKE/uM4C3TWazJdA1NQ=;
	b=SPB44m95DQKXgAmrivYbSWT+W5DiAkgKofZjm624sRzuzJTnXHv2j2eRMM19E6Jnp/0pDp
	tN8ioL2RiqMS7kDA==
From: "tip-bot2 for Mathieu Desnoyers" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: sched/core] sched/debug: Show the deadline bandwidth of each runqueue
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Ingo Molnar <mingo@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: =?utf-8?q?=3C9a7c654f9a8abde626f2c0e3072d874b2f3bfe41=2E1795115?=
 =?utf-8?q?075=2Egit=2Emathieu=2Edesnoyers=40efficios=2Ecom=3E?=
References: =?utf-8?q?=3C9a7c654f9a8abde626f2c0e3072d874b2f3bfe41=2E17951150?=
 =?utf-8?q?75=2Egit=2Emathieu=2Edesnoyers=40efficios=2Ecom=3E?=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179664011658.2286038.797531419245675097.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/core branch of tip:

Commit-ID:     c320b18d0bce6f3af31d9b9ad38cff4690c93512
Gitweb:        https://git.kernel.org/tip/c320b18d0bce6f3af31d9b9ad38cff4690c=
93512
Author:        Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
AuthorDate:    Thu, 19 Nov 2026 14:07:12 -05:00
Committer:     Ingo Molnar <mingo@kernel.org>
CommitterDate: Mon, 07 Dec 2026 11:33:04 +01:00

sched/debug: Show the deadline bandwidth of each runqueue

For each CPU, sched_debug prints the deadline bandwidth of its root
domain. It does not print the two sums of its runqueue. this_bw is the
bandwidth of the deadline tasks assigned to the CPU. running_bw is the
part of it that belongs to active tasks.

GRUB reclaiming depends on both sums. grub_reclaim() takes this_bw -
running_bw as the inactive bandwidth of the CPU. The more inactive
bandwidth, the slower a reclaiming task uses up its runtime.

The kernel warns when a sum wraps around, and when running_bw exceeds
this_bw. Bandwidth left behind in this_bw triggers no warning.

Print both sums. The deadline_bw_test selftest added later in this
series reads this_bw in its params_waking case. It checks that this_bw
is back to its first value once the tasks of the case are gone.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Tested-by: Marek Szyprowski <m.szyprowski@samsung.com>
Link: https://patch.msgid.link/9a7c654f9a8abde626f2c0e3072d874b2f3bfe41.17951=
15075.git.mathieu.desnoyers@efficios.com
---
 kernel/sched/debug.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/sched/debug.c b/kernel/sched/debug.c
index f3dbc22..ae221bf 100644
--- a/kernel/sched/debug.c
+++ b/kernel/sched/debug.c
@@ -1186,6 +1186,8 @@ void print_dl_rq(struct seq_file *m, int cpu, struct dl=
_rq *dl_rq)
 	SEQ_printf(m, "  .%-30s: %lu\n", #x, (unsigned long)(dl_rq->x))
=20
 	PU(dl_nr_running);
+	PU(running_bw);
+	PU(this_bw);
 	guard(rcu)();
 	dl_bw =3D &rcu_dereference_root_domain(cpu_rq(cpu)->rd)->dl_bw;
 	SEQ_printf(m, "  .%-30s: %lld\n", "dl_bw->bw", dl_bw->bw);
