Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798590720;
	b=dp2SH8wSF5CglCKgwnvUvO8cOV4zVhkgX+aEqkZi02JJriHjzgAdJnsIqD7F9mA/CPVM
	 o3bfW/3Xn2YufFxVeKcsRIAYqXYaT5oEICGx3Jn/XgVM+3W+U8TX2KZkNPumX5K+ym7mO
	 TX+bQHwMx7/yPoApO3KmQN13LsJ+G9CLwMparbe6AMkoQmJEnje8tQupXVAXMDPss6pc3
	 PFuI0ud4PA2CiqGIjVaTYFk6lynve7PdF5YcOzQdyZLCia+c4EsX99IPMjxQaITcaji1V
	 XE9OyJPhFMgVTVHoLf6Nk+W/28OiMvUMPwjSIMnNzY+oPPsYy+n0O4xUGSkOzUzx4gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798590720;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=kfzfYbQxlHoMPbvLrs32J6cL2mOjvEnEgfRa5Q69+Q8=;
	b=KFUbcEh1ODbmQBjpfKLXa+OHSeuhdpA/Ot6zM8IJqpTg7mp2j9w31uq+QUF8gu9Bfq3P
	 p1z8iTpiv41d9+DzJM2KzQ6mZxy/lGlA4Ojh+00DNZPyskQhKXqMGtIudpyK9hbodLbB3
	 JVrd/Wo+25JXZJK1llASh0snHdsWFCDPyDmMq7rIX90DYAjLQktILgcn9ow/x1R6a2dA0
	 xgiqfJrEdZi85aH5ge1GTvFFgvSkgnjqusY2/xamABcAUbG3mV/F3EdEPcyZnMVgD0d2m
	 doGc7Wb+GWkn3ximf/R2drQH1GX48B0ym+bLcqEbzCgHUiLpPh0eJQFeVA7/20ujwbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=PxH+veZM;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55276606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55276606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=PxH+veZM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:From:Reply-To; bh=kfzfYbQxlHoMPbvLrs32J6cL2mOjvEnEgfRa5Q69+Q8=;
	t=1798590720; x=2113950720; b=PxH+veZMWM7OMfX748C3cFrAMKDxced1tWIIY0+xmJ+RKyG
	E8z3/UlhPz5nso4MALc66MV0F3dMd53lGb2ZRzAyOh6bq4Ot7uK8s+DOY91qNV89+iiofHANEnTod
	hlHnWyG0SjqO4KoOUp0bFP4BwBE0R4vL4Lb8wvPcjyvE0Lve7Lc0T3waF6lbu+NjoyJvPJ/WlpOLc
	aKxSMJ9eh6TN6fd+TWMsmFQNg7Q5zvnukrCXNPMYyak/u0Hp0rr8mVUOz5XLlBe0pTvoem+urwGn5
	DnblCaxp92d1MoK3jNGMChaYZ4UhD4bwefR1jijsdlREurHZ0SqQy1iLacQ4iJEA==;
Received: from [58.29.145.179] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xihbe-0000000BC8r-3inE;
	Wed, 30 Dec 2026 01:31:55 +0100
From: Changwoo Min <changwoo@igalia.com>
To: tj@kernel.org,
	void@manifault.com,
	arighi@nvidia.com,
	changwoo@igalia.com
Cc: david.dai@linux.dev,
	Gavin Guo <gavinguo@igalia.com>,
	kernel-dev@igalia.com,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v9 0/2] sched_ext: Add p->scx.bpf_priv for O(1) task context lookup
Date: Wed, 30 Dec 2026 09:31:47 +0900
Message-ID: <20261230003149.1272512-1-changwoo@igalia.com>
X-Mailer: git-send-email 2.98.0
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

Patches 1-4, 6 and 7 of v6 are in sched_ext/for-7.6. This resends the
remaining scx_qmap patch on top of a kernel change that makes the lookup
safe.

With sub-schedulers, a task can move to another scheduler whenever its rq
lock isn't held. v7 left it to each scheduler to check that
p->scx.bpf_priv is its own, and qmap_dispatch() missed a case. It could
write through another scheduler's value for @prev, as the rq lock can be
dropped before it gets there. Such a check is too easy to get wrong.

Patch 1 makes the kernel keep the owner's id and a sequence count next to
the value, so that scx_bpf_task_priv() returns the value only to its
owner, as Tejun suggested. Patch 2 is the qmap example on top of it, which
no longer needs an owner check of its own.

Two details differ from the suggestion:

 - The id is the low 32 bits of the sched id, as with p->scx.slice_oob.
   That squeezes the value, the id and the count into 16 bytes, so a
   lookup can read all three from a single cacheline where the layout
   allows.

 - The reads use read barriers, not acquire loads. The verifier rejects
   load_acquire on a task pointer that is trusted on one path and RCU on
   another, as in qmap's lookup_task_ctx():

     same insn cannot be used with different pointers

The scx side, updated for v9, uses scx_bpf_task_priv() in its shared task
data library and in scx_lavd:

  https://github.com/multics69/scx/tree/changwoo/taskc-caching

ChangeLog v8 -> v9:
 - Mark scx_bpf_sched_id() KF_SPINLOCK_SAFE, so that scx_bpf_task_priv()
   stays usable with a BPF spin lock held (Andrea).
 - Add __scx_read_mostly and cache the caller's id in it, so that a write
   to another global doesn't bounce its cacheline (Sashiko).

ChangeLog v7 -> v8:
 - New patch 1 (Tejun).
 - scx_qmap: Take the value with scx_bpf_task_priv() and drop
   lookup_own_task_ctx().

v8: https://lore.kernel.org/r/20261228144751.613288-1-changwoo@igalia.com
v7: https://lore.kernel.org/r/20261223130259.311038-1-changwoo@igalia.com

Changwoo Min (2):
  sched_ext: Check the owner of p->scx.bpf_priv in scx_bpf_task_priv()
  sched_ext: scx_qmap: Cache task_ctx in p->scx.bpf_priv

 include/linux/sched/ext.h                | 22 ++++---
 kernel/sched/ext/ext.c                   |  4 +-
 kernel/sched/ext/sub.h                   | 26 ++++++++-
 tools/sched_ext/include/scx/common.bpf.h |  6 ++
 tools/sched_ext/include/scx/compat.bpf.h | 73 ++++++++++++++++++++++--
 tools/sched_ext/scx_qmap.bpf.c           | 27 ++++++---
 6 files changed, 130 insertions(+), 28 deletions(-)


base-commit: 1c24a707f9f13aece0e282a38eeff82a5774d7e4
-- 
2.98.0

