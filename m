Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926611;
	b=nnFGd47+7wXZVo4A3JsTOQ49E7VmWBrjSO7ATBF7rHOKTqTuOkh0sCDLr0eaWsywCZe9
	 qY8zUhDB2VZpW3juPRgn4lAHoXxwrRodMLotGe1vkLx1lHQQ/wLbDay375NgVOG7RrIHF
	 CAq3BjrSFTWpV4RGZ8FGKHKpj2ysluhkJKwCgabCMfHuYFErpDCMj2YWfS4O4HEXELfTs
	 kjGTA2p2hJnLYadGV1zTHOVU0SROXaVnzDC9XGdng8xaaCA/L+Ua8xCzVmBnMSUevSYip
	 PclCpkt9ZR7G1gYGon/nd3o9NtSWX8AhG9bKzHC49HzcHOSWwpjzF0x2MPVtSS84+eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HIJjUvpkpw/7uJLMeF3dUZuv+COMKL1e3bhHABuhokw=;
	b=kvocgYxdJ4Ci7n9q2/IukmySSV30PEUHMUA1xZTIq82v3CMvax0w0tCQDT2/1fFHumsQ
	 LQA8c9xylT0blPU7MIw4/j3JuCE/hqj7PlwSXTT4t70yQEdI4mDopsMOwn3FQjYX9wNM5
	 /1ljQB7i0lfI4lft6uXYHDhOUaBoTtnW0w1QMYd0soYGHyGvA3SQSlBI2y749EMF+Rt7b
	 L63mZfBTQkEaaEoLY9WQWEjtvPXjGHHInmJHncSMFatgsh3Jr2TdALyeqbETnI1j6sdW5
	 ui3xty6cvlPtwqVYCbUqpL4ywaODhytNscawPMhAAuc7MAvlkLsJRqSo0Er5IlJkJjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vZdE9TMp;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67750606A684
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:16:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67750606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vZdE9TMp
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e18dfa8957so2075390b3a.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:16:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796926604; x=1797531404; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HIJjUvpkpw/7uJLMeF3dUZuv+COMKL1e3bhHABuhokw=;
        b=vZdE9TMpInNg1r0zoq+rwEC90BO7pmeBfTWnPz2wc88paBEFD+DvZtJaz02P1Dame9
         rq18mvqJUcujPY4e3+2cCmg3oO/T1Z8Hz0qrQTFvXaadA/04U9y4bKowrsRJrRXnokGS
         FCT0YLjG4jQ6E0tzxYJAXFteBtcnXBuPdBegsek66zz5Jq4xCajpxY+ZHRHpmekTkiYU
         Y3o5i/FkZX+dQAsGoy1Gq7LDnQtyqQdZgcThE8JP3RTwX8JkVo5qj9LvSA6kBEOAkh2I
         QJ2CGUzDlz435h8/Q9N3PqeqIUfd0pfAqXf3WvagftHln+tnmGTrJK+lyOAD95IKryQB
         OOSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796926604; x=1797531404;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HIJjUvpkpw/7uJLMeF3dUZuv+COMKL1e3bhHABuhokw=;
        b=NE+lsJY+BlaqN5f3RH++ssPBMktgqe28q73BJs3WXgAox+VpZxCe2nSKH2RskQQ2AG
         sWiCXkPqVeTTj6AgDf4EASrlkBNL1mSkzx7csaRvm7RBGupB9XtnQIUs9G/rISWt6CGi
         tM8Q1n+x03effS/lAcWbtP8MLEj3huYV0E/znQjD41vYtfwFbBtSFTl2GHdvExUDqn8a
         0eKxp2hyFp1exkOHK8rUnYDjZfHpwse0VerANfDAmXKS5X1MZtUtgjvs3Zyrav/nMQW7
         hQoKcP+852OnUrVDPajQmg6eXMb5jdh229jgEVAWbyisfM1wc+DjOyGtacpjjijxFm2x
         q5zA==
X-Forwarded-Encrypted: i=1; AL+hErEu6mW4RpQA1P3HLwRHMvXUQ4biFZilpHvXYoNAmasbqcL42cWUd5negD/qcrO9rkbLicPcQhe/MqHp0Nc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdFapUHwIUSp/4CR9lAoFkdfghsi82QRwTCA4nYNXsKW1QijSA
	UVuPqV0IWP9zTSj4+9UxIzTYpArRTZsFFMT3BBvDx3UlMFi5Y/uaiaWB
