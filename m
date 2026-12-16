Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460001;
	b=ErrESTFrun92A26maZZa/GtzmefDFoireoKT2xF0s2cCYwCfklOhh9HGwPmOHaZXYI1t
	 3EaTGGNHzoqEnUCAqAV5a+6LvEBYAJA/Rrow3ut0/4LW1XAeFp8N8q2rsV3t+QM1KEoDy
	 KM1Z5hKhPI22X7DRTqYN3hEB1I+qA6ZpGpigSgqlxFd5nq2p8WcYLWC0jh7pJ4VFjQQx4
	 X3rj8t/6PSig2xzq+ejWGpE8MErVq0S9iXsCqYIjeHEf573LvkbnesDOd0acj26iuXwLm
	 ZR1HwJfftLaWk/lCiJBgPkY2COXrLcv4K3iW69vcKiM+4U59Ylr1TqKiIey9UI3CsuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460001;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sVULC1VbTR1q0BpaZ5VlNoCmHeKm/zrhYaReTjmg6dQ=;
	b=dlHWMfk+gAiWjBBln2qWmTJKxZQH0d9NvXKf2YuLFr98bTTIN7rdM3wRT9+SuP3OENGm
	 0m0KPTr5ZgSRZYicBQEcaVPLhuahfxcG0HbS4OTdqp/QK7ddCHj749bnlSMx+zeUpSsMI
	 JJnS35DuXHVSptv15HzNCVMbU9GDFhBpvH7Csq9j1BYdlcghtF8IvICKzCiKPHKgKJbpf
	 GQD4AepaKFdMJWybxMRZpr77UR+SG5fhtVJGtYrH56e7JXCEpTUt8Ww9QMKPIXRkmFm1C
	 q6bxwitcgijPqCKVoKYoL8+hMiuiuSSmdU0OxbWrui/hBKNLdj4l+7fgpSQkONa+eiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=F36e3ZX3;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FB95606A32D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FB95606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=F36e3ZX3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459994;
	bh=sVULC1VbTR1q0BpaZ5VlNoCmHeKm/zrhYaReTjmg6dQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=F36e3ZX3U1SMtjuS9dunmJn61/BQgGK6eBQk75/TV46XiHFFwId9oNF5vc0D0tnml
	 I58Nxv7o42wSr+4wszHh+F7W83uRG8Nq37LCcRDp5SQ1jRGPmqwpc69rjU/CuXq4zk
	 y1vt4rx0nLNIJ0l6uzFX2NcFHRGviXPzham8OYpfci9nm6kbjkYeGwsyhmSMyI0DcA
	 97Gl8Op71Y5ln0LlCRmA5i+Z8kyg2XDxfNXXD6r56PGWLVmvxiIBmZa1/litL1vzX6
	 LXxcULBPNzewVZ+kn8Nkt6lJmtqKdT9nYQLK19VXSyS805nxFOD6Zp4Hrg8DJInGB8
	 9gRIQqy3A0KXg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6L1KKPzhML;
	Wed, 16 Dec 2026 17:26:34 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 12/58] sched/deadline: Keep departing bandwidth across a root domain rebuild
Date: Wed, 16 Dec 2026 17:25:59 -0500
Message-ID: <20261216222630.904622-5-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-268872@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <b17e8d7a15d804119148d5e04c7a7401db5f3150.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-268872@kernel.org>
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

> Does nesting the global raw_spinlock dl_departed_lock outside every
> per-root-domain dl_b->lock break lock isolation between independent
> cpuset partitions?

Yes, the lock is global and nests dl_b->lock. The reply to this question
on v15 still holds. The message of this patch states why: a rebuild
frees the root domains. The cover letter asks Peter whether one global
lock is acceptable. The next version does not change this.

> Can holding dl_departed_lock with interrupts disabled across all of
> dl_clear_root_domains() cause long IRQ-off stalls on isolated RT
> partitions?

Yes. The reply to this question on v15 still holds. The message of this
patch states the cost, and the cover letter asks Peter about it. The
clear itself is as on tip, which also grows with the square of the size
of a root domain. Here all root domains are cleared in one section. The
next version does not change this.

> Does unconditionally charging dl_se->dl_bw to
> dl_bw_of(dl_departed_cpu) misattribute departed bandwidth and
> underflow rq->dl.extra_bw when that CPU is split into a new cpuset
> partition?

Yes, until the 0-lag time of the departed tasks. This is known. The
message of this patch states it as a limit, with the wrap of extra_bw
and the effect on SCHED_FLAG_RECLAIM tasks. The next version does not
change this.

Thanks,

Mathieu
