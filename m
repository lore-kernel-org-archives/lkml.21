Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795938260;
	b=L0rTkyr4Lbq19Q2wvqDuMjUYRS2JLT2p5+jatREqBexkyl3fVz5gW7OVvj6tbSFBdPuO
	 nJaxMTGLSu6Kkho1MuFvwnAh+HXWs+onYrcL+N4Ex+cqPuMToL2iAWM6EzT0kBH/zAWtk
	 7y0ZEg85cPsnd/WjZaDz8V1hIhkQ0USCnriBfFGFIweBrB6zd6wYxHzhLX+j5/V3jxLrT
	 xpJBcu8ytlL0PsMzZ6HyuMTwbQGrM4iJH1D4Sn1FY4TEYvX9TJESXC+RD3Lat38CyBGC1
	 j6887Pfya3iJsiv36GDGJeMz2v1r5gCljWuKWaoLJ6lX8b/nj6DX8x3XQlXurBFUS1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795938260;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=oF0+dg7YephUyAObl/pUuJ5f52A/WCeu4poy1y8ij08=;
	b=OGUIoqwI9GNW661sHA9arBFqh8Ywdnf2XD9pR8LJ+/asqestSA7HBvckXm42+0mceFBw
	 1PfRkBOwLl8OltQzRr8L05ohTlwhUHRfyys9KKHKpxk8Jqn2dHbP15o6UGBlcJOlKob9N
	 NyS4h+KqizDU254vllu96xwZDUU77JH4ISbJtDLgOVk2oVpcY0bJeGx4z/WtzM33XXjbc
	 ZF54Tml+cuyouX/ucj7hTRVs40HBBs5JmtxcTBWCP5qh53gQclKvZ2g6uB6ThhPWUFjxC
	 HWwYRLAhRY88m+JsNCRRFbiDuVLZqRXmbt6Ht6S0wHM2dfBSEzVQlAeg8/QIaZnk+Vw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O3hTqApg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29D9B606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 07:44:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O3hTqApg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795938260;
	b=AySxXZBMdqki/Vk3j+Ln/8fhCRdpNAuDHzPXSpg4K/wjlk8mthEVSk+S2KSfyx+x1ymu
	 Cf7t671a8eQPVr4JJmGN5HRsdAK9D26WP6qQg8T32rvcpSHBIphXjsRvTXmXHIJi4AsKc
	 jEp3Y82Ye4pSw6cMxA/i+OeMwBKg6u1+LrXlKoh4ZVwYEAevb7HmBVZ4LZmloLeIOWFVy
	 iiRptJlsDyzlKOzd4YpD8CnnzDEV/nKfbJiayeO4GOe1afksftVzkxycM6UUvKSAYV3Xp
	 1SDD7pmu9nr+rqj9EwtM2j/5gO96MOXoXx25IMoHvKGTDiZNj8bdMzn1vF7Q/oVkSXQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795938260;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=oF0+dg7YephUyAObl/pUuJ5f52A/WCeu4poy1y8ij08=;
	b=akkU9pc1jilLPbIIwRGVUFsS8GxgkRNARCTCwxG5guuYA0kHDfJJ9o3yMwYVOZABwZEZ
	 fcOoQ4ezNoFpBBjTSS4f0Bk8XmkKzd18iIgh5HH6zfGCc5ANCjBZ4c7EppRvTHUUSeFAI
	 a8EPDtjox9SxofNNhlWp5UvjB8r2xrRKvUOPdqLu7kVSYkAxQIPlo0uGFAof6iAqtBEQ1
	 rdbI+frbVj6V7nOEONY2lc8DPnx+/1XDmKk8Y2YimuRszmczUuryb2O85Mau46J2Ogno3
	 /tiY1hB1qpF/k4PaSLyb4RM3EDXqQpbcM/hp/XyLW72stc8ylxAGUIbi2LJUo+eh1Ig==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 338141F00896;
	Sun, 29 Nov 2026 07:44:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795938260;
	bh=oF0+dg7YephUyAObl/pUuJ5f52A/WCeu4poy1y8ij08=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=O3hTqApggopI996EtwWL8CyDrRpOrQyTLrzIZjhIDk94UtUeFlKDjGT6RWVzsetHq
	 sCFXKfJajDKc21mWHR65pdWsx3iy/WFf3BinwMnnuCOOT1m57/Yl2NKrWsBHJVm/x5
	 T26klRA7uuevgrf6SBXPYswiyBBVWXbEGTBvsrd3m7DdIea3tzpOFYBhGs2PRIFCHK
	 VCYd1F8DI5a0jNEImkqTarEEajL4ZON4yC1BHX2gmnasMIKy0EQzaMAz1OGdr1/vE1
	 9Hq82ZI/C63YYzk4Evw+4KA5LVZFYm3k1iy5yc8ZLFv5rUOqMK6tFfu8nDgk0qHyqb
	 a+Q5zlKDyyp9w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8478C4E3E5;
	Sun, 29 Nov 2026 07:44:18 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Subject: [PATCH v2 0/7] jump_label, x86, dyndbg: Batch multi-key static
 branch updates