X-Gm-Gg: AZFdTZcOFbyvlNrEjHKV1mYUEUigOjy7kfvH8JxaS9fUFMjg/ZufhThhZRuZ30fldl8
	+u/OnUSPrjOms86xA3ksCP5EDK8kwYHWoUdLM1KMShcuoTTWkCfbteXDo1xpIEvdFX1qeJPKaep
	JLuvvPZ5aewzeFTmrWQZDRcdjMMXp8iZsiM9qyvknJt4bmVwoqOEothZm6OkxOMLvmDt68+05we
	3w3nfS6Syy4mS0UeyLZhzvclnu1ONv3n2fmfPkbhy4GwvPMyi+QMji1bNo2A6JtsaCDGMbIWxUR
	Agnh4PhwWXQMC0FRFIx7WFun9C592qd5QntrpmCGaTkoqWf/KnmmlCMatk2Ki4gvpemzgBO/cKq
	FR9tBU6bbjEbjSu8vhfv4KE0OGXDqbafrWYaD9fDU/w9Wo+xNq3idcoZJniuE55ptGVqqFd3b4b
	l0J4QX2tFlnn4azN4om/B3PcBIMuIXg4cF8A7XCPLX+guoobKZANX38riOMOfQm2DWxotahBZpN
	cHqvttt6gz6qqt+Us2mdIqo/+epBuXqFD2KB96dhS9xxsM+MDC3J18RagZaqrXr2bSCuQ7FVLRl
	PzxfSF45VxW0/HJChKE494/mVqCy98KcvwiRh71xZr1I7Fva0QQThSFmCJVlQXVy/iDSP88ahX/
	E8p/mIM6FnboqhYxiNGmobw7IE3XCNonjUFL92N/ktXFQmVNOIjSx
X-Received: by 2002:a05:6a00:e8e:b0:8e1:21a1:75be with SMTP id d2e1a72fcca58-8e7c6112dd5mr380811b3a.46.1796926603636;
        Thu, 10 Dec 2026 10:16:43 -0800 (PST)
Received: from NV-9MNJ414.tailae2068.ts.net (2001-b011-2019-b2f0-1113-6111-8582-7f9b.dynamic-ip6.hinet.net. [2001:b011:2019:b2f0:1113:6111:8582:7f9b])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc95fe64sm4357915b3a.51.2026.12.10.10.16.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:16:43 -0800 (PST)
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
Subject: [PATCH v2 1/3] samples/bpf: Attach lathist to the preemptirq tracepoints
Date: Fri, 11 Dec 2026 02:16:23 +0800
Message-Id: <20261210181625.434538-2-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210181625.434538-1-s921975628@gmail.com>
References: <20261210181625.434538-1-s921975628@gmail.com>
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

lathist uses kprobes on trace_preempt_off() and trace_preempt_on(). A
following change skips those calls when no tracepoint or tracer needs
them, so the kprobes would stop firing.

Use the preempt_disable and preempt_enable tracepoints instead. They fire
from the same functions, and attaching to them keeps those calls enabled.

Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
 samples/bpf/lathist_kern.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/samples/bpf/lathist_kern.c b/samples/bpf/lathist_kern.c
index 4adfcbbe6ef4c..4c5f25e5a5bf3 100644
--- a/samples/bpf/lathist_kern.c
+++ b/samples/bpf/lathist_kern.c
@@ -25,8 +25,8 @@ struct {
 	__uint(max_entries, MAX_CPU);
 } my_map SEC(".maps");
 
-SEC("kprobe/trace_preempt_off")
-int bpf_prog1(struct pt_regs *ctx)
+SEC("tracepoint/preemptirq/preempt_disable")
+int bpf_prog1(void *ctx)
 {
 	int cpu = bpf_get_smp_processor_id();
 	u64 *ts = bpf_map_lookup_elem(&my_map, &cpu);
@@ -68,8 +68,8 @@ struct {
 	__uint(max_entries, MAX_CPU * MAX_ENTRIES);
 } my_lat SEC(".maps");
 
-SEC("kprobe/trace_preempt_on")
-int bpf_prog2(struct pt_regs *ctx)
+SEC("tracepoint/preemptirq/preempt_enable")
+int bpf_prog2(void *ctx)
 {
 	u64 *ts, cur_ts, delta;
 	int key, cpu;
-- 
2.34.1

