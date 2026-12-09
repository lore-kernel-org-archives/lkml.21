Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821251;
	b=3V1NvRWxlx/xL4YLiJqTiJQGCDbjLzEiLZ7FRfnTNxFhJPU8l2Pc9hhlnulI6jhrEdt9
	 kdpedaoCZkdWexsd4GkTgS5YrwxP1qquXeu2jk1GyqECmfH6Wdph9aqPJcwyTt8/0hcIt
	 ryAY/Q6UaCfD+YxAIol4uZJuyJb11TsYkok9nfSRtug1SL6Agq9qa7+2lkOQelh52I1P5
	 G1mkEin2HrhOUdyZyFdZ0ALYotQmXSmVJznKh8usZ2pKkSzGgxUM12jQyPXiWapflQSq+
	 dUu13QCuHcDpMb/zcD91ER3HdYBca3bHHWK1qMCWnbLykHrHPx/LBRsrToyqvEIJ3RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XcoqG+VYQrKtm7SALqeYVCrAdMYHIO+46zaZQMn80gE=;
	b=4opp3MwnvMcyelza0cczQzexl+XsiVxRcUxhhVkF5PesAyAUeHnfB+mu7KOHUHjltnCd
	 1MeMRZVEM+LeEZASnWQUdszCoICF1TE0XmaTMZ1lmJ0o6FIabYi1IVoLrLypHwVExTemZ
	 ezPllicQbQ0rS2hom7yKYAGXcJ+/fiQ3HNNkjZhOuC8p4vgDkbH690cAwW0PXJWDijbA9
	 tG8+g8AMZs1elF7rZfuAqLaLjHG9YVz+IQ1KrvKjTyFeX7ly8y2slQ+0RLFad4vI2Rfdj
	 vwDZBLGxOu69g60Qj68FEaFtLr6UcU3Iw+HvM+7DojDHmIXF3L9kS2TDHqcJ9SuDMTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=exhOM1gK;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBF93606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBF93606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=exhOM1gK
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so7639225e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:00:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796821249; x=1797426049; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XcoqG+VYQrKtm7SALqeYVCrAdMYHIO+46zaZQMn80gE=;
        b=exhOM1gKmJcDxmisGCjcQcc1PXRaTb5dAE/U8EQ2Fv7wQxAeDdDnCwiJhOaT/nfXLP
         IvykNbqqa1Z6eHcGZfi83HZhbCpCxKAoKI+EaOG4zSsJkTtd6QVq/WoXgBHXTUqhATe2
         rsblLTHj3Rh3qyEPjaKdNC5+H06CaMgbkyuMBfkeNOz1zLA5/E5/IDhMcu6nvQdE9eRr
         bmtt8q8UNlk7NoxMI1DMa3EPtyNg/XuvzG/qsNqYWltbQ9MfD3gAFhgLXu5vtggNuMfh
         sw58XTufMMe2JzUp66uQUPOnsmyoiLPIZudmE8K7F/mwZzQhyKc47bDY/aSAKRS1oNNF
         Hefw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821249; x=1797426049;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XcoqG+VYQrKtm7SALqeYVCrAdMYHIO+46zaZQMn80gE=;
        b=m5S+JHjpQoAqsKUDe4tWxZxWbABGfRhEGOdzUZUOHKdaNtIE9R4YPZoTczK44YkNDX
         0dDbChD8+HR4JKOFxqGSfawspCgQPaA5PwjgcEXWAzaRBN3QzgP155vyKraHedwZOsPR
         RsKktUSv+lqTtDI+dZbIUhljixIkqqJuUW6aya9kbQA7T0qAYVhe6JhXPb+CrMvtV3fy
         Hy2e8t9ACDUJxu6Dm7Rr8Vrt1JGdJSyVZvjtsC3n/21sNl1D5YCtyIg+gOa0E1GGo3XM
         +L/FUC/EtiCQKua+xLJGOJVEUSIXLN52wGv6pJHQRokAGoh+gpUStjl/WCg5g/WlnHzV
         64lQ==
X-Forwarded-Encrypted: i=1; AL+hErFipqO1cl4xEzkpouv6aeGqqIzHtYXp8H/xYHUApR1S5KgPMyeyH8A8SK37IdYy7AzvazM+Zl5uJpu4We0=@vger.kernel.org
X-Gm-Message-State: APuU4Z//OA4C3NBBlE+UM2YydznBbMmO1UcIjCcvcCGwZxl7CBmhxH09
	hPK6rPPK/KddBZEw2tVNTyjo36qbD2mk/GcuIifSP5ifVFeG8dpYsXEP