Date: Sun, 29 Nov 2026 00:44:13 -0700
Message-Id: <20261129-jump-batch-261128-v2-0-b1829d2429f0@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/y3NQQ6CMBBA0as0s6akU7BCV97DsMAywBBLSYtEQ
 7i7kbj9i/d3SBSZElixQ6SNE4cZrNCZADe280CSO7ACtNIGUVdyevlFPtrVjfJfsKvqjoy5Fn0
 JmYAlUs/v07w3mYCR0xri51xs+KunpgplFF6U1jnWpaorI1FO7HMXg2e6Db7lZ+6Ch+Y4ji8UN
 fEfqQAAAA==
X-Change-ID: 20261128-jump-batch-261128-1d89de6673f4
To: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, 
 x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, 
 Peter Zijlstra <peterz@infradead.org>, Josh Poimboeuf <jpoimboe@kernel.org>, 
 Jason Baron <jbaron@akamai.com>, Alice Ryhl <aliceryhl@google.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ard Biesheuvel <ardb@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, Jim Cromie <jim.cromie@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795938258; l=5863;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=L2mv8aqbBOSk0wJDzd9OFsBABTQsUl2hFs0qYHYV7gY=;
 b=6kGhBPd1vBgW5KPkMt92mO4yEHkCJQDQ0Pi25Dc4IOflakhVk2smv7jVDkuMl3Wbd955FAlX5
 wRTYyWU5iOgBEXibL9IzEWEwCaCfTzFxpi3mqP1Af943CNe18E9pQuV
X-Developer-Key: i=jim.cromie@gmail.com; a=ed25519;
 pk=C6E5ODlPQo7ZBynATXH9wg7K6HxP0pIXyf4s38Qw0XE=
X-Endpoint-Received: by B4 Relay for jim.cromie@gmail.com/20260203 with
 auth_id=958
X-Original-From: Jim Cromie <jim.cromie@gmail.com>
Reply-To: jim.cromie@gmail.com

Toggling many boolean static keys at once -- such as enabling or
disabling pr_debug() sites across vmlinux and loaded modules --
currently patches one static_key at a time, sending cross-CPU text-poke
IPIs per site (~39.7k CAL IPIs to flip 1,885 active builtin keys across
8 CPUs on x86). Even if kernel/jump_label.c defers
arch_jump_label_transform_apply() across keys, x86's
smp_text_poke_batch_add() finish()es whenever a patch address arrives
below the tail entry (~2 entries per batch in dyndbg descriptor order)
and hides its 256-entry queue limit from jump_label.c.

This series fixes all three layers so multi-key static_key_batch
updates fill x86's 256-entry text_poke_array cleanly:

0. x86/alternatives (1/7): keep text_poke_array.vec[] sorted on insert
   via lower-bound binary search and memmove() inside its 4 KB page,
   preserving the 1-comparison fastpath for pre-sorted callers (ftrace
   and single-key jump_label) while letting unordered multi-key callers
   fill the batch and rejecting duplicate @addr entries before queueing.
1. x86/jump_label (2/7): add smp_text_poke_batch_try_add() and return
   its bool status from arch_jump_label_transform_queue() so
   __jump_label_update() flushes at TEXT_POKE_ARRAY_MAX (256) in
   lockstep with text_poke_array when multi-site (e.g. inlined) keys
   fill the 256-site array ahead of MAX_QUEUED_KEYS (256).
2. jump_label (3/7..4/7): plumb @apply through jump_label_update_key()
   (no functional change in 3/7), then add core-only (unexported)
   static_key_batch_begin/end(), DEFINE_LOCK_GUARD_0(static_key_batch),
   and static_key_{enable,disable}_queued() using negative transitional
   markers (-1/-2) finalized via release stores after IPI completion.
