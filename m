Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109431;
	b=c+wpiEm4E7C6GAaSNwyaF5AMf15Jwsd2QO/Zt7kPjHpFRSuMy34Byvwyarn2XdHzP/gX
	 OVUmITPRIFTyfQqqB7nzxP7UkM+5+jDPL8mUtJcdU/Gn0iOBnp/CYzJCePVmtnQWf9v/s
	 1ykLbPcy1padfGoW+qLmpxZhtS6yx5aUve3XQldg9IVrGjffNt8K6ffyvjZ/HsVCVrY+V
	 sFcllT1KrI4RV6FLDcq16cw0DCZRFAK0sKCg1HdA9m62SF1+tEhP2s1xA8VEE3WAwomXZ
	 x2BNyfVno9kSlxEi2bfRH3SUeiXEVUkVleNzZHHJ00qwnm6PvNBvh+/+QLs5+ajZnCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=KXCTsRp7Z37OAv8qQjZfOyrXSd8eOs5tpuYp56Zo53k=;
	b=vpHmpqDoEsNIbBpYmbbYiQT7OMYBwukfvYCDK+RX8HeeqauG5dAX7x1wOgIF8Na04ITJ
	 bacXfjpYnJcIR93aXpYwAqcz+8uPB41eY0CT1T85MaRz9QpVN3+7+SRW3do5YneWUqI7L
	 Ej1Utkt757IvqN/ZshE801DncXh3MvsvO/UMeqbhr5pIo9AUiUe2ckU+mW5TgPX1J0yNv
	 uF1H7zlQMoS22sqQymJ0Hdk2RXOua1zarrxBb6aook1SW5xUL+va4Cl6Fdrp9kZuoSQrc
	 SiPAGnXOUvlN8pe7R/asjRQV4XCNZcJCrfQJaO70ZqRK9MGuD9HQzoMmd4vjkeHxg3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="F5Xz/Wz6";
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2095C606A6A6
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 07:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2095C606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F5Xz/Wz6
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3869accaac2so7371350eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 23:17:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796109421; x=1796714221; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KXCTsRp7Z37OAv8qQjZfOyrXSd8eOs5tpuYp56Zo53k=;
        b=F5Xz/Wz6xGdH9LyqnAqH/1Fjhfqw7kptMmUKcX1c+FY4/cYzHB7vgAQ+09bf7K2691
         lYn5ehgOFeFwQpIvcyHFwIDM4+W3x4ujau7Muxa+7wlmuTU3D2gzF8C3Vi/my5pldO/u
         UEkt99l4dh2Fk0teLysj2M67HfW1M34M5jizEEKgwdc7EAD6VXRrtRBx8F0vljjeLN1Y
         ki5KXrIxT5vtc/fmqkj77goYZEVI3YexwTz6GjgEbGAMr0RN5D6eAmyY5XDvC/oxxnql
         hBTYkOG+CqVV4iHKcLPAoYw8JyOg7dWCrpr6UiypswGcLNTuq8RQSIQsto2qyLF7BgvL
         ycqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796109421; x=1796714221;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KXCTsRp7Z37OAv8qQjZfOyrXSd8eOs5tpuYp56Zo53k=;
        b=JVKA0Xj5/ggQddWYGyyI18qPbFJi8UWU1t4lnhpeP8XXaxZH60b6PDjx3E+WUSxheD
         tWil735QqkNnMed1BVO3wT1hVz0YKXrIYw1bJjAO0t2Q2n8ABCtEa1luXBNz7WfCWYu9
         04QmLagMrpAh87xNNF74nuktKdPsWu87MVyaH4lCxc0tbR0j5QEsXgQ+U5qnh5AJBfF9
         OUUMxPKXn4f+SA25gfLRuWs3qo5QEvPhi96PCWWke3+CBvMXQPEFSP7Gd9ccOots6rCX
         x1RLvXFRf6KWM5tIg/ABb4bu9bnvKEaFwvA0p7JPSNmKbCXtvYGMLoXijKXp5HBHTeFP
         YrPA==
