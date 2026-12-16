Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460005;
	b=3b5x6o7beUlyCEJbpAmSL0S0XMd65FZoBXX01m5ciu7hQuCcTXJj0Xhwx43SCTcOiZGZ
	 Cztt9wOgc39Wc90xtM8QPU8xZO6tmzPXUJd8S1CKzpidJbCraNU6QOjSQ9SeNnqnxn7fI
	 TwL/KxJ8C5lr2plHRBgNBFd+wBIpX31JEErjkiBpJIfs7DkgCQ864qJ0007AjBRl0SbUO
	 Nt3+YV9NxQU1SQTeqJGgE2iClS3cqPuG2R688T1G/EGnvoj4mvejlw6ZbIm4InU6NdrgF
	 qqew1BTJtNV+u7eRCyVtCcGcxBGrneufAUKx2IuCUH1P6qCQbc598ixLmKVylDDlkZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460005;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cDux/nol2Z+OrDcDODiJ+ra7/Iv2out1xbx+60b40SI=;
	b=uj+FhNA4a3E4bgNJ8tmF0hN4Sn+x/PNGOba7s4P7HbJzpp8OpREq9C54an8zASLbrjH0
	 0BXGep4NVXepVKuB9C50PBfYUxYbBSVL4R3ZGbV5aPJeiRmzZXwDJ7KRO2AcN0LCRo7kL
	 131IgR6Q8MVRf/GETXod0Judjx/pa65EC/uGLtRrZKh8KR6zLklbgOj8b0XdNws7FIii3
	 KHWAvvoPHGqRDFUJUZFw5vWTnDvy6zmi4/dPuSrdwqwlg223NdHJlycBrK0Tcoomt0yi1
	 Rj9Cr4eMcJlmIG246uqN8wyS3Y2fp7boEje2XJ/gtkrxmBd+Fi08bhB+anjjwxxqHCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=cEtX8SNo;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 913E6606A326
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 913E6606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=cEtX8SNo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459997;
	bh=cDux/nol2Z+OrDcDODiJ+ra7/Iv2out1xbx+60b40SI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=cEtX8SNoLX4yb5dsKp7MgP284uAIi7IkBQ+cYn3EGAQUIkYqXYPaVaYUjwdToR1gk
	 rG+Bb/MOXrijR+XjJXxUxlLtlcYHWrVkzhQRVNF517qOBdXPGjKelGf00VGCFCkJCa
	 ROtVckJya6EnjAPZgeaS12xL5iNBWKixK4uTQvhEKgoDa7vduV2Rips4q7ty8dQMF7
	 0RHx20ox91b7FT33CrANXD/aKO7vdxAz+91CaLX/sD0ncbxqc9WhXIxl2wnLh+nPlL
	 syvX4asYLA3nbjew4vBjluyVy42mB3xXhvYdITUBrYjira0XKTRz8yprA7EuElPPqj
	 x3B5MCUQAAXKw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6P0tRPzh7R;
	Wed, 16 Dec 2026 17:26:37 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 53/58] sched/deadline: Keep a reaped deadline task in a rebuild
Date: Wed, 16 Dec 2026 17:26:25 -0500
Message-ID: <20261216222630.904622-31-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-269165@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <2f3dc5600f744c08b0fc0ac4db6ca3b18783a99b.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-269165@kernel.org>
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

> Does calling dl_task_unhash() on every release_task() introduce false
> sharing and lock overhead under write_lock_irq(&tasklist_lock)?

The reply to this question on v15 still holds: one call and one test of
dl_nr_bw_tasks per reap. dl_nr_bw_tasks changes when sched_setattr()
gives a task deadline bandwidth, and when that bandwidth is released.
dl_departed_lock is taken at a departure, a release, a move to another
root domain and a rebuild. All are rare next to a reap, so a line shared
by the two changes owner rarely. The nested locks are taken only for the
reap of a task with deadline bandwidth, for a short section. The next
version keeps it.

> Is this plain load of p->exit_state a data race against exit_notify()
> on CONFIG_PREEMPT_RT?

The reply to this question on v15 still holds. The read races with
exit_notify() by design. A stale value matters only for a task that
exits at that moment, and dl_task_depart() then marks it. The next
version keeps the plain read.

> Does taking read_lock(&tasklist_lock) here couple all SCHED_DEADLINE
> sched_setattr() paths to global fork and exit contention?

It does, for every deadline call of __sched_setscheduler(). These calls
already serialize on cpuset_mutex and dl_accounting_mutex. A call waits
behind a queued writer, and fork and exit wait for the locked section of
such a call. A deadline task needs CAP_SYS_NICE. Without it, a user can
only move its own deadline task out of the class, once per task. The
next version keeps it.

Thanks,

Mathieu
