Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701907;
	b=X4UxP2bZqsVyMSsgIJNz2JdMn7XqxBqkSXMzcGnRGljKTL7Lk45yHLPKLuGy9ExhRQd6
	 QrIomaSgA/7UrVHdnKVCogZdEoU9czfCvCVrazgkbOF7K/RUFlxfP3f21GuoTD7v3B2fM
	 353MhuHqmFo+Kts2mIrxVD7PYm1iPIMc8L2C7kOTqKHfbEm9zn31NIYqiMm/k5x80ZpHk
	 MiYDx85XsXmpKKlkgGQFRJlKQ2mdKyo/fJJ2CyVTG++5eaI25teoYyF8mlc1blXeviK68
	 J1HPvurpYxNBvosdDcrRlXaJT/QGh7cEZlUMJeMUnyd28nh6IMXGGgxHlJgsmzeInqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TD0rWMKthOsdB5jmJRf2Bs78Ltoq5OfJTJV1X9jU+U8=;
	b=ljO5liHDNO9HXr0N6OO/k5u/AH3PRBlms5ZBQHyaFC2wb/hgVpKZldNN3Pdxwr+rk0G3
	 brRa9iqJ4nB1LCpJ0boR1wbdQPb8SK2/jjh+2wCkY2KSaCiHduwV2tMYSD2iCb2kTCBzB
	 Blr0zLRN2ytDaXu2SUBblQ2+Uk8jC1tDz/my0pmeYR2JUYiQgkfI+UZUWiKAX2qOsRpOU
	 B/xh/6v+TnTuqsvYgJPyxpFx9/DCQChqJBI4MqVU7uHgcylRBF0tSNDgeebtggizCxCTA
	 4KP+YG95xZXjlJSg0+9bWoZUCANkN81zygr9iLayjPITMrPkcHAdXdwAg/GGCF3pbIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y1q1GZKC;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A9DB606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 03:51:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A9DB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y1q1GZKC
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f11330e550so2667135ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 19:51:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796701906; x=1797306706; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TD0rWMKthOsdB5jmJRf2Bs78Ltoq5OfJTJV1X9jU+U8=;
        b=Y1q1GZKC74wHPlyIAm7FAs4+OwHx/7ZGFIt4mH5ghgStVhM/rDLXDQ001lRk4T+fqg
         yiRHWjv/vnxL6lDFAebz2Fl67TwgugK1v1fs0bsdyff3YxiUauOR/t8sYwFq3QYjqIyS
         bZa6/Gs3MwwSTcQlGhVvO/GH1hxA1WWPeow/tlU6dDQLggatUTinV5ZHhDq2M5NzLAd4
         dtD4d9CbVrrJe8ArqSzFheJKRMvwQl37y3p29IkCC7eKu7vCR2CmLmysutHZlqbS4Ktb
         n6zwLvUc+IhlIbHkGorKPE9e3CgkE1xh7pK2UsgiwSwJFoC9Ui/KHt0yZMPdzd4eelON
         ATqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701906; x=1797306706;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TD0rWMKthOsdB5jmJRf2Bs78Ltoq5OfJTJV1X9jU+U8=;
        b=lzNbjPfLBT4EljUkwsk8ryeFge0gfXOXmnGJJlb+o42t3M87yZVIf5KceToaKC/i/c
         VsjrJDhC5QrI7Gl2DbpDsClY4oNFRf4AXiq48SNYV3vVFpQSWjHY29OomtiztzUHF6bv
         e3/QYsRRILFrtx/MZq4gzwFDTijLPFc+EKVHIg8wdTfeOO5cIHeKh9OyjxXWIk8YYe0Q
         uu17Rs/pduh43guIHAWcHTIJFKKYqBMUXUb4dawW8trBL58mJYSPcwTh4Z6r2nXGearb
         QuPM43YdU61z2wdvUPUGYGgi3dIiVAej7Oj3nzSmzel+9bPD5KLHIFI6sn7TjQ/LVvpV
         opdw==
X-Forwarded-Encrypted: i=1; AL+hErH6fa3iTQWdFDpbmVqBlRdz2C5uV2jg8xEihSTgHghOgy9ZsmfqRi14PY3dGx/YMEJqNFg/qYrQ8zvevnw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWBSdKvsh2fCP15gHQzjbqaYFJ+FExAaeM+oTuzh9v9tAiL8uK
	BzTl5F/nOpRAC22Kf1z9ahbk7uPRbpe50yGYBeN8oMvv91fHnoOeM+sP
