Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872833;
	b=F4izWVRT6/wTJNmuiVd3sTGgtDOCvshAFPuHKphXisrKpQCfDLu8/uZHEA02/L9f3tL+
	 sRSlMDM5R9mkR9eCTpWXi3UQTQ8jyt0p5yjAiQ1ON55ZV/BMsMbYLWk9F4g8f3zs9Ao4J
	 /ZzPjqDwi0jjRsWmUTBgqx8T1u9N2/lp3KzMzVcaxT8JeMyYb6j/b1wAvOohP4Nd2wySg
	 TxQEipvbkOvlkoijdC31VLkYLRHlI4U1g4v+MtcixNnA3Hs3YoJsJJpvocHF2hPm+hg0C
	 cbiDe+khZZovbAo65Kgg43qqQ/HHnhOj2Kzbg/kdRig53bziHy1AzGgEQFIKAIoIbHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872833;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject;
	bh=Nf9ap9NgETNNKyGeTEcxYRHF71cuTz/p4B2pfrnlH3Y=;
	b=QNSWnmOoOJ34+onpjArnIGzaVxTnj1tSET1cAaIxKzwfpz4MAx4opLc6y4Izp8IHq1lC
	 XbcJ+DzaZShxE5pwsHPdmddEMVTUmi//YTOjotiV3ennOkqyWM4ksr1bfK+D1qgeJCahc
	 DlCj0T/0uBXxRcLGefuPmLv7g663h+CryO4D/H/ZjQYMl/gVduhm9MHxj6KCCq+yDu2s/
	 7Mo4H/fux5OCHaz2MzEGhhqI4G7Xd66EIVp4SM9RjKdHxL/rHoF+prSX2aGGjz4zZN38v
	 v1SY3L268vZAJrywh5aPxgcYPsf/f016NqJz2wINsEUwQcKqZ8azkJm5Zn804tETF0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UAtrVv1T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C156606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 17:07:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UAtrVv1T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0085D1F000D9;
	Mon, 21 Dec 2026 17:07:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797872833;
	bh=Nf9ap9NgETNNKyGeTEcxYRHF71cuTz/p4B2pfrnlH3Y=;
	h=Date:From:To:Cc:Subject;
	b=UAtrVv1TDUdfajPdH51lI16pnSLnC1Z8schql+YmTzuaS+r629XAsyAGiMgJxYvh2
	 zNHcSl3KBANFaCwtCzRjMJTz2rzQd/FnHhy8z9cfAjH2a4CLCoVdKBeqJ3x3B2gyUr
	 KjKL7HtgPYUGViIrcv8Tp9sJwLskxYxkZoXVvqbgK0kqKTUX4F93MURLHaDclq6RmK
	 D07xlbMuynb+5pK37liR/Mf0eofI5ZVV4vo06yMElT2O9rW2oSkYxJNhzOlKB56NDy
	 ULca2yhQA2XjKSsRzTLPeyhePCwLuQGxzEI5b8ueCWSrvuSm+DKtkNGy6zbme+EBrp
	 8VWWwAz+MWBfg==
Date: Mon, 21 Dec 2026 07:07:12 -1000
Message-ID: <5d8ac89c1e5c56309ba727a202c5a377@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Lai Jiangshan <jiangshanlai@gmail.com>, linux-kernel@vger.kernel.org
Subject: [GIT PULL] workqueue: Changes for v7.5
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Hello,

The following changes since commit fa3089a04a4d529b61d7749bd691d99f310e87f4:

  workqueue: fix cancel_work_sync() on ordered workqueues (2026-11-25 06:00:08 -1000)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/tj/wq.git tags/wq-for-7.5

for you to fetch changes up to 1a3b40b00df29bfa5a55400d638af67270f27186:

  workqueue: improve the draining/destroying warning in __queue_work (2026-12-19 05:26:57 -1000)

----------------------------------------------------------------
workqueue: Changes for v7.5

The branch merged for-7.4-fixes once for a dependency. All of that is in
v7.4.

- alloc_workqueue() now defaults to unbound when the caller asks for neither
  WQ_PERCPU nor WQ_UNBOUND. BH workqueues stay per-cpu.

- New WQ_RT flag for workqueues whose workers run at the lowest SCHED_FIFO
  priority, for users that WQ_HIGHPRI can't shield from background CPU load.

- CPU bringup no longer visits every worker pool for each CPU, which was
  quadratic at boot. Freeze and thaw skip workqueues that aren't freezable.

- A false leaked-lock report on a BH work item when lockdep turns itself
  off, documentation corrections for cancel and flush, and debugging script
  updates.

----------------------------------------------------------------
Aaron Tomlin (1):
      tools/workqueue/wq_dump.py: Add busy worker inspection and BH pool states

Alice Ryhl (1):
      workqueue: doc: clarify cancel_work_sync() cross-workqueue behavior

Christoph Hellwig (1):
      workqueue: improve the draining/destroying warning in __queue_work

Jiayuan Chen (1):
      workqueue: Fix false leak report when lockdep is turned off

Marco Crivellari (2):
      workqueue: Make alloc_workqueue() unbound by default
      workqueue: doc: Update WQ_UNBOUND and WQ_BH documentation

Samuel Wu (1):
      workqueue: Skip non-freezable workqueues in freeze and thaw

Saurabh Sengar (1):
      workqueue: Skip unrelated pools in workqueue_online_cpu()

Tejun Heo (1):
      workqueue: Merge branch 'for-7.4-fixes' into for-7.5

Tvrtko Ursulin (4):
      workqueue: Simplify unbound sysfs attribute registration
      workqueue: Separate sysfs mutable vs immutable wq attribute sanitizing
      workqueue: Convert nice value tracking to priority based
      workqueue: Add support for real-time workers

mahuixin (2):
      tools/workqueue: emit valid JSON from wq_monitor.py
      tools/workqueue: filter queues before collecting monitor stats

 Documentation/admin-guide/kernel-parameters.txt |  15 +-
 Documentation/core-api/workqueue.rst            |  25 +-
 include/linux/workqueue.h                       |  26 +-
 kernel/power/Kconfig                            |   7 +-
 kernel/workqueue.c                              | 311 ++++++++++++++----------
 tools/workqueue/wq_dump.py                      | 114 ++++++++-
 tools/workqueue/wq_monitor.py                   |  11 +-
 7 files changed, 337 insertions(+), 172 deletions(-)

-- 
tejun
