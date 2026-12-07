Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654218;
	b=cojeT5dlcAheNz3U6IwIlHy8UA6NgyHVk+s215/W8qJiMWNdqOiVvgfOMd3ZutFrFDEM
	 vRvxO5GEOfZ5PVatOSC5sBCYS7abrcvNEnMFgHXOK2ek26KVUaaiVaNpXxdLATyA0l/Lq
	 /pKTstGi+utZ8/BraUBhAMAYp89N+7al5/slGmD0rmQSLOTXEZwhbDMyfXlYavVuLhT0w
	 Q1R7pJH2zqa1PGBckyeSrw/LquMjzN0wo/cBwv7x8qW9chRX1ZfaTQnsGyJtTgFSF6M+9
	 xL57T4UqgX52UrcZwUNGTMB53f6cB11gKD681zdg9IvZcdKi/jsL2CiZV3YpffDQj1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654218;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=fcL4rdkt0Cbxhuo5iABgcszSHedBwl7F2jlNJcWvlIA=;
	b=uIOj9DulOdp0oeCSgi16enP/ocaFHpm3BgBHKWzqMxF97x1SuPxenm3dY9SdsxlFb56y
	 w/2cCjtADXfE8ZksKJvwM1tKwvHKE8LYKh15RE75iTjf0NxO0P5W18v95HGOYj4X3aEVD
	 rICwMY+2a3MjzKthOBHMvGcOSUf44jw96lv4ND9QSoKNjAZpHJT+u06a95BlWi0S47tLA
	 CGCXXQ62xdpR383wpFy9T+HZk3ppnvqKrNs9+pEvdoDw17YWeqGlpkpS9OJZf9WAfgXbT
	 Z/b9RCdcq8+oOvjcnvsG8b7QhFM+JiN3H1kTsltLCmpFd5CviEQMHr5uBM/0yMuTBpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tV+WzaDn;
	arc=none smtp.remote-ip=91.218.175.198
Received: from mta0.migadu.com (out-198.mta0.migadu.com [91.218.175.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E91E606A68B
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:36:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E91E606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tV+WzaDn
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=tU/sU0BSiXDoV/4utsrifERUntpSOJUzFmhcZO+ziKY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796654215; v=1; x=1797259015;
 b=tV+WzaDnab17ISpNSxchD33JDVPWkspwlWLw1L8zi9Ng9SfuemPKiT+e+WlW/NEH9UfA6fcL
 9axE3Bwj60xbbuJhVwhgbSx365P3aZ2N7w2ucko9Bn2F4kRfrrgDPl3IrF3ZzEfzDhcoIc75eCo
 5e1o0DRBSMUooCELNXBO7IDY=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a5df9f425b3a60e7;
	Mon, 07 Dec 2026 14:36:54 +0000
X-Mizu-Trace-ID: a5df9f425b3a60e7
X-Migadu-Flow: FLOW_OUT
From: Leon Hwang <leon.hwang@linux.dev>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	KP Singh <kpsingh@kernel.org>,
	Matt Bobrowski <matt@bobrowski.net>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Shuah Khan <shuah@kernel.org>,
	Leon Hwang <leon.hwang@linux.dev>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next v2 0/4] bpf: Add log support for perf link_create
Date: Mon,  7 Dec 2026 22:36:30 +0800
Message-ID: <20261207143634.40150-1-leon.hwang@linux.dev>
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

I'm planning to add syscall common attrs support for BPF_LINK_CREATE cmd.

This is the third series for the plan, that adds syscall common attrs
support for BPF_LINK_CREATE of perf_event, tracepoint, and kprobe progs.

Changes:
v1 -> v2:
* Update the selftest of perf_event link_create in patch 4.
* Drop the change in kernel/events/core.c in patch 1. (Alexei)
* v1: https://lore.kernel.org/bpf/20261202153739.57959-1-leon.hwang@linux.dev/

Leon Hwang (4):
  bpf: Log invalid flags and target fds for perf link_create
  bpf: Add log support for kprobe_multi link_create
  bpf: Add log support for uprobe_multi link_create
  selftests/bpf: Test perf event and multi-probe link creation logs

 include/linux/trace_events.h                  |  12 +-
 kernel/bpf/syscall.c                          |  22 ++-
 kernel/trace/bpf_trace.c                      | 143 +++++++++++++-----
 .../selftests/bpf/prog_tests/link_log.c       |  33 +++-
 4 files changed, 157 insertions(+), 53 deletions(-)

--
2.55.0
