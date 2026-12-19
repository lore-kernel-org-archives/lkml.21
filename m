Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797673713;
	b=l3xHNTTsRSk5CDUver9ZKhXjlqjvuK6OTffnPDqi6sGHyM43YWiuXeY8VzoqUjOASp4n
	 sTYxqqKrJlXrr91Nzb8Hkyd+zvcmikSyelbCy7Ir53PnBuFfnwUNyS6zLsC7t6EpaF39t
	 PyvQBkY5LHLdj5uuuPSVBAqzmybGQPmjPu5j/eHrTsWPjEcXitBqNz1spihwHMZFFfH/t
	 RMNre27F92D5qZT2zHxmSaB2KTW4rGRbvCGRlZJnFsP025QnIK0ezHNHM/eKxo+oOwRu+
	 F+MgO6DxlobfFKZWJzyP5cHCNw+CptmIjxgPvE/7mnUnNeIXmqJEoC9EF768mWkyjiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797673713;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=P+3qf8lHKLnrDFeyFTtV0Gq5h3ImcETETe2qepHEu/U=;
	b=aegSXHeT2nt5t2hfm6E/JmmM9wj7naESNX857uQ5Y+jFfQvtuIcLeqEyFtWZqZ1Elz1V
	 t0Sd3XZF3elSwZ0b0DtEj0PdBw+8Tt8aFSE51zYeWkEF2fV8x4tICKRsJp4PQfxnKgf3i
	 wu7U9zS7mXOMDMGWzqkFYtH099bZvC1tF7GyI/zslWqzMcYyrRbNb29d19WHQxSwssWjJ
	 x956jX6S6NyWYDpi4igZwvRXK82/GmpleEDyiTkDg2zNlHAPE6rLHSmnmZbh+/RFzVDIo
	 qOydWKlX4cyL8X293IplPXuZVkFNMvqf46uSpoKIHRulpgOW5rqsyW2hy85E+6eDYTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dYRvKIeQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE9E4606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 09:48:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dYRvKIeQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84AF91F000D9;
	Sat, 19 Dec 2026 09:48:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797673713;
	bh=P+3qf8lHKLnrDFeyFTtV0Gq5h3ImcETETe2qepHEu/U=;
	h=Date:From:To:Cc:Subject;
	b=dYRvKIeQq2dwj+t/1ylgw8Fo4Vji+AY1AszzRMx5Wckx6lKF9K/3/XamuGHTMdLQW
	 Semyzhsy+eAgKlE/+Pa6fN/bzkEu4zYyuBVu29h1Yp4qcs1mokzLArZNKDEm1KN/3M
	 giohYkP1B8PZ5BlrGtgiWemILMHyBHh7xTAvQB8JGGwIFz32eB7YQHuLM9MhhEKs8E
	 nmQtgBLemCgY54wWfMgjR4hoN8qvwV8G3gtmwdKCXXJ5OiBLw1eRpPckZRmx77zFqB
	 GbZ+7fNVbrM7bvO4WrKycjCjFZJ3dfUQKkwxMWI8hG11Af0HShqnFTSqIH7RjWSSoJ
	 K9OI7Eayz7j1Q==
Date: Sat, 19 Dec 2026 10:48:28 +0100
From: Ingo Molnar <mingo@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@linutronix.de>, Will Deacon <will@kernel.org>,
	Waiman Long <longman@redhat.com>, Boqun Feng <boqun.feng@gmail.com>
Subject: [GIT PULL] locking updates for v7.5
Message-ID: <ayZS7NIwMUKcgbV7@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Linus,

Please pull the latest locking/core Git tree from:

   git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git locking-core-2026-12-19

for you to fetch changes up to 98b4d9a1ea9e39beb76bd86bf779ceb13e60d5d3:

Locking updates:

Implement batched multi-key static branch updates, which improves
dyn-debug performance significantly:

     "Batching multi-key static branch updates cuts dynamic-debug
      toggle wall-clock times by 5-6x on idle bare-metal desktops
      (2.5-4.9x under 2x CPU load, 28-62x in a contended VM) while
      slashing system-wide text-poke CAL IPIs by ~234-253x"

By Jim Cromie.

OSQ (Optimistic Spin-Queue) updates:

 - Use smp_store_release() in osq_link_next() (Peter Zijlstra)

 - Save the OSQ CPU number for 'prev', not the node address
   (David Laight)

 - Set the OSQ prev_cpu=0 instead of locked=1 (David Laight)

 - Refactor and simplify osq_wait_next() (Peter Zijlstra)

 - Remove the osq_wait_unlink_next(.node) argument (Peter Zijlstra)

 - Simplify osq_unlock() (Peter Zijlstra)

 - Use CPU number for 'next' OSQ pointer (David Laight)

rwsem updates:

 - Don't let rwsem readers retain the lock past a queued writer
   (Lorenzo Stoakes)

Rust integration updates:

 - Export Rust lock::do_unlocked() publicly (Andreas Hindborg)

 - Make Rust `GlobalLockedBy::as_ref` unavailable if T is not Sync
   (Priya Bala Govindasamy)

Misc cleanups/fixes:

 - Use the new NMI_BITS definition in the BPF self-test (Boqun Feng)

 Thanks,

	Ingo

------------------>
Andreas Hindborg (1):
      rust: sync: Export lock::do_unlocked()

Boqun Feng (1):
      selftests/bpf: Use the new NMI_BITS definition

David Laight (3):
      locking/osq: Save the CPU number for 'prev', not the node address
      locking/osq: Set prev_cpu=0 instead of locked=1
      locking/osq: Use CPU number for 'next' pointer

Jim Cromie (5):
      x86/alternatives: Keep text-poke batch sorted on insert
      x86/jump_label: Sync arch_jump_label_transform_queue() with batch limit
      jump_label: Add static_key_batch API
      dyndbg: Batch static branch updates across queries
      dyndbg: Batch classmap param bit-changes

Lorenzo Stoakes (ARM) (1):
      locking/rwsem: Don't let readers retain the lock past a queued writer

Peter Zijlstra (4):
      locking/osq: Make osq_link_next() use smp_store_release()
      locking/osq: Add unlink into osq_wait_next()
      locking/osq: Remove osq_wait_unlink_next(.node) argument
      locking/osq: Simplify osq_unlock()

Priya Bala Govindasamy (1):
      rust: sync: Make `GlobalLockedBy::as_ref` unavailable if T is not Sync


 arch/x86/include/asm/text-patching.h           |   1 +
 arch/x86/kernel/alternative.c                  |  82 ++++--
 arch/x86/kernel/jump_label.c                   |   6 +-
 include/linux/jump_label.h                     |  40 ++-
 kernel/jump_label.c                            | 339 +++++++++++++++++++------
 kernel/locking/osq_lock.c                      | 171 +++++--------
 kernel/locking/rwsem.c                         |  50 ++--
 lib/dynamic_debug.c                            | 140 ++++++----
 rust/kernel/sync/lock.rs                       |  26 +-
 rust/kernel/sync/lock/global.rs                |   5 +-
 tools/testing/selftests/bpf/bpf_experimental.h |   7 +-
 11 files changed, 591 insertions(+), 276 deletions(-)
