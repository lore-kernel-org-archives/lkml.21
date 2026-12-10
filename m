Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926600;
	b=2ZPtNu+GgrJO7mhBi2p4eLfCnJ6t1gF4lJ/yK0CuAmKOxOBmVvpj677n4P0esH/GLcsL
	 bMiGs6XDZT6a3dDmfDvolqSJWzgfTVfdf3Ig02yFL+LqQp9armEf9VDNdWlsYc9S4gK+J
	 LCVitdI+n3ZPi9BmJTQjodY2g1DFZujurz7n+LabIS5hQ6EYYN+xIsWRw+0jJDPiqo2fu
	 ySIvcw8kVTtC5NCtQ2Qq7Chhy5L4OeL55miK3TVHTgW+Z4AXO2uKwTZKRlgtjSQ58rx53
	 NM7SmH8x9CPkEuy7+yxYkHxfP52bVCCtYtjL7Qhk95lANxY83yPV+mlGtPwsN51PTjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iawI+blgGyCXgah38V5i7pOl2UwwpRlNDBHDhFF7h5Y=;
	b=WtvTZq50Me5fhw9x+faut7AtPzV5Bq8GBeXMhkLu/0tvHCoIWqNz7fo4f+qLAZPnPTD8
	 4MWXbhS8teEBtcmnhRPPfiWZxng2RUr7zpcPdtdsmDYPOmZr96b9q+4h9Jg4T+FapxiZ6
	 7n3ViKEGNhxYLJwAp5K0ClzaZWDu/r+TT09RedOP+QWy+A0qPzmTRghP5c+Al9CQMtgdY
	 uPIOMRJ+s7iffU6wAKkj0PZ5FnSMEJbNKncy8RmFfkGIBm7jatBZNXoQKZybtPV0PCiHI
	 guYLztqP3c64LSSmyvPHIa0rsZHhnP6KtjPA+RkxZB3jtLafXwouQLxeqMABKBJyftQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NN6Z5roB;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38E21606A680
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38E21606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NN6Z5roB
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-89d6bd67045so730377b3a.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796926596; x=1797531396; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iawI+blgGyCXgah38V5i7pOl2UwwpRlNDBHDhFF7h5Y=;
        b=NN6Z5roB9lYN6IKaLZSdlQ4MHgNK+nyJYWtt/pONNrobrPbVlmDa3uKZ0Jij5J163s
         njzjKkdmAR3LOgtujcz/koApIJ8dSi6japRaPt0E3zf5RCzYQFpBKW8m/YBeTKMysvsk
         26/W7cV/LJAYclzq984h80CuzZNg3eYQqJdUYy8GhRciTf5g8N2Xb6s6htgQQ8U2ad8s
         /fbN406gQl8QFevnPepYYChJxHwlhfAKZxGiNYk4L7D1hCJqCeLchf6kV2X4UIwGzwht
         7dQ5XkYdRevsbvEwFUo9zhpyGAHFrvFqciYq9K3b6FJJUqAjdjAx62TkxTDLYN9g1UFX
         E0ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796926596; x=1797531396;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iawI+blgGyCXgah38V5i7pOl2UwwpRlNDBHDhFF7h5Y=;
        b=DwGA7Dk0Kz3tmxkuFAinIaaTmQFaPBSdDTLg+5T1B1qNwcXXI3PI8v10vharCUx4bV
         Lb48gTPluOYXKFpdkXKXeGKdw9wopUgBQTR5ojLr9wrvsyxsLWKKEXmJBVcLjxfa6ugD
         mXQK5rs0hX7qyuFBR4pPQqlC8n9B34P3aT/RHD4kQlbAbIybYOnXR8I9t8HS29zVi9Pd
         7xg9A18Ej/jh4ZJWsn0dy2tDKDZipp29s761XcF+VIr13yf03lIbfXLA+fb9XtJ0SAkU
         Hfy55JFNZHX8MmHnMxlWuxZ1Ui8eARrw/BOH6xX/AB+0mzRgSGROGvb0FWqBYxsKS7Fn
         L1nw==
X-Forwarded-Encrypted: i=1; AL+hErFkrQjNCuYmhi2C9vY82WlsNuSTM7dqDJPsbEef2KukomfZN+BUJGRFcQHYMDE+vlwdkrwixDMpZTWJd9k=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Hp9McP5374F/jln7niApmlGZv93EZL26X+fPOGjgwHUBB5uCL
	xlqFw3LKoJ50X/Ww0NjRRcSNM8JVFpipUWxzektz+vBANooJO6zo1qRK
