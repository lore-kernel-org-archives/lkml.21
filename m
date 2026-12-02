Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225876;
	b=B7IrsKlDQRyCjECXdA2AriHJ0UWQkqGgwNSA0iJ6qUxEKsOPi5sSS1Sv8a1bsr3Ms0e4
	 dGvO/cWetMl9jX0Zu8sX/68iXhw6sLebPWApklJABD2sAChfJCmg5CSV8GidEE6JvGdWc
	 tW8Vm71bx9Puom9+CBAbNX+1xgVjG5V4nsuaK5He3RJ3LQ5XzHtpaYSa82l0hyfpZA+C3
	 BiUCY3VmFEL35QmbcAsi5BT+igAhZc6dkROtsjUgZJeJEgX9r4goue1vQed3KXknEX8HE
	 AB29GLTBJLxagNgGH8NSt1hF98nWN2NgxCr/XmWTHkKAjM6ZvcpbVkJOBFIKSvKJw5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225876;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OjnGr+FPjOegGS0Of241AUcrCbJOGaMjtGNrXKsk+Vk=;
	b=aOcRrrQyeLSGcYWQcfDdqboB6unRM4UNyIpADTq4ox7ptWlzGJ8xPzNzIs/w/r51h//3
	 3uqG69MxlZWeLTMncE04O4C5nYSIjEoi++zNdJcOwG+598lNNNE8aJecYWDCaF1va/FPY
	 tKfr95eCWS3Dlfso87nLAHUjh0lcELvd0mqIvmHj6BRK5qsNF93pzjdBV4vpuyJW6n1tl
	 X8Jic/Sz9xOrU/fulyRoKZb0a5baWQ7pXe4dFmUD/uE8dHBFTn4JD2Fgb3SGXUISXzQUE
	 OAIdc0G6IsnocOBcRsb7S0QzgH/jeh5WVSgk4eal4ECvwxc+ZyHwCaRr7qlXHVLXb2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="T/4JFh13";
	arc=none smtp.remote-ip=91.218.175.157
Received: from mta0.migadu.com (out-157.mta0.migadu.com [91.218.175.157])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC403606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:37:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC403606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=T/4JFh13
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=gZHzEJ0IQMThqW6Bx0DwhrUj62LwY8Frmm1+/SGEKmo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796225872; v=1; x=1796830672;
 b=T/4JFh13K9zUrryy/lp6xzis3JmdWilw2LplMomAlynlAC76rwTn+mchGofd9J8HySy4/B7S
 VKS7/EDxZZI3+WYRsaYxnfKQDVnHwu9VEJvRvrdY6mhy1jgDBXJRsKGuHIY6nNQykreqXTpWpFq
 d10XZXYz0jXWruAcgXyN8I9M=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 598d2ad82329b1fe;
	Wed, 02 Dec 2026 15:37:52 +0000
X-Mizu-Trace-ID: 598d2ad82329b1fe
X-Migadu-Flow: FLOW_OUT
From: Leon Hwang <leon.hwang@linux.dev>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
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
	John Fastabend <john.fastabend@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	KP Singh <kpsingh@kernel.org>,
	Matt Bobrowski <matt@bobrowski.net>,
	Shuah Khan <shuah@kernel.org>,
	Leon Hwang <leon.hwang@linux.dev>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next 0/4] bpf: Add log support for perf link_create
Date: Wed,  2 Dec 2026 23:37:35 +0800
Message-ID: <20261202153739.57959-1-leon.hwang@linux.dev>
X-Mailer: git-send-email 2.55.0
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

I'm planning to add syscall common attrs support for LINK_CREATE cmd.

This is the third series for the plan, that adds syscall common attrs
support for BPF_LINK_CREATE of perf_event, tracepoint, and kprobe progs.

Leon Hwang (4):
  bpf: Add log support for perf link_create
  bpf: Add log support for kprobe_multi link_create
  bpf: Add log support for uprobe_multi link_create
  selftests/bpf: Test perf event and multi-probe link creation logs

 include/linux/bpf_verifier.h                  |   7 +
 include/linux/trace_events.h                  |  21 ++-
 kernel/bpf/syscall.c                          |  24 ++-
 kernel/events/core.c                          |  79 ++++++---
 kernel/trace/bpf_trace.c                      | 158 ++++++++++++++----
 .../selftests/bpf/prog_tests/link_log.c       |  46 ++++-
 6 files changed, 249 insertions(+), 86 deletions(-)

--
2.55.0