X-Gm-Gg: AZFdTZd+d06409VuGNGEAemR+cy7YP1yhfWxt2Me3d9bndj40n4ujZNquxjGo5pQQi9
	IFRyKd3IfPZ1kn61Ez8whGBFjOWzLY4hCe8P1oEgc2bTxvQJZtg1v4hFHbTqbgwH3MHesSAbo23
	Yil/PY3Ntay8Eh56TNJolONZeSI3shW6+cOuar1vjXL/+ubP/CZV4Bi1wjE0fqLyhUWtn2wNDys
	rit8/ZFN7XEOf2awRf+1gIikZH2mKKj1zG4qE0VStgr+g2LyCBIEOgpPNcKkLzfv/imS8qHMIex
	7wGlUT5q0aEsSfdsBssAgpKDwSm6K+pJhHSQkH7GtEAy8gysE1i9cBdGdwV2fCwZqUCpDb1nHHd
	w6rAHKskjkYdqeiSwPfZmM15YjbRhxypLUz+Y7vHK9xtANmGGNJh+6/xXQ/4WG78P+S4te5nuKz
	u6gcP4tNSIVWGxNlQ31Sgp78PT10F7ANvZYFuCESUV5EFgif65QFuEW86hTbn3Tqh+Mze22b/Vf
	VqoK+Mav9tQKBY2cNsdyWKOrWHyn3X+03kX32bIO7vdehCzUalN8t6qdTMysyGHRPjQ1FWv4Lm1
	Ope3oqldcexLHVKhsPLi7LjDHv6GlsChj0zdDYMQv1npe6+rgRSeL+e/HHZM+Sd7bwgAeOOOoXW
	d
X-Received: by 2002:a05:600c:4e01:b0:4bc:866:305 with SMTP id 5b1f17b1804b1-4bc0ed2ef3dmr52285235e9.25.1796821248923;
        Wed, 09 Dec 2026 05:00:48 -0800 (PST)
Received: from andreayoga.wind3.hub ([31.189.39.21])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11da3e85sm49550125e9.9.2026.12.09.05.00.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:00:48 -0800 (PST)
From: Andrea Parri <parri.andrea@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	bpf@vger.kernel.org
Subject: [PATCH v2 0/2] tracepoint: Fix stale probe data in system call tracepoints
Date: Wed,  9 Dec 2026 14:00:26 +0100
Message-ID: <20261209130030.110787-1-parri.andrea@gmail.com>
X-Mailer: git-send-email 2.53.0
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

System call tracepoints protect their probes with RCU Tasks Trace
only, but switching a static call to a single probe waits only for RCU
and tracepoint_srcu readers.  A preempted reader can then call the new
probe with the old probe's data, and crash in ftrace_syscall_enter() or
bpf_trace_run2().

Patch 1 fixes this by switching the static call of a faultable
tracepoint to a single probe only after an RCU Tasks Trace grace
period, from a work item, and keeping it on __traceiter_*() until then.
Nothing waits for the grace period under tracepoints_mutex, so a probe
sleeping in a page fault only delays the switch.

Patch 2 drops the RCU and tracepoint_srcu snapshots and waits, which
faultable tracepoints no longer need.  Patch 1 alone fixes the bug, so
patch 2 can wait for the next merge window, or be squashed into patch 1
if that is preferred.

Tested as in v1 (see the v1 notes of patch 1), on v7.4-rc5 in x86-64
KVM guests.  Both race sequences oops in 3 of 3 runs without the
series, and in none with patch 1 alone or with both patches.  Once the
grace period has elapsed, a single probe is called directly, as without
the series, and getppid() with one perf probe takes within 1 ns of
v7.4-rc5.  ftracetest: 164 passed, 0 failed in all three cases.

Changes in v2:
- Keep the static call for a single probe, switching it after an RCU
  Tasks Trace grace period, instead of always using __traceiter_*()
  (Steven, Mathieu).
- Drop the comment and join the condition in tracepoint_update_call()
  (Steven).
- Patch 2 no longer changes tracepoint_update_call().

v1: https://lore.kernel.org/r/20261204153452.17096-1-parri.andrea@gmail.com

The bug was found with the help of an LLM, which was also used to write
both patches, their changelogs and the tests.

Andrea Parri (2):
  tracepoint: Defer static call switching for faultable tracepoints
  tracepoint: Skip grace period snapshots for faultable tracepoints

 kernel/tracepoint.c | 99 +++++++++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 88 insertions(+), 11 deletions(-)

-- 
2.53.0

