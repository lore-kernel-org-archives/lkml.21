Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460003;
	b=kogdmvoMTVLh8YiP1UalwFh5d2Exrv7RoW5c0Z0dUG7KM/tTyslveRIWGoHnH96OwbQV
	 dGc9OSfzc+XB+hx0YwtVHmoupNpeYg8adPfqokrUUUIS8IA/dl2L8KXvz1vud1V+8TmsK
	 SzDsCUsaLUpqCkAWVNDBUa09rRbKTPJddeWskkvUsBsxwN5/MG8vL/GsvvCDy7saRqHsD
	 yZKaaGRkgz0QfZ4c75dDJZuijHBr+Z2uRE5lzPXWwFmzUVKG7WqBEIhiTgUVHWX5gatfx
	 O72HwCOfMt5KLUV6HbXmzPlPL6NcmYyhqRWV1hivgbaQFb4/1ntFCTPfagbnxMMZ7TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460003;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ah9JizecCyprGLxbXdWxfVZmMc8IpeyOM8zj6pYoado=;
	b=qtMhBqxgIcrl7145hC9f3lIo6OjbPW9t5MF9V3048XQ5jU66ZKDU2rG6+HKiLtBKcDTY
	 NZonSC7E/NZtQ6lTfJpdJ0uNoXGp0bnnZPUQbdqcR5wNO9liv2EM9aiXMIp04dFFpBPV8
	 MlUrHyvKLgyE1xzCrIF6bI7eqjrsu2WRjGYKQik8fR4SGENiKf53p61PfLJPH5xP0AZVJ
	 JvMN0hVlknw6LzRPhTXTrbErg3ikdUp8Wk+f9cPsnhdPgiD5eXwEssmHORljfwrYjAmcD
	 CCtjiroTA8DN7qkGGV9g3kIJuqpjA7EVJ+7/jt15D+ZNJBWCTjphFxzasbn1fI3YTJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=M5D8vgDc;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DAE1606A699
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DAE1606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=M5D8vgDc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459994;
	bh=ah9JizecCyprGLxbXdWxfVZmMc8IpeyOM8zj6pYoado=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=M5D8vgDc++KlZGpWnQDbdZdFounxdCwX6pdZ4PM7UL6zdBNN1SWAuAOyXC+njvcbB
	 m3EuVLwHQS0mpNuXaVopn+3FBFtuYioc1eDJDZwS7v44qJW4sqjcD7Kf47vBRbNNmK
	 8Tdzm61KE5uN32MIU96/DdKknGs0BhBF/0K1w8dlzumEB1KoT8EAgH35pvXue6wmIg
	 /ohl0hA73eO02gEBW2Nuq2khO63AZlaJ6GuBbCESCTXuM2k2zClWSQ3F96JtWsciRT
	 KCOarRczK2MTwV3L6aSdsDP5JM9jK3+/TeZ4wINAeVZHRAAlnwVYsbTaDydh4jUvW1
	 9CEsW1VPNBmig==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6L4V6czhWr;
	Wed, 16 Dec 2026 17:26:34 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 18/58] selftests/sched: Test SCHED_DEADLINE bandwidth across a root domain rebuild
Date: Wed, 16 Dec 2026 17:26:03 -0500
Message-ID: <20261216222630.904622-9-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-268904@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <87c8d42265a6fa725cd9e8c8dd1fca74704dcbc7.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-268904@kernel.org>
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

> Can polling /proc/<pid>/stat for state 'S' return before the sleeper
> is dequeued from the runqueue?

Yes. The state is set before schedule() dequeues the task. A task made
a deadline task in that window starts a period, and keeps its bandwidth
until its 0-lag time. A check of total_bw can then fail.

In the next version, the sleeper will wait until the task is off its
runqueue: asleep() will also read /proc/<pid>/wchan, which the kernel
gives only for a task off its runqueue. proc_state_of() in
deadline_bw_test will do the same, for every wait.

> Can reading /sys/devices/system/cpu/online or isolated into buf[4096]
> silently truncate the CPU list?

Yes, on a large system with a fragmented CPU list. This is known. The
cover letter lists it under Known limits. The next version does not
change this.

> Should report() use ksft_test_result_error() for setup failures
> instead of mapping them to ksft_test_result_fail()?

No. The reply to this question on v15 still holds: these failures are
rare, and the other deadline selftests report them as failures too. The
next version keeps it.

Thanks,

Mathieu
