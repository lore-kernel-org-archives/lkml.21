Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259126;
	b=Zd2h6sdS1iCzlssnIttv51+qK9hH+aenhlLa+iaUX0V7VIUnqwr4auFNWoxMgw5HTov6
	 LQWFbasYuYZ+UOfUB/Ty3KcKmzWm7hSETtSKOkIyq4cZmSeSAfvP1JWVdz0Qx5dlJiD0L
	 G3IQX62b/QImaHwCnMK92Ka6Pf/+wt++EnNdWA+KoTi0bNI9lrIpUcSIDcToaOGnCNtkf
	 4wvC8XqarSowWxjf8UURZgA5bhMtDbDJ0ZI4Ek/RqZdEI5TN9pmn0umvm1ETLjC2SDJlT
	 ARl7qOjsJnFxlEDH4rrhCVvR7ubZ90Hg+lQOJkiR2dgTM3Td7EHDj+LMPJ8OOVTYuZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259126;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2Kg4t3DyA2HCiugzMPYRtfqqnNgox7Vnn7WfpRJNZSk=;
	b=bSoscmbEvWyZlm6tz6Iqhm7709mp36kei1fcRTiTB66RswjjsBreTbx5HPH1om+FInL8
	 QLUo2p5LUtWfkYpdpCtB8hx5AQcqT1xKGSN0HsD1O5e6KZjF7YZ1XHaSKJcxT8dcIMHo7
	 ayZegxMpsus7lpBcF9IHYWmoM3MEm6oZlP4BD+4cLKcJWxxgOSolSV4Cc5qtjsTp+09Yw
	 SyhEZmwNJ3mPIzMNohwaBc4r9mPNxfeMtoR67Z40ZBNrquqftScfCmh6z8WYJUd1O6MeT
	 gnVBple+xEGV/fsOm0nt8hYyE5UkOzNjYeNZ+ms870z+GPDKq5xHo9GNUrhNvRn/L4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=YpnlmZ9k;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FE27606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:38:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FE27606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=YpnlmZ9k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259118;
	bh=2Kg4t3DyA2HCiugzMPYRtfqqnNgox7Vnn7WfpRJNZSk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=YpnlmZ9kUGW+UUETjB7dbJn4/VnI4Nkpt1DRRXcyhtYtPO2S6OdRc0ZJALOmkqygO
	 w8xHUMzOhTvJRhUnNBfVLoLXjcSJK5p1uCPnhhBwyfQn/YBnhkAnj+t5xQ+5/uyRKc
	 hvbVv6on/5Ld1x64UfBxtFRYwvOXqU7NiBef4GzfxPy7ZGn73Cj+HoIeXl12Y9uVO6
	 LCCO7FdISB0SQc56jk4GI6eR//onG8OrJs2Ubx4C4eCI2A0igWel2sTIY4zQR9NTEl
	 QTFzW5AECx6dksOa5MBYI3vS1n994+dXUx4lq3gK/sVuAiSNwmlGJSwlxK7DPqn9W4
	 gte0+JBDprkOw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qL56PDzfQQ;
	Mon, 14 Dec 2026 09:38:38 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 01/58] rtmutex: Pass a deadline donor change down the chain
Date: Mon, 14 Dec 2026 09:38:02 -0500
Message-ID: <20261214143837.763930-1-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264110@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <dd7bd1c734b0b45318bfe2103c6d933c9a16d0b0.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264110@kernel.org>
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

> Can the preceding !task_has_pi_waiters(task) check still abort donor
> propagation when donor_changed is true?

Yes. The walk drops its locks after it sets the new donor of M. If M
loses its last waiter meanwhile, the walk of that waiter finds the donor
already changed. That walk stops at M. The first walk then stops at the
!task_has_pi_waiters() check, and the owners below keep the old donor.

In v16, a donor change will also go past that check. The guard is the
one proposed here: "if (top_waiter && !donor_changed)". The message of
the patch will describe this case.

> Can walking the chain unconditionally for any dl_prio() task trigger
> spurious deadline replenishments on the lock owner?

Yes, the walk can refill O from its donor. tip already refills a boosted
task this way, for the task itself. A no-op sched_setscheduler() on a
boosted task runs __setscheduler_dl_pi(), which sets ENQUEUE_REPLENISH.
This patch extends that to the owners down the chain.

Passing the donor change from __sched_setscheduler() would change the
interface of rt_mutex_adjust_pi(). It would save one step of the walk at
most. From the next owner on, the walk uses the result of
rt_mutex_adjust_prio().

With equal deadlines, the requeue can change the top waiter. The new
donor then has the same deadline. The walk stays bounded by the chain,
as any walk.

v16 keeps it.

> Is this unlocked read of task->prio a data race after releasing
> task->pi_lock?

Yes, it is a plain read after pi_lock is dropped. The writers of
task->prio hold pi_lock. The read can then disagree with the test made
under the lock, and the walk can stop at the first owner.

In v16, rt_mutex_adjust_pi() will read dl_prio() once under pi_lock.
The test and the argument then use the same value.

Thanks,

Mathieu
