Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797681950;
	b=StPnMsWNk+Y2C2bFr4NAPrYIKsJ/tGvIUnMKOfroht6HQwvspJdXH9yTXheh31CtdxRa
	 /JQSlk5ysGAcFdJW0AEvv8E0DJ9q1/c86GZyUI7Q7PMgz9pCA4llYEDI+LiD7el3c+m8b
	 TyUGiVWCR7KsanNlhwwjMNMmImC9hnW3PTQmZ2//v7VOMT6aILA9iLX1Ibi3kjdmntOHn
	 LIkDWofN8K5Qu7KcmAAEUPLpp5SWRTAAWTC7kwLIqXXjX/tZSfhYHazmTpx9Ovu/B38jK
	 kdqBNV9yVWOFy/67UNA2n5NJw37PTrYrKFDaJtCe9hcI4Br1nCE1xnvitS0a1vIhBgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797681950;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject;
	bh=zImLz+xXNuyG7FgwVqgu4evmH/wd73B5HOl2AOXtsQo=;
	b=sJXUQn61vYxwfFOxDk14WGCytwUmCzFqS6CHnvUUDd5gBGMSU6k5uo8llMJi4anqGJag
	 XegLNhkPB6F/tUH4lFbiCNwb+4kWMamvT2pjbBdj4rqQCbTNOj1wbQL7B88N2RBwp8NUq
	 JZPyZ0H/dp+Q6iy0fNpByWoOBbdD7A6pKaMQv2AhfNFwt09pbm2gXxvQnCn/VWq0UW6UF
	 3aykBGMPokvPqcl2zksOgdXlXYDPMuXCujIZrqkn83T+vjQV1wC830UQpZxjGWBeSEyqJ
	 kYRecIvqHLO7pCmY+6LCR4yZuFrVulLi5Y4y+vSc9oUF8mjTHvWTRJ30vLQOBfyW0xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KjcXe+Gi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16BA4606A336
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 12:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KjcXe+Gi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A21891F000D9;
	Sat, 19 Dec 2026 12:05:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797681949;
	bh=zImLz+xXNuyG7FgwVqgu4evmH/wd73B5HOl2AOXtsQo=;
	h=Date:From:To:Cc:Subject;
	b=KjcXe+GiEHqRXuAZhtAv3IYjo3aRxxaQWL8ft9b7/7Sy2JONt3hxaqoh2MBanW2d2
	 e1pZ99XmwpgQlbGnjar7LyrBu/wwk3RvGVWu1gY7xH6dIIuHaR2M0evFpO/9V44O0i
	 LGF8n09lwi17npmxoIYScN13rFEN+qsq95jti/64ZncXD5Bw8tL/IRIqf+lsxAE4ws
	 3ZGV1gIGPVknajkbpvwjyDgjGU1z8UoEOtxtz4V4W82MIR/QkWrag3GHLPEal/Wi7D
	 VKY8ee/MmssBU26L1OH98vHkf/K8EMtfEql6rj3z5li7gAQIlmNzKJ0YY0W5KM2Tts
	 GjQuJ8fMRMmBg==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xetC8-00000006MhG-3ERh;
	Sat, 19 Dec 2026 07:05:48 -0500
Message-ID: <20261219120524.122461600@kernel.org>
User-Agent: quilt/0.69
Date: Sat, 19 Dec 2026 07:05:24 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Mark Rutland <mark.rutland@arm.com>
Subject: [for-next][PATCH 00/16] tracing: Updates for v7.5
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

  git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git
trace/for-next

Head SHA1: 8adacc632295826572c52e8780d967ad38d6d93f


David Carlier (1):
      tracing: kdb: Do not truncate trace_flags in ftrace_dump_buf()

Dominik Maier (1):
      tracing: Bound synthetic event dynamic string and stack stores to reserved size

Florian Fainelli (1):
      tracing: Batch evaluation maps by trace system

Kyuwon Cho (1):
      tracing: Avoid overflow when parsing histogram map size

Liu Zhenlong (1):
      tracing/filter: Avoid redundant strlen() in pointer string filters

Masami Hiramatsu (1):
      selftests/ftrace: Support multiple error positions in ftrace_errlog_check()

Masami Hiramatsu (Google) (6):
      tracing: Clear RECORDED_CMD and RECORDED_TGID flags on register failure
      tracing: Publish trace_buffered_event with release barrier
      tracing: Roll back soft-mode refs on register failure
      tracing/trigger: Roll back trigger-mode refs on register failure
      tracing/hist: Do not call event_trigger_unregister() on hist_trigger_enable() failure
      tracing/eprobe: Handle trace_event_trigger_enable_disable() failure in enable_eprobe()

Song Liu (1):
      tracing: Make the tracing_gen_ctx helpers __always_inline

Steven Rostedt (2):
      tracing: Fix comment and code about the filter prog_entry protection
      tracing: Disable named histogram triggers

Zhouyi Zhou (1):
      tracing: Prevent Tasks RCU stalls during trace event updates

----
 Documentation/trace/boottime-trace.rst             |   3 -
 Documentation/trace/histogram.rst                  | 273 +--------------------
 include/linux/trace_events.h                       |   6 +-
 kernel/trace/trace.c                               |  26 +-
 kernel/trace/trace_boot.c                          |   5 -
 kernel/trace/trace_eprobe.c                        |  33 ++-
 kernel/trace/trace_events.c                        | 121 +++++----
 kernel/trace/trace_events_filter.c                 |  28 ++-
 kernel/trace/trace_events_hist.c                   |  44 ++--
 kernel/trace/trace_events_synth.c                  | 145 +++++++----
 kernel/trace/trace_events_trigger.c                |   4 +
 kernel/trace/trace_kdb.c                           |   2 +-
 kernel/trace/trace_synth.h                         |   1 +
 tools/bootconfig/scripts/bconf2ftrace.sh           |   3 -
 tools/testing/selftests/ftrace/test.d/functions    |  22 +-
 .../ftrace/test.d/trigger/trigger-multihist.tc     |  17 --
 16 files changed, 285 insertions(+), 448 deletions(-)
