Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796777262;
	b=Y6TJfYDOwlpigiJwkTFd2S0tLeQ2eCb5kz4NFhbR7ggx+3/KqqaZ6Jd/nAeBlzvxtBXS
	 6UBL1Tg9o2NTJ/++kAGROlmgjNxNQA2+0jYq9W72vuhwExKlTnjJCZ4NFDqFcoxiFRoul
	 7rHPPeRSrIlLvq1e2gZhoJ5BEj9Vrl6D+7wimAsj932OYAKaGyPeXcMy2Di6Xh5cPagNu
	 OB17YfnZ8aQilCuti7VH6twi2YMYfp1r2vQH/apJ2JUP6epritZedD64qbup2ckj3p97a
	 9wGfr31L7bx//YBRGK4ekS476hln5P+bTWq+nALdhQnoTQ8uVPvo5RXYnvbqlxUoG5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777262;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=ZFDAGhKlXB6bn/DdUlZyzUzVUVbMQ+9JyWMdOzTCG9k=;
	b=kxxQTrXU0ypBhysHFoeOGM2K/6qaSjoP27DM+AHMxfyr0yP4kv6jb9yP2tONDQxRHK1y
	 fMgNGrCGzz+9eYJjkqjEttlZxUP59Ats8adbmj4X+/RG2282fcNk8rGYYajNDQxDvfwcy
	 Hgx9CPs5DCF9aAAfYAKsSzKZH8/6tn51T+jg9yrARDVCvxJ7uiA861n651PreFEJGjUIp
	 qpQzBdq5et5e5ZigtcxP7DrCxKBgCz5Qe3zlV7ny5WrsldwAe+/1VJGvQ5OOVCdDSaeVo
	 G6Ts9mkQTb8r9tUOCgfHlU4Yiv53Gyak3TUdFPYIdGWQd556C48w2MX/VMJGRmJX5SA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S4xt1041;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38002606A320
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 00:47:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S4xt1041
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796777262;
	b=qDNxs0HkysVwv3qwAXcD8UD/LwDGol4rOxZCy9VM75FhEuNj8WkyIhTEcVaWODwCfev5
	 AU8IHj+630WJ5Z7GmQJmyJiUDTSilLJrEg/Vd9sH4bj1lvoolJT6O6VEDhGLIByWMD0MC
	 ZCbMHonuzO+UutBgjQOyT8107rTNYGwKcs9o/VMVF3UhCO69Wd7B3CRZdNNspAFpcn6Pl
	 k7Gly2OHYH97kO2MOAxsACu3U7evaKBjRv+g72LH1xUdDJj9WD0W77Dn54A8fvRpckHrl
	 vjhwhv6SAjC28UBqxWgJOF34qeLbaty1YcDgb1OpN0M0Tte6B/g9+OAfPzgcHRE+0nw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796777262;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ZFDAGhKlXB6bn/DdUlZyzUzVUVbMQ+9JyWMdOzTCG9k=;
	b=Sks/c7IhE0CggsglZPabgkj/stCr5cYoMu8RZKKM0nvzYj7YjvSq8uGHAK2YbVI6qCZv
	 583rMLqzvX3heOqstpQ6/2wvH5oUJZ1IF60OkcfF78AmwwEDRfyfYEvM7KKx/ia1in0nE
	 SjUVUmjHXU4fEwQCxwF3U586kXWrjHHSVCJ0ImSq7P4ToQp4q8/rBr4YyjaSsjQVzWqbN
	 0Nl0UaZiiMXMh4Zp0mM51tV+bWfnwYRGt2rW9DrgAXW2XhfZj5LgAjpLXWY5/iCjJGnge
	 00ZcGnWi5wNRXcLAUyqyG2TutcLB2TUIfTlVRj+EV7g+YVJEDhxqTYFJK8wDb0CSjew==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 14C081F0092B;
	Wed,  9 Dec 2026 00:47:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796777262;
	bh=ZFDAGhKlXB6bn/DdUlZyzUzVUVbMQ+9JyWMdOzTCG9k=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=S4xt1041o9Dci5CvIv93qv1VvB7PfbV6Q7O2Iybo0cp00uew69SsagFIcOf33A0on
	 2JNo/j2zjs8fULsWXHz2YWuQS98oduNgaR4gZ3fT1rWj0TevTBlrw1+AW57rAuUKRh
	 RDkENazGpR54NCdwxsMwYXtHyPrEDi5Ylxdfz/7O6ciJQfk/L2KlRLmETXLrzDM76f
	 JDiLKkDbPvvTZCOW0ngBiaIlWZyVaDTrI4mZh/s/m9+mhXeOk0ex14rsPyMcq+9GCX
	 LezNjinDP27e9N6lskRJFFOx6hB01MRh6ES4SS0HJaRCHes0Xbw+TwAa9j10R21s2a
	 SKOl8W3TN6Wcg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5D58851646;
	Wed,  9 Dec 2026 00:47:40 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Subject: [PATCH v4 0/5] jump_label, x86, dyndbg: Batch multi-key static
 branch updates
