Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259129;
	b=pNP9DWz39u74pxumbSrBrLN+SlRZvGyoBFh4Qh7rWveuUwSUjZSuJkx3hsInYNV7JuZQ
	 3nS+AksOWbfTg8RjTIxz+aUWdszxcGNKQN4e2QI+BVrZAWqb5tnrNumdYZXbx3gdI8aIS
	 iosblg6MuP4c4b+51Z6AS8AsenSscThaRG4zoZXRztYxAOBWVvkM8xD7GM92wCx7vWIPB
	 LJVrT/rDjrhzkqJ9mxOjvRLJb9O2zg0lyPQB/GW4fo2LX7hkjgOa16+OLOzixSAWuPx2k
	 Zuy6F+wvkAy74O3zosvTQPRhuf98AzoaGIN1ieSj0AsItF4jnW3kSYHtBqFN2NtJ6JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259129;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ImUeSCivTCED5qE+LDZy0yp6ALl8H/wd+CH7PE2ySFY=;
	b=ct+mD7/qOuFjrL8+xQo6YZZOod2wylBx/wHJdWK9oA5EhqJO0PKCPqMAVrW5dkkQzBJ+
	 YV/mRYXCmZEal/4F1NbnsriUCKVORxoo6lM6wgx7y9Mcj2KuT7bV1Cbpcpt6SbwwzoVkr
	 WkYbGaf5CJ0Jvk83S9HzGYgSQtSpRf9wqeIwzfVgG+noAZOxIdCJKGuzP+i4DlOFY0I54
	 CIfJESLEDjjJbxo127WhatRP7BmVxe2sbLVwxPSPKjAw8wg3FVu8KS3yKx2v5PLTpsbeV
	 ce8ztBJ8qhUwOJ3DuaUynBEL/6pk3Y15PwpTtGBP5rZvHC8GOTZ4Tq+EgGQrLEzrfVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=kaY8i0hU;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C986260A2615
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C986260A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=kaY8i0hU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259122;
	bh=ImUeSCivTCED5qE+LDZy0yp6ALl8H/wd+CH7PE2ySFY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=kaY8i0hUrmrBlDlm/7yznGju1d/K+tafyWUlJWIGmgSAXswvmR60yLoFHjhRExY3v
	 4ssuA5TFz8LuD0CRwooYmKrkU5be/A5UIAd2mq0cEyv7djedxf6tCn2nGqW0bMrZjk
	 9ThwNixuTuDGcNDnKqgTwCxNs6VdBb+XL5TaCzp8OeHymTRGetFNcN0rUf8cDTME/3
	 jcT//WYi1nRPhQ2VZb0sfpk3KdOQKYvgRpuojiDVHP3dgnXX5GJxUob/7LZuIeMVMe
	 zg4kh++AfeUt4MQWhZmEeQNTu8h6+xQqzXqSlLEVms5/DobXwjttXkolnAOuEDfVtf
	 5uuJ6UQB5iKpA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qQ3863zgLb;
	Mon, 14 Dec 2026 09:38:42 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 53/58] sched/deadline: Keep a reaped deadline task in a rebuild
Date: Mon, 14 Dec 2026 09:38:34 -0500
Message-ID: <20261214143837.763930-33-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264279@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <84f62eb7704b6177be655a0af0599bc056f3028b.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264279@kernel.org>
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

> Does calling dl_task_unhash() unconditionally on every task reap add
> an out-of-line call and a cold cacheline miss under
> write_lock_irq(&tasklist_lock)?

Yes: one call and one load of p->dl.dl_bw per reap, under tasklist_lock.
In v16, dl_task_unhash() will test dl_nr_bw_tasks first. On a system
where no task holds deadline bandwidth, it then returns before it reads
the task. The call stays: the count is private to deadline.c.

> Can returning without advancing dl_bw_skip_gen when
> dl_bw_rebuilding() is true drop a listed task's bandwidth across a
> second rebuild?

Yes. The mark of the first rebuild does not match the second one. The
clear of the second rebuild then drops the bandwidth until the 0-lag
time.

In v16, patch 54 will make dl_task_depart() mark every task that
departs while the sched domains are rebuilt. It marks the task with
dl_bw_gen + 1, before it tests whether the task is on the list. The
clear then counts the task on the CPU that the walk would pick.

> Can dl_task_unhash() resurrect a dead zombie's dropped bandwidth
> onto an unrelated root domain when wait4() reaps it?

Yes, by reading. dl_task_depart() counts a listed task left out by the
clear. It cannot tell a task the clear read in the middle of a change
from one whose bandwidth the clear dropped on purpose. The reap then
counts the dead task in a root domain where it did not run, until its
0-lag time. That root domain counts more than its tasks use, and can
refuse a task with EBUSY meanwhile.

In v16, dl_task_unhash() will skip a task already on dl_departed_list.
That task departed earlier, when it died or left the class. A rebuild
may have dropped its bandwidth since.

> Is this plain read of p->exit_state an unmarked data race with
> writers in kernel/exit.c?

Yes. exit_notify() writes it under tasklist_lock, which this path does
not hold. A stale value matters only for a task that exits at that
moment. In v16, patch 54 covers that task: dl_task_depart() marks it
when it departs during the rebuild (see the next questions). v16 keeps
the plain read.

> What happens if a non-exited departed task whose bandwidth was
> dropped by an earlier rebuild is PI-boosted and then deboosted
> during dl_bw_rebuilding()?

In v15, the clear drops its bandwidth until its 0-lag time. In v16,
patch 54 will make dl_task_depart() mark every task that departs while
the sched domains are rebuilt. The deboost then marks the task, and the
clear counts it on the CPU that the walk would pick.

> Can a task racing with exit_notify() or release_task() during
> dl_bw_rebuilding() similarly lose its stale-generation bandwidth?

Yes, in v15. The fix in v16 is the one of the question above.
dl_task_unhash() calls dl_task_depart(), which then marks the task
during the rebuild, whatever its dl_bw_gen. The boost took the task off
the list, so dl_task_unhash() does not skip it.

> Does honoring dl_bw_skip_gen == dl_bw_gen here charge the stale
> dl_bw_cpu instead of the root domain where the boosted task actually
> ran?

Yes. The CPU recorded can be active and in another root domain by then.
In v16, patch 54 will make the clear count any marked task on the CPU
that dl_task_count_cpu() picks. The recorded CPU then does not matter,
active or not.

Thanks,

Mathieu