X-Gm-Gg: AZFdTZegXyH6S/kJQTlzjX6Fny/Z7krDnx2+atL+PGcvLjj10ROZ6ysbgKWrNINOv8g
	CcgVSCHBkhRkMHI2n6OFGM1eMf9L8/S7Wkk12OZVCrmhEbVid3JtyfBko/OSaWSIWdpr2XOfvnQ
	A+JRmavSZ6bdrCzJB9HPYNO3GhwtZSN2tmcx7XhwanrAD7oy5yOV5am0eK3l1W1hhmDA5kZTiaf
	gmrx/p8cQt7ocANUY6nbs+GzMsm34nk8p+ECoXWPFDHVCqLsNzsUmOk+5Kc5pPFOmM44Lgqztnt
	4roYEk/k3eB0eYNB9GzGM4udWGmnr3ta/TUqWth9ISzTtGUdEgaY8UzSCD++tj5tDklFW2AxCY/
	knArumIl34GviG7Npq66wP2Nz0z9Bl7uqIIM5KWozPpjo5s7pXJK+nPzW6ml/wkxKgPiAUGYmca
	A4Ku+PU2d8E4MNuNXEeUl6Fm5ax+l8+cJGyYlbRJj4OVfsI+HbVdJo6774WbbaZSO1BHHH6+DuO
	eSYHEWQA57xbV4i9XQToA+vDPYBIWaUdLHjjnRjiKBlN5AuLpbK7PkPDfiPiJ9YcvNAyp/6g8JB
	JrQt9Zt5VgWkEIeWDytYSTfDBDkB7cnYo42Qb3mpfuKUdMJoBTcBAejthl3cZ9+MdjvrwqEWnYa
	22wM5YG+GVz7gkrtQDZ0KBdO+6te7FY7ABIUBWdP7iNPjB89+f5zhDUPHdAp5gl8ZIa/YvzuZjQ
	==
X-Received: by 2002:a05:6a00:349a:b0:8e0:bf84:7187 with SMTP id d2e1a72fcca58-8e66894c7camr2420567b3a.9.1796926596441;
        Thu, 10 Dec 2026 10:16:36 -0800 (PST)
Received: from NV-9MNJ414.tailae2068.ts.net (2001-b011-2019-b2f0-1113-6111-8582-7f9b.dynamic-ip6.hinet.net. [2001:b011:2019:b2f0:1113:6111:8582:7f9b])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc95fe64sm4357915b3a.51.2026.12.10.10.16.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:16:35 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	linux-trace-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yiwei Lin <s921975628@gmail.com>
Subject: [PATCH v2 0/3] tracing: Skip caller address lookups for untraced irq/preempt toggles
Date: Fri, 11 Dec 2026 02:16:22 +0800
Message-Id: <20261210181625.434538-1-s921975628@gmail.com>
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

The irq and preempt toggle hooks compute CALLER_ADDR1 / get_lock_parent_ip()
before the tracepoint or the irqsoff/preemptoff tracer can check whether it
is enabled. Where ftrace_return_address(n) is return_address(n) (arm64, arm,
riscv, s390, ...) that is a stack walk on every toggle, even with
current_tracer = nop.

On arm64 with FRAME_POINTER=y, IRQSOFF_TRACER=y and PREEMPT_TRACER=y
(tracer = nop), perf showed arch_stack_walk at 9-11% of cycles under
network and storage load, almost all from trace_hardirqs_on/off.

Patch 1 moves samples/bpf/lathist from kprobes on trace_preempt_on/off()
to the preemptirq tracepoints, since patches 2-3 skip those calls when
nothing consumes them.

Changes in v2:
- Fix issues from the Sashiko review: keep closing an open irqsoff/
  preemptoff section after the tracer stops, check the tracer type and
  each tracepoint direction, keep the lockdep rcu_is_watching() check.
- New patch 1 for samples/bpf/lathist.
- Link to v1: https://lore.kernel.org/lkml/20261210154505.50598-1-s921975628@gmail.com/

Yiwei Lin (3):
  samples/bpf: Attach lathist to the preemptirq tracepoints
  tracing: Skip CALLER_ADDR1 for untraced irq toggles
  tracing: Skip get_lock_parent_ip() for untraced preempt toggles

 include/linux/ftrace.h          |  8 +++--
 kernel/sched/core.c             |  8 +++--
 kernel/softirq.c                | 11 +++++--
 kernel/trace/trace.h            |  8 +++++
 kernel/trace/trace_irqsoff.c    | 36 ++++++++++++++++++-----
 kernel/trace/trace_preemptirq.c | 52 ++++++++++++++++++++++++++++-----
 samples/bpf/lathist_kern.c      |  8 ++---
 7 files changed, 105 insertions(+), 26 deletions(-)

-- 
2.34.1