Date: Tue, 08 Dec 2026 17:47:28 -0700
Message-Id: <20261208-jump-batch-261128-v4-0-8ed8e73f9dd7@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/23O0YrCMBAF0F8J89wpM9M0Nn3yP8SH2KQ2YqykW
 lyk/75Ylt1FfL1wz71PmEKOYYJWPSGHOU5xvECrdKGgG9zlGDB6aBUIiWGWBk/3dMWDu3UD/iT
 sG+uDMZuq11AouObQx8dq7vaFgiFOtzF/rRMzv9JVo4oMcU0iJVtNtjHIeIqp7PKYYtgek4vns
 hsTvJBZfovMYj/cmAUJD9yI9aLF9vQuVH+CkP4kVEgozntX1672G/4vLMvyDR0zSuotAQAA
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796777259; l=11904;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=cUr2DaHe3z2Jj94DFVNfq1kWxHnLYqpOzHhFL2hthvU=;
 b=ASe4UFLhdIY5i8hC+mGiKfqh+3/cnjcUsA70OBWWvoKlH2XzpffN1FRd1yalhJJ+bIkWmB9F5
 YRg9I58AqF5Bj2Fks/4q779COgCO1/twU6zqVgODZLwXbyH3P5G7jkS
X-Developer-Key: i=jim.cromie@gmail.com; a=ed25519;
 pk=C6E5ODlPQo7ZBynATXH9wg7K6HxP0pIXyf4s38Qw0XE=
X-Endpoint-Received: by B4 Relay for jim.cromie@gmail.com/20260203 with
 auth_id=958
X-Original-From: Jim Cromie <jim.cromie@gmail.com>
Reply-To: jim.cromie@gmail.com

Batching multi-key static branch updates cuts dynamic-debug toggle
wall-clock times by 5-6x on idle bare-metal desktops (2.5-4.9x under 2x
CPU load, 28-62x in a contended VM) while slashing system-wide
text-poke CAL IPIs by ~234-253x (v7.4-rc6, non-lockdep, 5-run medians):

1. Ryzen 9 6900HX (16c, 8,487 sites incl. 3,166 amdgpu; load = 32 dd):

  Workload              Base (CAL / ms)  Batched (CAL / ms)  Wall   IPI
  ---------------------------------------------------------------------
  amdgpu +p (idle)      142k /  58.5 ms   610 /  11.6 ms     5.0x  234x
  amdgpu -p (idle)      142k /  65.0 ms   609 /  12.1 ms     5.4x  234x
  amdgpu +p/-p 1x idle  285k / 122.6 ms  1.2k /  21.5 ms     5.7x  246x
  amdgpu +p/-p 4x idle 1.14M / 423.6 ms  4.6k /  77.0 ms     5.5x  249x
  "+p ; -p" all (idle)  748k / 283.6 ms  3.1k /  49.0 ms     5.8x  242x
  amdgpu +p (load)      142k / 151.6 ms   590 /  34.7 ms     4.4x  242x
  amdgpu -p (load)      142k / 129.8 ms   590 /  43.3 ms     3.0x  242x
  amdgpu +p/-p 1x load  285k / 183.5 ms  1.1k /  68.4 ms     2.7x  252x
  amdgpu +p/-p 4x load 1.14M / 622.6 ms  4.5k / 251.4 ms     2.5x  253x
  "+p ; -p" all (load)  748k / 416.0 ms  3.1k / 151.1 ms     2.8x  244x

  (* amdgpu +p/-p = "module amdgpu +p ; module amdgpu -p" 1x / 4x)