3. dyndbg (5/7..7/7): switch ddebug_change() to queued static-key
   batching, assemble changed classmap parameter bits into one
   multi-query buffer, and hoist ddebug_lock and
   scoped_guard(static_key_batch) to ddebug_exec_queries().

Measured on an 8-vCPU x86_64 guest (v7.4-rc4, 1,997 builtin pr_debug
descriptors / 1,885 non-init keys / 1,964 jump sites,
CONFIG_PROVE_LOCKING=y):

  Workload                        master     v2 (7 patches)   Speedup
  -------------------------------------------------------------------
  echo "+p" > control             39,712          282 CAL      141x
  echo "-p" > control             39,674          255 CAL      156x
  "+p ; -p" (1x)                  79,256          424 CAL      187x
  "+p ; -p" (4x)                 316,773        1,435 CAL      221x
  classmap bitmap 0x3ff (10 cls)     330          143 CAL      2.3x

Bare-metal desktops (vmlinux + loaded modules incl. amdgpu):

  Host / CPUs / Sites          "module amdgpu +p"   "+p ; -p" (4x)
  ----------------------------------------------------------------
  Ryzen 9 6900HX, 16c, 8,484          615 CAL           12,524 CAL
  Ryzen 9 3900X,  24c, 8,197          909 CAL           18,243 CAL

Both match the theoretical floor ceil(N / 256) * 3 * (CPUs - 1) per
toggle within ~2% (~240-250x fewer CAL IPIs than unbatched master).

Verification & Tooling Disclosure:

0. Tested on 16-CPU (CONFIG_PROVE_LOCKING=y,
   CONFIG_FTRACE_STARTUP_TEST=y, CONFIG_EVENT_TRACE_STARTUP_TEST=y) and
   24-CPU AMD Ryzen hosts, plus 8-vCPU virtme-ng with
   CONFIG_STATIC_KEYS_SELFTEST=y (extended with batch + reversal cases),
   CONFIG_TEST_STATIC_KEYS=m, CONFIG_TEST_DYNAMIC_DEBUG=m, boot dyndbg=
   queries, and ftrace function tracer; 0 lockdep or dmesg warnings.
1. AI coding assistants (Gemini CLI / Antigravity) assisted with
   refactoring the commit split, designing the binary-search insertion
   sort in 1/7 and queue-limit sync in 2/7, and running virtme-ng and
   host IPI benchmarks; all code and commit messages were reviewed and
   tested by the author.

Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
---
Changes in v2:

0. CC x86, jump_label, ftrace, and dyndbg maintainers across the full
   series.
1. Split the combined v1 patch into single-purpose commits ordered
   x86 -> jump_label -> dyndbg, with mechanical @apply plumbing
   isolated in 3/7.
2. Drop all EXPORT_SYMBOL_GPL() exports on the queued static-key API
   (core-only).
3. Drop pr_debug() instrumentation from arch/x86/kernel/alternative.c.
4. Replace deferred sort() with binary-search insertion sort in
   smp_text_poke_batch_add() so vec[] stays sorted and duplicate-free
   at all times without touching smp_text_poke_batch_finish().
5. Propagate queue-full return from x86's
   arch_jump_label_transform_queue() so multi-site keys do not
   desynchronize the 256-site text_poke_array from the 256-key
   jump_label queue.
- Link to v1: https://lore.kernel.org/lkml/20260306015022.1940986-1-jim.cromie@gmail.com/

---
Jim Cromie (7):
      x86/alternatives: Keep text-poke batch sorted on insert
      x86/jump_label: Sync arch_jump_label_transform_queue() with batch limit
      jump_label: Plumb bool apply through jump_label_update_key()
      jump_label: Add batching API for queued static key updates
      dyndbg: Use queued static-key batching in ddebug_change()
      dyndbg: Batch classmap param bit-changes into multi-query
      dyndbg: Hoist lock and static_key_batch across queries

 arch/x86/include/asm/text-patching.h |   1 +
 arch/x86/kernel/alternative.c        |  85 ++++++++---
 arch/x86/kernel/jump_label.c         |   6 +-
 include/linux/jump_label.h           |  22 +++
 kernel/jump_label.c                  | 282 ++++++++++++++++++++++++++++++-----
 lib/dynamic_debug.c                  |  81 ++++++----
 6 files changed, 387 insertions(+), 90 deletions(-)
---
base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
change-id: 20261128-jump-batch-261128-1d89de6673f4

Best regards,
-- 
Jim Cromie <jim.cromie@gmail.com>


