Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259126;
	b=bpJuM2AU14J7EMfod620c7xKZx/M5eUskuAOCp7g37BfMOZto/hUIl40S7GM/BkZJToo
	 0xOml3OCMUQQzDvzNp+HQtTIxGP/ZLZhwm0bj6XYPJZSupp9MCrk2eX8RW91tDJKh7yhG
	 DVW9pO6FR923Bimg68rgDVNbngWFPy4Ao529HSQZH7Uq2TiNbn6UjsSQVzcbdn5B7gStA
	 vlfe89RSA9DjDTdvVko4V/aCHGe3OxD3mKTpwqRJoeZBO/lKO+S2xOhKgG8wO1y530985
	 MUa9AOx2eUbpyqo3LKE2AOPiWd5SxW1gWzIDY/LOFW3bBw+kc4i6X8dWoQhE3Z60kdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259126;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VdjBoq7so3tWo9Vz0veVEx5mWry21ZjynzRgllPG8iM=;
	b=4ZqytVa7EIwLv5PLdo6F8c5EWOQOsu9xbvZyEZZrgDDNrkbvs1kT7wY9LFK5s23VKJ9/
	 CHnhuu6CrJyAAv4jG10UC+N6BN9UNs20i1DfWZR1muVUlH124qB+EEP/HcDoqaawpuhrx
	 tquibZrfw2JhYaiSjJreAdRPUD6Mp17UtX0sLNjks9uH/iPifKRwQvMCjlI0hIZfG4tjN
	 DcY5tQeAzW0DpnyU43NwijT1NgTqiOlKlMJ4LbR11pSkr9Ea+h9oO59BjvN25bbemAmxV
	 t0rYoQzTGHCgVGMJlyYvU+ISpCrSUnQuGyStmEBbw2UABoOWcQOBtgy7R3ciUUi8D/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=En7QAv5K;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FE6F606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:38:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FE6F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=En7QAv5K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259119;
	bh=VdjBoq7so3tWo9Vz0veVEx5mWry21ZjynzRgllPG8iM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=En7QAv5KMo/Kn9yxFOIrfELgABih+8okrlA/4eqiDbhe7SqKBTUOscv0Z0BY2d76Z
	 rXNsf6U1R7eYxQaRguGD4hNRfp4C0j2NRfNnRi+unOF8QRoUz2f+UzyHKwGRJm8hbG
	 a6PZG3lDeNnJ09OM8DPbMmFxJtxunkjeoZ6oj6RzsaemN1g9Wr5FBTzspSfsaZpDew
	 iJcNHdU9h8gMDKpfvLr9Gaf0CK6KGXyRv4bwMbfsvqGDZCnpUc5OsZHZLgXEd4jq2B
	 tSkDM6usu9rV1uxMz+qvXoGT5rz5wh9sthYdD4qRbjnf/0YKEh234mF56xQYgqmLQt
	 wCTG+XB7SihLg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qL6jtpzfQS;
	Mon, 14 Dec 2026 09:38:38 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 03/58] sched/deadline: Replenish a throttled task boosted while asleep
Date: Mon, 14 Dec 2026 09:38:04 -0500
Message-ID: <20261214143837.763930-3-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264117@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <7dc9934e315c844659d5e53c301795679248670b.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264117@kernel.org>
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

> Can falling through to replenish_dl_entity() here push a boosted
> task's deadline far into the future when repaying its pre-boost
> overrun with a smaller donor's parameters?

Yes, as tip does for a boosted throttled task that is queued.
rt_mutex_setprio() enqueues such a task with ENQUEUE_REPLENISH.
replenish_dl_entity() then repays the overrun in steps of the donor's
dl_runtime, and moves the deadline by the donor's dl_period at each
step. This patch makes a sleeping boosted task take the same path. The
number of steps has the same bound as on tip.

v16 keeps it.

Thanks,

Mathieu
