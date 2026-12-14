Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259129;
	b=vgrER2nuxUBziT3o9053XZ5DbkbeRFpicahvBVaTkF59rgXmlBE6FNR37nnbTc866yY7
	 zx6KOHC9+/SfPQ6nIhrCwmqykwNLzCcmJqNGzIPPnjHhHpc/1oq5RYofIQVQizoE0zdjh
	 kTwWfm9QTpXYJr0PUkzQMPcn8Qh2YIvSz4s2gjek6qgiz27y+vaiJjlD033c+xl3wsVbs
	 MkopVcgr7JdvecBjRH2g8C+3DOmTqs/+pEISUOtPju5U+L5o03gkN4D3pbp18fpjj6bhP
	 KWoVYRYzE7/QkWO1SdJYSAI3P5MVIo/I1L0nhscxXNnTTQoNhg86gsqpH1NSZHk1gmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259129;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OgXL4+YLB6TIEfU/4fMEi/xE8K/+PMDe+xcz1coEOsQ=;
	b=wVgq39bIrMMePKqGpmsxfW/uoZdcVEoZQNzkuIMNPmiNKJPC8VfXOsb66lAYf3a6iufh
	 uupdp5R7AIKS015K1ECopgEagsBkZhRrYjQ8PMtIO8AuL3wAL19R9n0hX1uqRpl/8ElMD
	 JqvnYg59N3DoxdrM+83s9khC2AliiUWQNlD/OTR/u3YWJgsME0gX8UVneQ0hqH16Zh4pC
	 84w9HJJFJSWxIBMdsV/Lb/Q9mhw1u1Nx9BqrRzruxCk/HyiYSNEWXiPEgpyXv+VeODfgc
	 iaVXe6yJXSmlpG7W61lcSJat/D3sQPeoJtb1ciXPucO1t1T5uHjAqxBWrquKm1TR8cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=TrBDOldK;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8570E606A686
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8570E606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=TrBDOldK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259120;
	bh=OgXL4+YLB6TIEfU/4fMEi/xE8K/+PMDe+xcz1coEOsQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=TrBDOldKUKMdkBJdseYwNai/rRUcc/nvxHXOFotJ3+FT7A9Q1F3YOaQKkfJXwayeR
	 3jNIBIvYvY/BIfdfC780qxGya0eBT6uUPHC8SSQ/1eN+pVtES41LWqgTDmKPeRC/Nh
	 CM8rAuL4KOBhyt45DLIYFo4W1YF/63X3A8cEAjeo0T6YRD+iccebd99SB8hhu+573x
	 l5gUeBnUYZwpFT2S3fbksxGkFDh0HR0N04odDbNSoRl0cotO9T69PmP02y954C85uK
	 v7P5OsQ5/a5qVLU8aXnRpFYNHtjr3HkKFZ4EwNTl8Mabx1Cqx8GgbADZGFGcBPQLlI
	 n7UuL5DsUMNBw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qN6VsdzgLW;
	Mon, 14 Dec 2026 09:38:40 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 35/58] sched/deadline: Refuse an offline that moves a task to another root domain
Date: Mon, 14 Dec 2026 09:38:21 -0500
Message-ID: <20261214143837.763930-20-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264188@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <3e61301cfa26057da51655e417bf455bc09f4bb0.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264188@kernel.org>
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

> Is it safe to hold p->pi_lock with interrupts disabled across
> cpuset_cpus_allowed_without()?

It is safe, but the section can be long. pi_lock keeps the user affinity
and the recorded CPU of the task stable while the check reads them. The
section runs only at a CPU offline, with admission control on, for the
deadline tasks that lose every CPU of their mask. v16 keeps it.

> Can cpuset_cpus_allowed_without() race with cpuset_bind() on
> top_cpuset.cpus_allowed?

Yes, and KCSAN can report it. As the review says, the offline decision
does not change. v16 keeps it.

> Does cpuset_offline_moves_dl() introduce a data race on struct
> sched_dl_entity bitfields and deadline parameters in
> dl_task_in_cpuset()?

The reads have no lock, and KCSAN can report them. The fields it uses
change only at an admission, a policy change or a release. A write to
another bit of the word does not change dl_server. A task made a
deadline task during the offline can be missed. The message of this
patch states that case as a limit. A release during the walk gives the
outcome of a check made just before it. v16 keeps it.

> Can dl_cpu_last_of_task() skip the cgroup and full thread-list walks
> on standard single-root-domain systems?

The message of this patch states the walk of all threads. It runs only
at a CPU offline, with admission control on, and while a task holds a
deadline bandwidth. The two early returns proposed look valid. With no
partition, there is no partition to make invalid. With one root domain
over all active CPUs, no task can leave it. They would save little: the
rebuild of the accounting after the offline walks every thread too.
v16 keeps the walks as they are.

Thanks,

Mathieu