X-Gm-Gg: AZFdTZfEzmb66dTZlpCbi6sswJ97owdj4KJjOyTrIrtyJYv4HCW2rglTS3KaCghWWu2
	hs1t5hisgIlYv7Gc8MuNgz/xa8DCVoVIoQth0gCpJY74Mx3LNvyIdMqbNjgYXzQPhAHO3Kf1yhI
	R7mtsFc0kuJgH/6ZDyvfh3m7UVTKZI1HBTuHvHOHrcGMN0GD+Eo51tqjEYms0zZz2l+EyAUD9oB
	sRZtLn/oOzYdYF78HIW3qCTrTS3gdMuXW2wTMavTCIeOxupDEUSZy2BWXryWDJmuIIrbL+A0ieD
	VUJklpE05+Py8r/j+e9C/3BgAiFhdy23BXjaB88/XSSSkykSV8Z8Lt8OH0aEy7rAM//A+tUkja2
	65rGYDINVADwn4n2M8zV6ry8yaxDjpjHTPUOynp8h4Zm19tcabyK7DTuKcI4TqT18sci1sM3Kub
	GivjcPQ6Dg9wxHb5LhVMv2v8ud18qJpI+8o3n+JOSO6RRvO93NDgZT4R4cOHjB2ldL049ppsW0e
	VCqXHZAOqwJEpkASctj1QDFl7AyU2C0UgODT4INakv5qw+50HqDfdOvcRPYcq7rxuREUCAV49eg
	tjL70WhMPZaeJJNX5atzcwy5zJB8EiGYp6mPwjOdV/jkUPyoNTLpbkI+VqoFkXeYwI/U4C4=
X-Received: by 2002:a17:902:ec92:b0:2f1:8f60:3b88 with SMTP id d9443c01a7336-2f1ba224ce7mr135785045ad.53.1796701906281;
        Mon, 07 Dec 2026 19:51:46 -0800 (PST)
