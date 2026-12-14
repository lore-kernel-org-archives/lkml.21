Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259127;
	b=wUw3Lxg/JSX2fAggU+a+v7+7TNUKa0VQtg7BImI+eoS83OAfM4htgjQSlA4lq7OOAh3X
	 vP1F8Py+J7wwf2EI348m4IAXYxuSZ1LKQrnKth/pYzz+ZyWKuPwuiZtAK/Zc7h6Qh9wXM
	 TWiz22a/ulmI2eZ6pAqYpUwNvOxL7kMvZHpb8V27VwV9r5kzuxoiTIw5AqLQme4+a/5e6
	 8IfF77ezVnVBedOqVWiRZ7Ds0MV+vZEGA0NbvcL9V1Cloi1oW7znaaLllaH3REpypPeSM
	 vT4c8Lp6wuiR1Ly1jpeolW1D6lh8dKAwG433q+sV7TwIBEhv3w3EybI93ZpgfrdKaNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259127;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=faV6JP1gHKHN83LhgZUzwV2NDizkctjy+typPDM+13g=;
	b=gPTqw9dQv8+tCdOn++yxPQvbbdUQcjNfc2qoKEFXqJ9UMzZ2tAGiPRPX8r/lXKnKmOx5
	 QPPcRw9D3BWixdc/3SaJ3QtVDXGMyN2jolwY66Y/vY/DFLjhzVRrXT3kuqaAvSGqY+5wl
	 QHVXAr5pSUhVE1rBD5WVRmdigJY6f/hc0y0bYCuFJwf5X6YT2odIDR1yrpsYNmUZlzqqj
	 W5XOdhFS0Vq0FQtBvUsTHO8efCemE6HjHWbYgRiXj2LvB/qOf5FsJCboC49oKAMp+jiaB
	 hv65kq2tXFlqewX3a6oljz05l4k6xX7mFVpUx75Q0ORY6tyq7ztmrjv9hUmkbktcNSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=PVXFB3eY;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E11D606A696
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:38:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E11D606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=PVXFB3eY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259120;
	bh=faV6JP1gHKHN83LhgZUzwV2NDizkctjy+typPDM+13g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=PVXFB3eY+Vp8pNNH9znjFPDcbrS1WITSOILeHJq7gg7Axr7GYMsDgBb80Xzatgrkj
	 xiX1CH9lglhUBCQ8bbJIWmFowZ3tqGo/TK1Q1qD9gVyFEbdd2CjHC+saF/mqizz7GJ
	 5jfCPWcwtAx8rS7bp360hvWgGw5TswoMKnOspwKN/aHk4G8TXz7G3/4YIY7nkr1Xxd
	 tI8VZbEpza5fMZl5XkECeHB7HqRbsCN5zU4QkBKE+QolIlIZBl8fw74iTCUHauWNBA
	 9Ojd1tbXknMNVqMsTl9g77EDoWVyAHwDzb/eJrzghNArTovE2Rw+FVgNojoS5RveFw
	 X+4DLA36sGUqA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qN1Vg0zgLQ;
	Mon, 14 Dec 2026 09:38:40 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 29/58] selftests/sched: Test cpuset moves in deadline_bw_test
Date: Mon, 14 Dec 2026 09:38:15 -0500
Message-ID: <20261214143837.763930-14-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264163@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <14545f6a89de5e760658e92838f428dbceef7bf1.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264163@kernel.org>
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

> Can unchecked negative returns from probe() turn persistent probe
> failures into silent KSFT_PASS results here?

Yes. probe() returns -1 on an error. If it fails both before and after
the case, the counts match, and the case passes. moves() and the other
cases named do not check for -1. move_refused() does. In v16, these
cases will fail when probe() returns an error before the move.

> Can move_vs_rebuild() silently report KSFT_PASS without triggering any
> sched domain rebuilds?

Yes. rebuilder() ignored the result of the write, and move_vs_rebuild()
did not read its exit status. In v16, rebuilder() will exit with 1 when
a read or a write fails. move_vs_rebuild() will check its exit status,
and skip with a message.

> Could calling admits_in(root, ...) inside these multi-iteration loops
> push the suite past the 600-second timeout in settings on high-CPU
> hosts?

It could. probe(root) costs more with more CPUs: it admits tasks up to
the limit, then waits three of their periods. The run time was not
measured on hosts of 128 CPUs or more. v16 keeps it.

> Will setting DEADLINE_TEST_SYSRQ=0 or an empty string still run
> sysrq-n?

Yes. Any value enabled it. In v16, the case will run sysrq-n only when
DEADLINE_TEST_SYSRQ is "1", as the message of this patch says.

> Does mix_state = mv_state + 16 alias onto the initialization flag
> owned by shm_lock_init()?

Yes. mix_state[0] and the flag of shm_lock_init() are the same word. The
result is right today: random_mix() sets mix_state[0] to 1 when it ends,
and the lock is set up at that point. No call to shm_lock_init() runs in
between. In v16, mix_state will start at mv_state + 24, apart from that
flag and from the lock.

Thanks,

Mathieu