2. Ryzen 9 3900X (24c, 4,802 sites; load = 48 dd):

  Workload              Base (CAL / ms)  Batched (CAL / ms)  Wall   IPI
  ---------------------------------------------------------------------
  "+p ; -p" (idle)      638k / 118.6 ms  2.7k /  19.3 ms     6.2x  234x
  "+p ; -p" (load 48)   638k / 229.4 ms  2.7k /  46.9 ms     4.9x  237x

3. 8-vCPU virtme-ng (v7.4-rc6, b0-dd-drm, 2,004 sites; load = 16 dd):

  Workload              Base (CAL / ms)  Batched (CAL / ms)  Wall   IPI
  ---------------------------------------------------------------------
  "+p" (idle)          39.7k /  44.6 ms   288 /  15.7 ms     2.8x  138x
  "-p" (idle)          39.7k /  43.7 ms   285 /  16.1 ms     2.7x  139x
  "+p;-p" 1x (idle)    79.3k /  80.4 ms   445 /  25.3 ms     3.2x  178x
  "+p;-p" 4x (idle)   316.8k / 311.1 ms  1.5k /  86.6 ms     3.6x  216x
  "+p" (load)          39.7k / 154.2 ms   285 /  41.4 ms     3.7x  139x
  "-p" (load)          39.7k / 153.7 ms   277 /  42.5 ms     3.6x  143x
  "+p;-p" 1x (load)    79.3k / 276.8 ms   442 /  69.1 ms     4.0x  179x
  "+p;-p" 4x (load)   316.7k / 851.3 ms  1.4k / 261.0 ms     3.3x  219x

4. 4-vCPU virtme-ng under syscall load (v7.4-rc6, 8 dd workers, 3-run
   medians, b0-dd-drm / b0-dd-drm-all):

  Workload              Base (CAL / ms)  Batched (CAL / ms)  Wall   IPI
  ---------------------------------------------------------------------
  "+p;-p" (dd-drm)     34.2k / 220.9 ms   262 /  76.6 ms     2.9x  130x
  "+p;-p" (dd-drm-all) 32.6k / 177.4 ms   263 /  19.3 ms     9.2x  124x
  modprobe amdgpu +p   26.3k /  8.42 s   3.6k /  8.33 s      1.0x  7.3x

Bare-metal CAL counts match the theoretical floor
ceil(N / 256) * 3 * (CPUs - 1) per toggle within ~2%, and batching keeps
wall time nearly flat as CPUs scale (8 -> 16 vCPUs idle: baseline "+p"
doubles 33 -> 60 ms while patched stays at 5.7 -> 6.9 ms).

Why this happens:

Enabling or disabling many static keys currently patches one key at a
time, sending 3 cross-CPU text-poke IPIs per key to every online CPU.
Even if kernel/jump_label.c defers arch_jump_label_transform_apply()
across a batch of static keys, x86's smp_text_poke_batch_add() flushes
whenever a poke address arrives below the tail entry (~1.93 entries per
batch in dyndbg descriptor order) and hides its 256-entry flush
boundaries from jump_label.c.

This series updates all three layers so static_key_batch guards
transparently coalesce static_key_{enable,disable,slow_inc,slow_dec}
{,_cpuslocked}() calls:

1. x86/alternatives (1/5): Keep text_poke_array.vec[] sorted on insert
   via binary search and memmove() so unordered multi-key callers fill
   the batch while pre-sorted ftrace pokes stay on the one-comparison
   tail-append fastpath. Flush first on duplicate addresses to preserve
   the sorted/unique invariant for __inline_bsearch().

2. x86/jump_label (2/5): Split smp_text_poke_batch_try_add() out of
   smp_text_poke_batch_add() and return its status from
   arch_jump_label_transform_queue() so jump_label_queue restarts
   alongside text_poke_array on boundary hits.

