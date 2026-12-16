Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797402338;
	b=EbM2629pT1rX4Ruzq0naclThbs9s47y8hmew3b7qrarElnZ0HWSHg7J9SFJMw6M0OSvW
	 s0svP0GrmJ1BwzqqV0i1/fGdhgfJ5lUSpY8jHaEflo6Mqv9xd126e9SBtLgmMb8J5lhfz
	 g3DVqSrrAU2QDaGGBt3f5yXrCBL5FYaCLcPIIvVAkHrSlFBw8m7R27k+u42da7tpziyWY
	 ZWoPwxXBZib7sc/5lbYzBx8FOautRxeklMqe3dI6htpT2umFP0hqXP8bRnAtzl7oSL6bS
	 h761QOzn4ZCCTRkVk9xmk0t7tkhNfv2K/x2CfkeOe5tioDZInIuwxlxDnIdDRvuiR9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797402338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=3wR0/oLt3GEaD3dqWebldovV8XEpw76KtaHYjTYOiZk=;
	b=Z+meER9WDwcgPAWofjHvsjOCvbgi74qk3o9haExYFEAEvSrkfLbqBpbLApXFd8rAqMPA
	 zh//yY0iTOIT9iuERHuLAY3qYRbEQesaSUeIBtVaa/UjH2ENyz0+0aM2SSkagzCHotfm8
	 y8KlqNY9vnsflcZV3BCaMZE/GkgS6yfpzCBu6rAmO4ElsfuLYd3+T2lnixEzK77v09iGa
	 to35IhBwB3DgmpgNutmTkeNkwKsRbSmCCOHpsNgEy0YX4AT7nDvOGISIpjyeuo3E9She8
	 m4UMFw6X8jVKRQJ8xvwv4cxSfqoDqxSxRI0UVPMYYfqlsCfoLmLwXNXOiVyNy7Zwkmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pYyemb4O;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37F60606A326
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37F60606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pYyemb4O
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5f81059so1439941c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:25:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797402337; x=1798007137; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3wR0/oLt3GEaD3dqWebldovV8XEpw76KtaHYjTYOiZk=;
        b=pYyemb4OeOD/u3cVrVnUTORGYBkJotNueXCYa3pD+0vs4iSFWUeua9iTZYKSoxUZbk
         P8FDRH4dYcNWRmVceoaCKdzf34d48Nia7pGmrSKMUeeaMJZ5msUPwBT0ybXN4vOn6yht
         9/nkpj0PiYi35k0mrSUrZOt00osqiazS5RXJY+E9/MbrXrOU5CeKg1YJjbk8NzgZF+vD
         Q0fkjkz5e4SGb1yXNoNjyG/2UjlnQlvphIc4i5LzWqnP6QvEGGNd4enGYpjIOr+00Q9B
         mT4Yz/rR1tO+oAivGiH3LE/6ObwD8P5CQxkxctmpPqeePrac3Awc9c9a/rwnDZ+feMQZ
         qibQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797402337; x=1798007137;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3wR0/oLt3GEaD3dqWebldovV8XEpw76KtaHYjTYOiZk=;
        b=mT62OZkmh4KDLp6AWVQ5wUpACA/D0/MELFMAVGpommRdUCckt/9q2gGrhM5AnSBJg3
         uAamufxKiJD7bXA7AcfmxRHm4yNwKbfDRFxBbgmv5bpnjLXQMRe9ABtkWcK45d69tfKu
         X3tqqIhRrm0RJ1RZUu04ZRiO9ZQdxguO0pF8n1jIbrvh29kBc6QRibkpP5FRxt84tMMt
         yrMSeB+7eL358dakjITSm6NpNw+4V7Uel6bGOUXS3vNjcpKfa3z2Z83jb9/2Sv70x6SY
         QZyCTtWOE2AgS2NkCGg9RcHOmAQry6toAbhw5skq8a0inafMau/lcGjgtEUiUf2wx93+
         SCaw==
X-Forwarded-Encrypted: i=1; AL+hErE+6dUpACQtC5RgLgEL3B/Wiyn2bScZ1VUhPT/yB1szFQe8gZWZ4e+icQESDavGa/TsXFg9hwkJWCQoIh0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfALtlZBt1Hh38ScJ5wc1gxZxxZujXCIU+zXUEm3XA43gb032I
	YxgOqGqUC9DFuyLYICwMSZ6x0WNQdgw3YwzFvAo1AHJYnzxH7E3UhnvWrHRKzvupsvdyy6Sv5Db
	u+/Yndz4b2Q==
X-Received: from dlbqd24.prod.google.com ([2002:a05:7023:b18:b0:1b6:1a01:22a6])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:221b:b0:1b5:43d8:b82a
 with SMTP id a92af1059eb24-1b85744d247mr1744687c88.9.1797402336927; Tue, 15
 Dec 2026 22:25:36 -0800 (PST)
Date: Tue, 15 Dec 2026 22:25:29 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216062531.488569-1-irogers@google.com>
Subject: [PATCH v2 0/2] perf/bpf: Fix BPF program inheritance and overflow races
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Song Liu <song@kernel.org>, linux-perf-users@vger.kernel.org, 
	bpf@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

