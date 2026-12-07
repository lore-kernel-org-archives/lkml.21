Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681333;
	b=h2URH+1pGaGYBFZhlgEZHkFGLPK1ecMzX+I4Ps/k9bJtnAyXHmtrjHlhk9aOWBmnvrsn
	 uOs1wWISo7b5a9ozE6OQL/s1ScFDaFa6ELEbyIG6RYB7+APvLPNc7da+C3oOSNVHXH5Gu
	 zadhsDUnmsz/5BT2q7+KorOi9CMvr3+W56+GHl1BfyeVxYkCtoBexIboCkn4xHJ+nWg4K
	 PnC2dpfO4frhX5UK4XCgolnpK6YC3gEP+yZsX52cq5Hn/k/nm9KMUlRnTImGbmlAl8L7a
	 uqc7ViEZmctGQfGErywtVdxZGvveIWMguwcE+iGdtAPKN2Z8nq69hbKj4g28t0wnuOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681333;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OtwAg4sASwaf/w8QPKQAAwQ0FqC1imdI4NmZfnKOYNk=;
	b=ipBg3tyiZj+mMkzXK08CiAZtTNY6RkkAwF2gpDmJoIbMaoy+gEQvtdMb6YEDHjvYJgxK
	 1kTm/oliIC7am+HM4y+A/n/Qj3rmUIqUGgffW/54EOV6rSLG6EVioXe4CYnDNnO0MS0e+
	 VoWMBws2hWlGNTaTEmF0oBZW4m5wk7tuE2RenI60ByBoIb51FPzPorrIpfETke4A7JbdY
	 pDBhcT6iHnUV0UO5vCw6uZxi9283ddMCdF4fgN0cIrh3Ywuhy4IW+rzi3x6Sc19lz1aY8
	 BhCPasykgSVKZejkDr2a5mCSrKUyk/SUP2DGCrsiUtIILnyg3UIy8N2E+36Bb6L6Jaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=i74uGqF+;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3680606A6A6
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:08:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3680606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=i74uGqF+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796681326;
	bh=OtwAg4sASwaf/w8QPKQAAwQ0FqC1imdI4NmZfnKOYNk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=i74uGqF+oADI9dr6SwacMUJRGDeAOZE/Nh6GVyHEa9myw+Zbd4zYBMPoAw/q50KGX
	 lYKEtIwZsrR9h/+nIP0rrTVNorfAG9JvlnriBgHz/yOXsQMxl80QaBRoH0KAqO9/G1
	 ++SL6aZNj62BTwcHHIXAHPUoa+M1QvHI68nmgD5BtjWMEZdIzrO0EfbPP9Es3Hc2I4
	 PVEBm0SWnpQSzJFLrmQ0E7SVCUb6dKuXYP/sBbThbiKSEpxD3UCepxq36xt8Dgxnqu
	 3I8ri6EqdIsUqDDzBiL12/zSAtReyzBlOpQdrPpHDMGzSeaJlvPY9i+jrKiQuoGVP4
	 UgzF+tjKmMGBw==
Received: from thinkos.internal.efficios.com (unknown [IPv6:2606:6d00:100:4000:cacb:9855:de1f:ded2])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jjx7y15gLzc08;
	Mon, 07 Dec 2026 17:08:46 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v14 36/39] sched/deadline: Keep a reaped deadline task in a rebuild
Date: Mon,  7 Dec 2026 17:08:38 -0500
Message-ID: <20261207220841.513911-15-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-248360@kernel.org>
References: <cover.1796296313.git.mathieu.desnoyers@efficios.com> <44135091542c76aa297063a36b531c9371543ff0.1796296313.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-248360@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> Does taking task_rq_lock() unconditionally here regress exit scalability
> when SCHED_DEADLINE is not in use?

Yes. Every reap took the pi_lock and the rq lock of the task, under the
write side of tasklist_lock. In v15, dl_task_unhash() will first read
dl_bw without a lock, and return if it is 0. __sched_setscheduler()
will hold tasklist_lock for reading while it admits a deadline task.
exit_notify() sets exit_state under that lock for writing, before
release_task(). So an admission either ends before the reap, or sees
exit_state and refuses the task. No admission can then raise dl_bw from
0 while dl_task_unhash() runs, so a 0 read without the lock is final. A
reap of a task without bandwidth will cost a read of its dl_bw. In
exchange, an admission of a deadline task waits for a fork or an exit
in progress.

> Can this generation check drop the bandwidth of a live task on
> dl_departed_list whose dl_bw_gen is older than dl_bw_gen - 1?

Yes. The test was written for departed tasks, and this patch puts tasks
that still run in the class on the list. In v15, the clear will count
such a task on the CPU that the walk would pick, whatever an earlier
rebuild did. If the clear leaves such a task out, the walk will count
it, without the test of dl_bw_gen.

> When the recorded dl_bw_cpu is still active, can dl_clear_root_domains()
> charge a live task on dl_departed_list to the wrong root domain?

Yes. The record goes stale when the task moves inside its root domain.
A change of the partitions can then put the recorded CPU in another
root domain. In v15, the clear will count such a task on the CPU that
the walk would pick, not on the recorded CPU.

In the third case of the review, a deboost before the clear, the task is
out of the class again. Its request in dl_bw_skip_gen stays, so the
clear counts the bandwidth that an earlier rebuild dropped. The release
at the 0-lag time then removes it. So the task is counted until its
0-lag time, as for a task that the rebuild did not drop. v15 will leave
it as it is.

> Can this check drop a task's 0-lag bandwidth if a rebuild races between
> do_task_dead() setting TASK_DEAD and task_non_contending() calling
> dl_task_depart()?

Yes. The clear reads the task without its locks. It can see TASK_DEAD
or a deboost just before the task departs. It then leaves the task out.
In v15, dl_task_depart() will count a task on the list that the current
rebuild left out.

None of these three races was reproduced in a guest. The window of
each is narrow. A Spin model of the root domain accounting, with two
root domains and three CPUs, finds all three when the v15 fixes are
reverted. With the fixes, it finds none of them. With one task, it
searched every state up to four rebuilds. With two tasks, it searched
up to two rebuilds, or up to one rebuild with a change of partition.
The model does not check the third case of the question on the wrong
root domain. That case was checked by reading.

Thanks,

Mathieu