3. jump_label (3/5): Add static_key_batch_begin/end{,_cpuslocked}() and
   their DEFINE_LOCK_GUARD_0(static_key_batch{,_cpuslocked}) guards. Track
   batch_owner so static_key_*() calls skip re-locking, queue their
   pokes, defer -1 -> 1 until __jump_label_finish(), and flush early on
   same-batch revisits, while keeping _cpuslocked() out-of-line with
   lockless fast paths and exports intact.

4. dyndbg (4/5..5/5): Hoist ddebug_lock and
   scoped_guard(static_key_batch) in ddebug_exec_queries() to coalesce
   static branch updates across sub-queries, and batch classmap bitmap
   and multi-token symbolic writes in ddebug_apply_class_bitmap() and
   param_set_dyndbg_classnames().

Two follow-up series have been prototyped on top of this work (noted
here because they reuse 1/5 and 3/5's batch_owner pattern directly,
showing the infrastructure pays off beyond dyndbg):

1. Pattern reuse (static_call_batch and tracepoint_batch): applies the
   same sorted text_poke_array (1/5) and batch_owner design to inline
   static calls and tracepoints, cutting 16c bare-metal CAL IPIs on
   "echo 1/0 > /sys/kernel/tracing/events/enable" (2,698 events) from
   ~322k to ~2.35k (~137x fewer; 252/232 ms -> 49/62 ms idle), and on
   4-vCPU v7.4-rc6 --load (b0-dd-drm):

  Workload              Base (CAL / ms)  Batched (CAL / ms)  Wall   IPI
  ---------------------------------------------------------------------
  events/enable=1      29.2k / 317.5 ms   445 / 102.2 ms     3.1x 65.6x
  events/enable=0      29.3k / 238.6 ms   427 /  49.7 ms     4.8x 68.7x
  modprobe i915        22.1k /  1.61 s    585 /  1.03 s      1.6x 37.8x
  modprobe xe          14.1k /  1.30 s   1.1k /  0.92 s      1.4x 12.4x
  modprobe amdgpu +p   26.3k /  8.42 s   1.4k /  6.46 s      1.3x 19.5x

2. Direct API reuse: wraps existing multi-key callers in
   static_key_batch / static_key_batch_cpuslocked (netfilter hook
   tables, sched_ext, sched/topology, mm/vmscan, net rps/xps, resctrl);
   these only coalesce ~2-5 toggles per batch, so they yield small-N
   IPI/latency savings rather than 100x reductions.

Verification & Tooling Disclosure:

1. On v4 (v7.4-rc6): booted 8-vCPU virtme-ng on b0-dd-drm
   (CONFIG_PROVE_LOCKING=y, CONFIG_STATIC_KEYS_SELFTEST=y) and b0-ftrace
   (test_dynamic_debug classmap multi-token writes), plus bare-metal
   boot and A/B benchmarks on 16c Ryzen 9 6900HX and 24c Ryzen 9 3900X,
   with 0 lockdep, WARN, or dmesg errors. Prior v3 testing also covered
   10 Kconfig combinations incl. CONFIG_KASAN=y, !CONFIG_MODULES, and
   CONFIG_TEST_STATIC_KEYS=m.

2. Ran tools/testing/selftests/ftrace/ftracetest test.d/ftrace/ in
   8-vCPU virtme-ng on v4 (b0-ftrace): 25 passed, 0 failed, 0 skipped.

3. Peter Zijlstra suggested the batch_owner / static_key_batch guard
   design in 3/5. AI coding assistants (Gemini CLI / Antigravity /
   Claude) assisted with the commit split, the binary-search insertion
   sort in 1/5, queue-limit sync in 2/5, v4 cleanups, and virtme-ng
   verification; all code and commit messages were reviewed and tested
   by the author.

---
Changes in v4:

1. Rework 0/5 to lead with user-visible wall-clock timings and concrete
   workloads (Andrew Morton), including fresh v7.4-rc6 bare-metal 16c
   and 24c desktop measurements alongside contended VM timings. Also fix
   v3's 4-cycle table row (756 CAL / 419x exceeded the 256-entry batch
   theoretical ceiling due to a mismatched run; re-measured on v4 as
   1,417 CAL / 213x IPI, 3.9x wall time).

