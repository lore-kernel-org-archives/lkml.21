Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738844;
	b=eXh3Rfzm/4CE8gH9Zl844AxCGp+OTW1TblRin5YpRRqoGXI1WFKInBIzvLJ8zi/NdfP6
	 MiwC49OaQA1bcgF8Lw2aAlcOmgXM0Otfa8aUNJ/HmWX7uAlFZYXnWwYmCq7oe/zOajq/W
	 pXM7U3uVllJXHCkxFtWJv9xbeVOYa86niLroODfPeJnJy5hQEanSZY+7nGmMqAcQfVNkX
	 T+UILGSXaN72qLfAi0yoreIR+w9Xh9yIrCwO1BCccDSmKCeNlj7arEZmAaYMnDr30M5wK
	 XFqSWbwzd/GXl/LVrfyYOtx3KaVkmdEpiCs7G6VyYCjX7z/89eGSJr8KCI4cpWXTv5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738844;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=iU9/dp5JsX3cTz221j1rUGMNpAhCWUtYh6krAVwcja0=;
	b=Iydm3ccFX8jB8yKWelBNAnNc9l5hSE/ZSxih9qmeho5MSjqZI9pUBZC+LMJFvt/l/ZvL
	 2fI30QyRTVNIIsyocxp4XCz8EQjVrEofTI91kM8pvN70ATOQSxIMkJ21oWJRLSlJWsOCu
	 9+uFyjlgLwkF15wddiHQs0CTjwRohs70F6GyHVE41xbfh64xCa7x8L2JtmWY2Qk62KE9D
	 3KvD1/phxUH9zuLY3zKXi5yn84kWbuRcuYZC9x6YDSUnU/PuenHxPCozYmAFooAV5U550
	 SheSh6L38tWDUcexa/g687XcZiUal6Khi4H83LQc3KwksyWumKdEKPMOL4S6V0yKaaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=QM3PJwMZ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=JFA4tLVk;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23833606A6B1;
	Tue,  8 Dec 2026 14:07:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23833606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=QM3PJwMZ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=JFA4tLVk
Date: Tue, 08 Dec 2026 14:07:18 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796738840;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iU9/dp5JsX3cTz221j1rUGMNpAhCWUtYh6krAVwcja0=;
	b=QM3PJwMZsY1h6BmfegXXvkzZhBf5Flr69tESPJ0K5YXIq/cW9I/PM8GZs3SU3tmFwyVyoQ
	ursFt6jzoH5gHPgXdjFj1YdicBo1IWox3E0Ll7UgxiPyVad73Z8QsWvOjovxmdUtwzuq3w
	M4qZ3DTxgjdSVpncyIqurIl8tSwNAs1J+UYhNi5Pj4acsbzMLN0r0B3DTgKHH2cixEF0b9
	QvTovbR4wpsdpdQY0zrXY9X5oYPa8yM4z9gv55/gQxkvtbWgmLfHUealHqzWCQgVEuMhAF
	Rq9/FMYVdesI5abgdVRgf+ZgyQMv+LDOiDIoTS5llc8zREejR4o11OF9eTMGvg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796738840;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iU9/dp5JsX3cTz221j1rUGMNpAhCWUtYh6krAVwcja0=;
	b=JFA4tLVka2vqVUWMHAtmEVa9CA3yJlGqu+2cFumRr/cJkx9vaPwNaeTh2vS7s/UsNJb6ma
	yiuGySn4PA8RlyCA==
From: "tip-bot2 for Andrea Righi" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: sched/core] sched/numa: Don't migrate memory on stale placement state
Cc: Andrea Righi <arighi@nvidia.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Ingo Molnar <mingo@kernel.org>, x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261124070011.2498455-3-arighi@nvidia.com>
References: <20261124070011.2498455-3-arighi@nvidia.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179673883868.2286038.2964124251643118606.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/core branch of tip:

Commit-ID:     a22db8286eea835fc08fdeb26e1b95abfd973082
Gitweb:        https://git.kernel.org/tip/a22db8286eea835fc08fdeb26e1b95abfd9=
73082
Author:        Andrea Righi <arighi@nvidia.com>
AuthorDate:    Tue, 24 Nov 2026 07:59:08 +01:00
Committer:     Ingo Molnar <mingo@kernel.org>
CommitterDate: Tue, 08 Dec 2026 15:00:05 +01:00

sched/numa: Don't migrate memory on stale placement state

When NUMA balancing is disabled or NUMA_BALANCING_NORMAL is cleared at
runtime, the memory side of NUMA balancing doesn't stop right away:

 - PTEs and PMDs armed for hinting faults before the change can fault
   much later, and should_numa_migrate_memory() then migrates the folio
   based on the last cpupid, the numa_group statistics and
   p->numa_preferred_nid, as if NUMA_BALANCING_NORMAL was still set.

 - A task_numa_work() queued before NUMA balancing is disabled still
   runs a full scan pass, arming the folios on the slower memory tiers
   for hinting faults.

In should_numa_migrate_memory(), keep the promotion of folios from the
slower tiers, which only depends on the memory tiering mode and the
fault latency, and only migrate the other folios with
NUMA_BALANCING_NORMAL set, so that a leftover hinting fault just
restores the mapping. This covers a disabled NUMA balancing as well,
since the mode is 0 then.

Skip the scan in task_numa_work() when sched_numa_balancing is disabled,
after re-arming the work, so it can be queued again when NUMA balancing
is re-enabled. The memory tiering mode alone still needs the scan to
promote folios, so it is not affected.

Signed-off-by: Andrea Righi <arighi@nvidia.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Link: https://patch.msgid.link/20261124070011.2498455-3-arighi@nvidia.com
---
 kernel/sched/fair.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 547ade1..d387946 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -2910,6 +2910,15 @@ bool should_numa_migrate_memory(struct task_struct *p,=
 struct folio *folio,
 		return !numa_promotion_rate_limit(pgdat, rate_limit, nr);
 	}
=20
+	/*
+	 * Past this point the folio is migrated based on the task placement
+	 * state, which only NUMA_BALANCING_NORMAL does. If it was cleared,
+	 * or NUMA balancing disabled, since this hinting fault was armed, just
+	 * restore the mapping.
+	 */
+	if (!(sysctl_numa_balancing_mode & NUMA_BALANCING_NORMAL))
+		return false;
+
 	this_cpupid =3D cpu_pid_to_cpupid(dst_cpu, current->pid);
 	last_cpupid =3D folio_xchg_last_cpupid(folio, this_cpupid);
=20
@@ -4314,6 +4323,13 @@ static void task_numa_work(struct callback_head *work)
 		return;
=20
 	/*
+	 * NUMA balancing may have been disabled after this work was queued,
+	 * don't arm new hinting faults.
+	 */
+	if (!static_branch_likely(&sched_numa_balancing))
+		return;
+
+	/*
 	 * Memory is pinned to only one NUMA node via cpuset.mems, naturally
 	 * no page can be migrated.
 	 */