X-Forwarded-Encrypted: i=1; AL+hErHHg2/yvFnv31hWP4ZC/pnlJS+1cgMj8nNE5KoupFaFkP7PriN93WCXMfgIm0hZlVrDtsRINm20KTMHWn0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+qO1lnwe6/u3YxsRZMXbbYz26srVQAxjMvTcIUn8P5UfeULXbr
	PqTNrTFfzC62TCiTj6AL0cLJVCi/Xyu4LG3aWtn4012fKWPwcxS0VwedpoO2KGzt6wwQO13FvAY
	yd4Lp+fSYCg==
X-Received: from dlev19.prod.google.com ([2002:a05:701b:4653:b0:196:8199:c26c])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:51d4:b0:384:fef7:5876
 with SMTP id 5a478bee46e88-384fef75c78mr39799417eec.24.1796109420923; Mon, 30
 Nov 2026 23:17:00 -0800 (PST)
Date: Mon, 30 Nov 2026 23:16:51 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201071653.827828-1-irogers@google.com>
Subject: [PATCH v1 0/2] perf/bpf: Fix BPF program inheritance and overflow races
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>
Cc: Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, 
	linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

This two-patch series fixes pre-existing races, cookie handling, and a
reference leak in how perf_event handles BPF programs attached to
non-tracing and tracing events:

1. perf_event_alloc() / perf_event_set_bpf_handler() /
   perf_event_free_bpf_handler():
   - Skip inheriting parent_event->prog on tracing events (tracepoints,
     kprobes, uprobes), where copying event->prog without attaching to
     tp_event->prog_array caused child teardown to detach the parent's
     program.
   - Protect lockless inheritance of parent_event->prog with
     rcu_tasks_trace + rcu read locks, smp_load_acquire()/
     smp_store_release(), xchg(), synchronize_rcu() for sleepable
     programs, and bpf_prog_inc_not_zero().
   - Preserve parent_event->bpf_cookie across event inheritance.
   - Move perf_event_free_bpf_prog() into __free_event() so
     perf_event_alloc() error paths cannot leak the inherited bpf_prog
     reference.

2. __perf_event_overflow() / bpf_overflow_handler():
   - Avoid dereferencing event->prog->type outside an RCU read-side
     critical section in __perf_event_overflow().
   - Check prog->type == BPF_PROG_TYPE_PERF_EVENT under rcu_read_lock()
     using smp_load_acquire(), returning 1 if event->prog was
     concurrently cleared so samples are not dropped.

These issues were identified via code audit and Sashiko automated
review while developing perf/BPF changes; the fixes, regression tests,
and changelogs were drafted with an AI coding assistant.

Testing:
- Build-tested kernel/events/core.o across x86_64, arm64, riscv,
  loongarch, CONFIG_BPF_SYSCALL=n (W=1 clean), and
  CONFIG_BPF_SYSCALL=y + CONFIG_EVENT_TRACING=y + CONFIG_BPF_EVENTS=n.
- Runtime-tested in x86_64 QEMU/KVM with CONFIG_PROVE_LOCKING=y and
  CONFIG_PROVE_RCU=y using targeted C regression tests covering:
  (1) inherited tracepoint BPF program continuing to fire after an
      inherited child exits,
  (2) bpf_get_attach_cookie_pe() returning the parent's cookie on an
      inherited child event, and
  (3) concurrent sampling overflow and bpf_perf_link_release() detach
      stress loops (40 iterations, zero lockdep/RCU splats).

Both patches are based on torvalds/master (and apply cleanly to
tip/perf/urgent).

Ian Rogers (2):
  perf/bpf: Fix BPF program inheritance races, cookie, and leak in
    perf_event_alloc()
  perf/bpf: Fix racy event->prog dereference in __perf_event_overflow()

 kernel/events/core.c | 84 ++++++++++++++++++++++++++++++++++----------
 1 file changed, 65 insertions(+), 19 deletions(-)


base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
-- 
2.56.1.839.g22a8290db9-goog