2. Drop batch_depth and recursive batching in 3/5 (Peter Zijlstra),
   keep static_key_*_cpuslocked() out-of-line with EXPORT_SYMBOL_GPL()
   and lockless fast paths preserved, and document the static_key_batch
   caller contract (Sashiko).

3. Drop kmalloc(PAGE_SIZE) and multi-query string formatting in 5/5:
   take ddebug_lock and static_key_batch directly in
   ddebug_apply_class_bitmap() around ddebug_exec_query(), and batch
   multi-token writes in param_set_dyndbg_classnames() (Sashiko).

4. Tighten 1/5..3/5 and 5/5 commit messages (Sashiko / author review).
- Link to v3: https://lore.kernel.org/r/20261204-jump-batch-261128-v3-0-2adda55a5d71@gmail.com

Changes in v3:

1. Address Steven Rostedt's review on 1/5 (keep tpl assignment after
   declarations and drop untouched signature line breaks) and rewrite
   series changelogs in plain prose with 1.-indexed spaced lists and no
   "What's Unchanged" sections.

2. Rework jump_label batching per Peter Zijlstra: drop the separate
   @apply plumbing patch (v2 3/7), static_key_{enable,disable}_queued(),
   and STATIC_KEY_TRANS_DISABLE (-2). Track batch_owner (with nesting
   for _cpuslocked() callers) under cpus_read_batch_lock and
   jump_label_batch_lock guards so static_key_{enable,disable,
   slow_inc,slow_dec}() calls coalesce inside guard(static_key_batch)(),
   flushing when revisiting an already-queued key or loading a module.

3. Serialize static_key_disable() on jump_label_mutex when observing -1
   instead of firing a false WARN_ON_ONCE() and returning early
   (Sashiko review on v2 4/7).

4. Fold v2 5/7 and 7/7 into one dyndbg patch (4/5) that hoists
   ddebug_lock and scoped_guard(static_key_batch) directly to
   ddebug_exec_queries(), avoiding temporary batching churn in
   ddebug_change().

5. Bail out on negative returns from ddebug_apply_class_bitmap() in
   param_set_dyndbg_classnames() and param_set_dyndbg_classes() without
   updating *dcp->bits or *dcp->lvl (Sashiko review on v2 6/7).
- Link to v2: https://lore.kernel.org/r/20261129-jump-batch-261128-v2-0-b1829d2429f0@gmail.com

Changes in v2:

1. CC x86, jump_label, ftrace, and dyndbg maintainers across the full
   series.

2. Split the combined v1 patch into single-purpose commits ordered
   x86 -> jump_label -> dyndbg, with mechanical @apply plumbing
   isolated in 3/7.

3. Drop all EXPORT_SYMBOL_GPL() exports on the queued static-key API
   (core-only).

4. Drop pr_debug() instrumentation from arch/x86/kernel/alternative.c.

5. Replace deferred sort() with binary-search insertion sort in
   smp_text_poke_batch_add() so vec[] stays sorted and duplicate-free
   at all times without touching smp_text_poke_batch_finish().

6. Propagate queue-full return from x86's
   arch_jump_label_transform_queue() so multi-site keys do not
   desynchronize the 256-site text_poke_array from the 256-key
   jump_label queue.
- Link to v1: https://lore.kernel.org/lkml/20260306015022.1940986-1-jim.cromie@gmail.com/

---
Jim Cromie (5):
      x86/alternatives: Keep text-poke batch sorted on insert
      x86/jump_label: Sync arch_jump_label_transform_queue() with batch limit
      jump_label: Add static_key_batch API
      dyndbg: Batch static branch updates across queries
      dyndbg: Batch classmap param bit-changes

 arch/x86/include/asm/text-patching.h |   1 +
 arch/x86/kernel/alternative.c        |  79 +++++++--
 arch/x86/kernel/jump_label.c         |   6 +-
 include/linux/jump_label.h           |  40 ++++-
 kernel/jump_label.c                  | 321 +++++++++++++++++++++++++++--------
 lib/dynamic_debug.c                  | 139 ++++++++++-----
 6 files changed, 450 insertions(+), 136 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261128-jump-batch-261128-1d89de6673f4

Best regards,
-- 
Jim Cromie <jim.cromie@gmail.com>