Received: from lipengfei28-ThinkStation-P368.mioffice.cn ([2408:8607:1b00:8:9507:148b:5e4e:9e0c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784e065sm59246215ad.7.2026.12.07.19.51.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:51:45 -0800 (PST)
From: Li Pengfei <ljdlns1987@gmail.com>
X-Google-Original-From: Li Pengfei <lipengfei28@xiaomi.com>
To: rostedt@goodmis.org,
	mhiramat@kernel.org
Cc: mathieu.desnoyers@efficios.com,
	mark.rutland@arm.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	zhangbo56@xiaomi.com,
	Pengfei Li <lipengfei28@xiaomi.com>
Subject: [PATCH v9 0/5] tracing: Add stack trace deduplication for the ring buffer
Date: Tue,  8 Dec 2026 11:51:08 +0800
Message-Id: <20261208035113.853398-1-lipengfei28@xiaomi.com>
X-Mailer: git-send-email 2.34.1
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

From: Pengfei Li <lipengfei28@xiaomi.com>

Hi Steven, Masami,

With options/stackmap set, ftrace records a 64-bit cookie (map
generation << 32 | slot) instead of a full stack. A stack stored in the
map is kept once per generation and exported as text in stack_map, with
counters in stack_map_stat. A stack the map cannot store is recorded in
full as before; a stack recorded while RCU is not watching is discarded.
A cookie only resolves against stack_map records of the same generation.

Use case: long tracing on phones, e.g. slab allocations with stacks from
early boot on, where the ring buffer and the storage are small and the
buffer fills with the same stacks over and over. With
trace_options=stackmap, stacks are deduplicated from tracefs
initialization on.

Measured with v8 on QEMU arm64 (4 CPUs, buffer_size_kb=512 per CPU),
kmem_cache_alloc with options/stacktrace, the same fixed workload in
both runs (100 rounds of 500 open()/close() of /proc/self/stat). v9
does not change the recording path.

                  events retained   retained bytes/event
  stackmap off           4,867             107.4
  stackmap on           10,552              49.8

Bytes/event is the ring buffer data kept divided by the events kept, not
the size of one event. The gain depends on how often stacks repeat. This
measures retention only, not the CPU cost of the hash lookup; I only have
QEMU here, where timing numbers would not mean much.

This series is the core, the recording path, the statistics, the
documentation and a selftest. The binary export from v7, its parser and
the capacity boot parameter will follow as a separate series once the
core and the cookie format settle.

I used an LLM for a lot of this, the code and tests as well as the
comments and changelogs. The design is mine, and I went over every
change and the test results myself. The patches keep the Assisted-by
tag.

Design notes
============

- The hash table is modeled on tracing_map, the map behind hist
  triggers. The documentation lists where it differs: the slot index is
  the cookie, an insert that meets an unpublished element records the
  stack in full instead of spinning, and the map can be reset while
  tracing runs.
- The lookup hashes the stack and probes a shared table on every
  recorded stack. That cost is only paid with options/stackmap set.
- Reset and free wait for an RCU grace period under trace_types_lock.
  Both are control paths written from tracefs, not the recording path.
- Only the top level trace array is supported. A map per instance would
  multiply the memory, and boot-mapped instances could not resolve
  cookies against the running kernel's map.
- The capacity is fixed at 16384 stacks; stack_map_stat shows when that
  is too small. A boot parameter for the size comes with the follow-up.
- Turning the option off keeps the map, so the trace already in the
  buffer can still be resolved; writing "free" releases it. free waits
  until the stack_map files opened on the old map are closed, so a reader
  that started before it reads a complete map.
- The trace output prints the cookie, not the stack, including in
  ftrace_dump_on_oops.
- Elements have a fixed size, so an insert only takes one atomic index
  increment; a variable-size pool would need an allocator usable from
  NMI.

Changes since v8
================

- Fix the build with GCC < 10: trace.c used rcu_dereference_sched() on
  tr->stackmap, whose type is only complete in trace_stackmap.c.
  ftrace_stackmap_get_cookie() now takes the trace_array and reads the
  map itself (kernel test robot).
- Count a fallback when a stack meets a slot that was claimed but got no
  element because the pool ran out (sashiko).
- selftest: clear the trace while the writer is stopped and tracing is
  off, so the last reset round cannot drop the cookies the later checks
  look for (sashiko).
- Rebased onto current mainline.

v8: https://lore.kernel.org/linux-trace-kernel/20261107055139.3138633-1-lipengfei28@xiaomi.com/

Known limitations
=================

- Top level trace array only.
- Fixed capacity of 16384 stacks, about 8.6 MiB on 64-bit while allocated.
- Kernel stacks only.

Testing
=======

- Each patch builds on x86_64, and on arm32 with and without
  CONFIG_FTRACE_STACKMAP. The series builds with GCC 8.5, 10.5 and 11.4.
- QEMU arm64, with and without KASAN and lockdep: the selftest in patch
  5, boot with trace_options=stackmap,stacktrace, and a 60 s stress run
  of tracing with resets, stack_map and stack_map_stat readers, and free
  with and without an open reader. No warnings.

Pengfei Li (5):
  tracing: Add lock-free stackmap for stack trace deduplication
  tracing: Use the stackmap from the ftrace stack recording path
  tracing: Add stackmap statistics interface
  Documentation: tracing: Document the ftrace stackmap
  selftests/ftrace: Add a stackmap basic functionality test

 Documentation/trace/ftrace-stackmap.rst       | 192 +++++++
 Documentation/trace/ftrace.rst                |   6 +
 Documentation/trace/index.rst                 |   1 +
 kernel/trace/Kconfig                          |  13 +
 kernel/trace/Makefile                         |   1 +
 kernel/trace/trace.c                          | 127 ++++-
 kernel/trace/trace.h                          |  15 +
 kernel/trace/trace_entries.h                  |  16 +
 kernel/trace/trace_functions_graph.c          |   1 +
 kernel/trace/trace_output.c                   |  24 +
 kernel/trace/trace_selftest.c                 |   1 +
 kernel/trace/trace_stackmap.c                 | 503 ++++++++++++++++++
 kernel/trace/trace_stackmap.h                 |  23 +
 .../ftrace/test.d/ftrace/stackmap-basic.tc    | 221 ++++++++
 14 files changed, 1141 insertions(+), 3 deletions(-)
 create mode 100644 Documentation/trace/ftrace-stackmap.rst
 create mode 100644 kernel/trace/trace_stackmap.c
 create mode 100644 kernel/trace/trace_stackmap.h
 create mode 100644 tools/testing/selftests/ftrace/test.d/ftrace/stackmap-basic.tc


base-commit: d14d00a5fea1ee2540be6a2238314b7ba1e41f86
-- 
2.34.1

