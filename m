Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469282;
	b=vwb0ifc7OVC7R3GU50JcfR/sqxZs2dUIkpiPGCr5vnQaRw2Pejju/9Vp6pt19iSHu3c9
	 iP8AI5J486rNLtbeOzpRhzaRbb2rF2w5GxhMqPriKftfmmFdR9RrWDfKmsL8hNKsvxjDa
	 vUHC2tGfZvZt0Lr5A0ODjSpp4sBf5PahVLnAcAJEAF0i0r1eZen7X7si9ENXDo/YENQIj
	 Bovns//NV5MiyMy7eEaqyzQWJhFMxI6usi+inS1aidgA8aNbXKsDHDyTavLZEwPFWxLsv
	 juS9+Bgqokl+AS0y8xHW1v0fsn6S4HdzI19xF/uY3vgS8sSCJB8mlO2flqYNWxhUuhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469282;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=fQoUD0ZIoxyw9ozffk1Hj+f934y8jrM8U3Ahw/HlM9k=;
	b=n/6ZvEulIWuV8TDkHrucqwv8udBRuh78FgxTww02CP3yu9qyypiOITfBWKHAVuV4YyZa
	 5CHgj1zRL0Ro7Xuj18+jHBzxrfEQqNssLLF0ynDj0IzJGZpzCQVHbB4uqIGuFbUJzPfrz
	 J9TwnDIwFRMPj5jb6hj73rcxlCXEaDQ9isQgi05XHCKBPp8ssHLvH1RY+qgzUZ1oZ4G3L
	 6rjVPeMoRif6vbgVuSaPxb2h84kHN5Kgn5F9j+mgJGrpeMMm/lNx+uH4PYgnrSoM+i9yl
	 2iy+X94uhr23Kyu4fsA/M8PYieEpWHFAbnxtwYToxKPeVhBvMq7iKxjctKCL39ux/6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=qG2pKsS7;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBD8F606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:48:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBD8F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=qG2pKsS7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:From:Reply-To; bh=fQoUD0ZIoxyw9ozffk1Hj+f934y8jrM8U3Ahw/HlM9k=;
	t=1798469281; x=2113829281; b=qG2pKsS7wOLlgXGv72Zop6rVMBAkUU5Dh6PXGozjWkfXhwZ
	AwlF4dQ1hBNEHQvn+NaaeObK+Y25xuHyKmPT8NLwRmO92x+q6uFAnHYPk966gjdAIMkHzRRM8vDs7
	4Hr1scMyBZ8hfmg1X3XUDfYPrktRmBMcvTw6cn4O5lq91oqtkNRgTSU1/RnfAXdY+mOP0BZiJitpo
	68ifWQNyrEgveoOYNAUPJ8LyxXd7vraWrKS8TNZoUZEgJcECAlAaZL7OyMAIQVPPoiy+DBdkguPWN
	/IKs0+LAmx1BQDRaGYpFm2MScZ+FvwjQjE+4PFNg5qa6S9LywFC4yHFm0z+cc9/w==;
Received: from [58.29.145.179] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xiC0y-0000000AkwR-3fEi;
	Mon, 28 Dec 2026 15:47:57 +0100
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
Subject: [PATCH v8 0/2] sched_ext: Add p->scx.bpf_priv for O(1) task context lookup
Date: Mon, 28 Dec 2026 23:47:49 +0900
Message-ID: <20261228144751.613288-1-changwoo@igalia.com>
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

The scx side, updated for v8, uses scx_bpf_task_priv() in its shared task
data library and in scx_lavd:

  https://github.com/multics69/scx/tree/changwoo/taskc-caching

ChangeLog v7 -> v8:
 - New patch 1 (Tejun).
 - scx_qmap: Take the value with scx_bpf_task_priv() and drop
   lookup_own_task_ctx().

v7: https://lore.kernel.org/r/20261223130259.311038-1-changwoo@igalia.com
v6: https://lore.kernel.org/r/20261221052824.545151-1-changwoo@igalia.com

Changwoo Min (2):
  sched_ext: Check the owner of p->scx.bpf_priv in scx_bpf_task_priv()
  sched_ext: scx_qmap: Cache task_ctx in p->scx.bpf_priv

 include/linux/sched/ext.h                | 22 ++++---
 kernel/sched/ext/ext.c                   |  2 +-
 kernel/sched/ext/sub.h                   | 26 ++++++++-
 tools/sched_ext/include/scx/compat.bpf.h | 73 ++++++++++++++++++++++--
 tools/sched_ext/scx_qmap.bpf.c           | 27 ++++++---
 5 files changed, 123 insertions(+), 27 deletions(-)


base-commit: 1c24a707f9f13aece0e282a38eeff82a5774d7e4
-- 
2.98.0

