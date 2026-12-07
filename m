Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681332;
	b=O+LZ3y4ZS6wibjAigQHrr7mi+V2+fl2Eo5nj9UF8PgRzHIo/hpyuzh2GJdLIJ+spsrZU
	 vRTKKSFoKvTfQYRytIxOimI6aydUj3vCU+cW7F9RVdlVcaIIQwh38JtVlN+2AGJvFdy7V
	 diwkJxaJqjP7oNJhmtaJZ3iPJnymmeZp6gDd/KXzJdszYaWFwe8X86rLXsrEG2F1tFQIE
	 mdUvR0s9vzVu0w6i1nXMHInDkZvK2TNvhncBUuNGnrEYLD+RX5SmhEZFCahxpwgbwCGoB
	 JA+R1gP/0iVK9BSi51h2zrNZANtmONfQf/Q5gK7w8+6DTbU6mMJGQyK+kxdjSlnVwYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681332;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fWOgoCFwHDhWUEBcuSgr9qotR+hoQKwpqrn5Im/CaUo=;
	b=vj7iuQZbQVoGmG7OxbzFnk/bPK93zgv6isFUFctkWVtmadEDiGnFhvqdAa+8qzvNhGgk
	 eMg27voaj9vAHtE1aHixVvpYd+y/Igy5Qjzio8/IZnpjKn8ez5S4srzQgX0ILRXBLxotU
	 bTmA7WA1BEYYhL4ZxRsq4caSI640OUrrlSx++lSxcKlu+iOk8+ek3BhOgZlmJxukvv8gF
	 76Atg+Z22GRJ9Lp0fU0xCkCPmwPknplhJA4QL/za7DPHFPHlJCxH6iW+jGKD8AjcoBSsZ
	 MCeaubDsYcSAm0puRDF/B/u/4HnL8F1PhDv7fY6oNrn5/drafLj5Wd18jRUfomVSZIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=pdIgQhgj;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB67C606A697
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB67C606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=pdIgQhgj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796681324;
	bh=fWOgoCFwHDhWUEBcuSgr9qotR+hoQKwpqrn5Im/CaUo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=pdIgQhgjno9BZVBiy4iY8rOdfZ9ZoBX9Vg/3OnFL/Huu1XVIyP2tCRQVCmcQyPBIs
	 pUDmkhYavU+5bTSxWPe6KizPTQBaki+pZYkpSp9+nDn23APHnZc9NzoWxapgt0ehzu
	 FqmxlBQjoRINEufUpywirvrSxcp4AgoELDjVOZvMFiUpQ7CvhCGAlUEWCmKRL0oWBP
	 zDonIujVPWeBqoD+7AE1Y+NPXiIudG2QFYMFha3YuRE4IS2lkc8xhc9WE2qowuaS1Y
	 BMkkzm/6XERSdD+tzBAALDStl3jzCxD8FkTlnwnsHNTJ7ojSQlaOpC2Evqi7Zq78rd
	 BUGsjohYExBnQ==
Received: from thinkos.internal.efficios.com (unknown [IPv6:2606:6d00:100:4000:cacb:9855:de1f:ded2])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jjx7w4Z6qzcGq;
	Mon, 07 Dec 2026 17:08:44 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v14 13/39] selftests/sched: Test SCHED_DEADLINE bandwidth across a root domain rebuild
Date: Mon,  7 Dec 2026 17:08:30 -0500
Message-ID: <20261207220841.513911-7-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-248180@kernel.org>
References: <cover.1796296313.git.mathieu.desnoyers@efficios.com> <223b82dcc06380b475bb5299f51e0a07da9cab5a.1796296313.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-248180@kernel.org>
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

> Can sending SIGKILL before set_other() in reap() leave a 0-lag reservation
> behind for the next test case?

Yes. The kill wakes the task into a new period, and it then keeps its
bandwidth until its 0-lag time. v15 will switch the task to SCHED_OTHER
before the kill. The task has not run yet then, so its bandwidth is
released at once.

> Could tolerating EEXIST here skip the root domain rebuild when a stale
> cg_q partition is left behind?

Yes. In v15, main() will remove a stale cg_p and cg_q before the cases.

> Will this hardcoded 600ms/1000ms threshold cause false failures on
> asymmetric CPUs?

It can, on CPUs whose capacity is too low for that task. In v15, the
test will first check that P, just created, admits such a task, and skip
if it does not. A refusal inside a case stays a failure, so a leak still
shows.

> Does capping online[], isol[], and hk_set at CPU_SETSIZE (1024) break
> moved_after_switch_out on systems with online CPUs >= 1024?

Yes. In v15, the set will be sized from the highest online CPU, and
the per-CPU arrays will be allocated.

Thanks,

Mathieu
