Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738859;
	b=EuJAoW81m/8ozfyqFf5ZsvSvzMl9HzLQrZS235yLtJOp4zQJoVUv3v2RuFNaxWZxXr5T
	 i8i+8y+ByKpDGaI5m4qoFHRFGbxJHCk/VuOHaG5diWNRYO1JGwTNw3hExSlJTNUd5qCZm
	 a6xyiOJt/+2eLA/0TlhRDqrsHI/aC0MmzrkTH3pyKamrvaH42aGtQ8j+/jv4lg8rsRODf
	 A4IQU3FwkpU7qzaYoA1rEP8ZwHk5kP/EPbu/1n4pl02VIoLfHNUEidRT6Z7Hjzc83Zrcj
	 deHG5EJOhva0/5CmkMBJMhvclozYQZeh9TvRKiITF5gobUUda++OBGI4TenVzFXNu9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738859;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=yZa6y4i4zA2vyx10Sv22R8dPwj2fAHPRSFM9WrtXluY=;
	b=wgL9D0vKj9GQNZmi4iJ07hvmd8P+1zS+/pRL7V41oRiL9menvSYH8+PTwqyUhrVi91tY
	 Etqs8e0R+FD8qeTkRXoVN2YBki84ThKJDdB/PpUeX9RNhFhnzeKWVIuaCVgBa88qvSUp8
	 /XISkmwatwMN7vTQl9ylHJ7FEVCgHKmMo6IWPLVYQroPufEbmQWY45iwQ2CIl+VAnAkeT
	 MO4o59wc/TqTDkV5q0EAgV52/OEGGWlxNrcqTecRJ6F0GyHoI/6s/dk9GJgBZ/umQucR+
	 idjWcnKMukOMH1MxEbisnHUlCvSflRvaVypNqjYjA5M5TQMsNrwyTqDI4URKD6Nm3RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=vbgSeRbV;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=BGrKDLmu;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56CCA606A692;
	Tue,  8 Dec 2026 14:07:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56CCA606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=vbgSeRbV;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=BGrKDLmu
Date: Tue, 08 Dec 2026 14:07:25 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796738847;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yZa6y4i4zA2vyx10Sv22R8dPwj2fAHPRSFM9WrtXluY=;
	b=vbgSeRbVALnPziZJXvKPnj/LF4eOvuP9RxrhIIh8L3/NhtvDgXh1i3Fc+UqMSkdbGAEFNJ
	Rmf4cmtpb5l017KSbnczG5rqS+s18RSd4mWFzbaWDa7oDjRQR+wSADqdKQRXO35PapLaCQ
	0Y2bzmr+cWDo+Q+AxIRJy6JlQwWpLHY/PY3yRoxe6zqDiAngvTs/x89V8RGB8KbAkHJb6y
	ZKrcC92yVrbvb869F5X8JDHuzHWk7AITPtp06fotu0TuPwDS1ifc3pX6pOfCU2J0goetU6
	YVoVU11W6n69EFMGD8IKPYxuck0mUWYd89HvJrKUu/QC3TjZh6lqljBj46ctKQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796738847;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yZa6y4i4zA2vyx10Sv22R8dPwj2fAHPRSFM9WrtXluY=;
	b=BGrKDLmuZ7R3L9DnW2YzNJd8WRquqDobg5uXsnNnATYBsi1Q5rVVS6EImbNZIUDNCioyco
	7+RD9D+gm4h9RxBw==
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
Message-ID: <179673884571.2286038.14873622693131535005.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/core branch of tip:

Commit-ID:     68690382d947a211b6be21bf6b922e77aefa0688
Gitweb:        https://git.kernel.org/tip/68690382d947a211b6be21bf6b922e77aef=
a0688
Author:        Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
AuthorDate:    Thu, 19 Nov 2026 14:07:12 -05:00
Committer:     Ingo Molnar <mingo@kernel.org>
CommitterDate: Tue, 08 Dec 2026 15:00:05 +01:00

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