This two-patch series fixes pre-existing races, cookie handling, and a
reference leak in how perf_event handles BPF programs attached to
non-tracing and tracing events:

1. perf_event_alloc() / inherit_event() / perf_event_set_bpf_handler() /
   perf_event_free_bpf_handler():
   - Skip inheriting parent_event->prog on tracing events (tracepoints,
     kprobes, uprobes), where copying event->prog without attaching to
     tp_event->prog_array caused child teardown to detach the parent's
     program.
   - Move non-tracing BPF inheritance out of perf_event_alloc() into
     inherit_event() under parent_event->child_mutex, and serialize live
     attach/detach in perf_event_set_bpf_handler() and
     perf_event_free_bpf_handler() with event->child_mutex (releasing
     child_mutex before calling bpf_prog_put()). Final teardown in
     _free_event() runs with refcount == 0 and uses an unlocked
     __perf_event_free_bpf_prog() helper so perf_mmap_close() ->
     put_event() -> _free_event() does not invert mmap_lock ->
     child_mutex.
   - Copy parent_event->bpf_cookie alongside parent_event->prog under
     parent_event->child_mutex so inherited child events consistently
     preserve the parent's BPF cookie for bpf_get_attach_cookie_pe().
   - Moving inheritance out of perf_event_alloc() into inherit_event()
     (after all fallible allocation, PMU context, and orphan checks
     succeed) eliminates the bpf_prog reference leak on
     perf_event_alloc() error paths.

2. __perf_event_overflow() / bpf_overflow_handler():
   - Avoid dereferencing event->prog->type outside an RCU read-side
     critical section in __perf_event_overflow().
   - Check prog->type == BPF_PROG_TYPE_PERF_EVENT under rcu_read_lock()
     using smp_load_acquire(), returning 1 if event->prog was
     concurrently cleared so samples are not dropped.

Changes in v2 (since v1: https://lore.kernel.org/r/20261201071653.827828-1-irogers@google.com):
- Rebased onto torvalds/master (v7.4-rc7+).
- Patch 1 (from Sashiko review feedback):
  - Dropped synchronous synchronize_rcu() in perf_event_free_bpf_handler()
    to avoid O(N) RCU grace-period stalls on task exit for programs with
    sleepable async callbacks (bpf_prog_put() already defers freeing
    behind RCU / RCU Tasks Trace, and RCU Tasks Trace grace periods
    imply classic RCU grace periods).
  - Replaced lockless RCU inheritance in perf_event_alloc() with
    child_mutex-serialized inheritance in inherit_event(), preventing
    torn (prog, bpf_cookie) reads when a parent event detaches and
    re-attaches a different BPF program while a descendant forks, and
    removing the perf_event_alloc() error-path leak without moving
    perf_event_free_bpf_prog() into __free_event().
  - Added an unlocked __perf_event_free_bpf_prog() path for final
    refcount == 0 teardown in _free_event() to avoid mmap_lock ->
    child_mutex lockdep inversion via perf_mmap_close().
- Patch 2: unchanged aside from rebase.

These issues were identified via code audit and Sashiko automated
review while developing perf/BPF changes; the fixes, regression tests,
and changelogs were drafted with an AI coding assistant.

Testing:
- Build-tested kernel/events/core.o (W=1 clean) on x86_64 across:
  - CONFIG_BPF_SYSCALL=y + CONFIG_EVENT_TRACING=y + CONFIG_BPF_EVENTS=y
    (with CONFIG_PROVE_LOCKING=y and CONFIG_PROVE_RCU=y),
  - CONFIG_BPF_SYSCALL=n,
  - CONFIG_BPF_SYSCALL=y + CONFIG_EVENT_TRACING=y + CONFIG_BPF_EVENTS=n,
  - CONFIG_BPF_SYSCALL=y + CONFIG_EVENT_TRACING=n.
- Runtime-tested in x86_64 QEMU/KVM with CONFIG_PROVE_LOCKING=y and
  CONFIG_PROVE_RCU=y using targeted C regression tests covering:
  (1) inherited tracepoint BPF program continuing to fire after an
      inherited child exits,
  (2) bpf_get_attach_cookie_pe() returning the parent's cookie on an
      inherited child event,
  (3) concurrent sampling overflow and bpf_perf_link_release() detach
      stress loops (40 iterations),
  (4) concurrent grandchild fork() racing with rapid detach/re-attach of
      two distinct (prog, bpf_cookie) pairs (zero mismatched pairs), and
  (5) perf_mmap_close() -> put_event() -> _free_event() teardown on a
      BPF-attached event under mmap_lock (zero lockdep/RCU splats).

Ian Rogers (2):
  perf/bpf: Fix BPF program inheritance races, cookie, and leak in
    perf_event_alloc()
  perf/bpf: Fix racy event->prog dereference in __perf_event_overflow()

 kernel/events/core.c | 116 ++++++++++++++++++++++++++++++++++++-------
 1 file changed, 98 insertions(+), 18 deletions(-)


base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

