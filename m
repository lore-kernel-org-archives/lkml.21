Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797308279;
	b=yZ0j9CU7xm/Zbxxzl7E0jqsOoMm9q6B9baQekeimj29tv01XgZS537Vx+U86/YyOfW7D
	 0xw0VKfr7gXm70ILkVIhb8BJ2fGTkwIWuMlJc3fa28McYA6p6RuJMj/1VCr5VtF/M1AAU
	 5D3xkm50gCCiCINIpovRsF1U+sf6Slo1tN8LAGpXNQMeitoXIpJKk0n0/nSfQL+dYB+Kb
	 yKqLFpIP+eki6mKGSCCpzYa3S+PiuEy0jzs/yhHwmFdUJoNe2VT0pqWjJYd0uLd0PegZx
	 dr2N88JSaNjLvGuyHdPh5H0uGgynVQflp4rsq+fufKf7Z+HV3zxYHo24+80NeKWOFSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Es0M4X+2xb3IljhAXbH2gOdKhxc4XkmPsi2w1YZNIO8=;
	b=31jdvJJENI/Ele25WYywsEev5Gtp6umfTeR9it9+ZqjZqatT+yvUAiW4ifF2TLN9Il8k
	 L3dc17RL0VzznoxmCREeu5cw06eG7j/rHm2GHcMpJQ3xQFd4dFLGLttck+z0XhpuSVyBF
	 lwZaaq4jvWFjR09GKlNj0IS/2nTKUZxIICuXAdJLymOmVq1JLGIOST93EVSraNB2iR2Gl
	 zocR8BUpAvI3dB8kLEuvpRjBMliTWX4nXcPPDrHh3ujjFbM6LH7Wvjl3UdrxUEBStd7u9
	 Hzudo/k45p1ZvIt6cvW3GE+hKZ6Wb63wK04y6rI7QZvjrH9FphowvKcQEMiDxvsvSmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZcmRK3Rq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5360A606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5360A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZcmRK3Rq
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5ffcf160dso306265c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:17:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797308278; cv=none;
        d=google.com; s=arc-20260327;
        b=oShXxKkn6oaZE5yulWgPzOVDpFZguF5winko1xAL26JfUanrfi2ex6bacJGRBKzSOU
         ML0XRXhgLepQb3Fgvc4QHDqyhpag+QS7VdIsG63aoaqyU1V9Bw5NXfFP2osvfwXKzTF+
         HEgCldtK16Hsa0bw/TPJjb9eILdA9okF8M6J+g3tm4aNCHgA1macPYybcokU2QJKcVPp
         Bg7iOqSBiPg/xY28iPA1pZwiFDE7K2NC4R5VTQmiQmohbcD8iszmMINMKu+jwAgqPWef
         g4ODdsSnbIexB8Cw2S0hx6MbHzR8jCBbAS2B377VOMpG4Jss9RNjQUvXGO7mG+Cwqfdc
         DDTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=Es0M4X+2xb3IljhAXbH2gOdKhxc4XkmPsi2w1YZNIO8=;
        fh=p3IAIYIeaiMkY4CEVMF2eRuaoULLJVyZt97khqnNO5g=;
        b=a5AqzA1DpQxP5t1hUpRdwTbci8Ot+RtlMz2gmjH+O7YwoWhmenb5hUBL1W7Kwokaf9
         3iXknsm3fEG2Snx6mWlAec4X4eLi8a2ID9TiyfcjXDrKE4FwnGPteIrV6bzG+XmvtysZ
         JEzfZZ/rYOX8NmEHL9iIu4/8XsMtE1sQ76SdNp6CfSHY/YlYJ7dDVyRBalEpoZkK9mN3
         IoHdsZ/gHJMiPbZE9NcSLNitjhqCDyzEDD6xDUkkJz3mrQw6Y1iZc9lEWsWVn68Y22eA
         ukytcxnkeSbz3JYEzwZdpHuc/rhyVqnSp7bLMnoEuGFVSkZvARA98yKoI1ycbIZaR6Pt
         Cc9w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797308278; x=1797913078; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Es0M4X+2xb3IljhAXbH2gOdKhxc4XkmPsi2w1YZNIO8=;
        b=ZcmRK3Rqp3XRvzLtAj8bLNV9GgiL3gcIfusBkUtiQoc5uhjOm/GS2xV2p/Yl2LQcwt
         p32R2XLLAIB8lJGKKUElp71XPQgqWwJpqlbsMHuS0CScsZ8si+PhnTNPGL8gwH1dUhht
         lcIc8zL7g4fKGVxbJ1gHki1Xwdlwl2Ief2oGYErmM6x6G9G4QoNx0OUWdAbnv/cK4zlC
         xCrHjNSCxxxCCIBviK55FKlHScedt5n7Tuw9zKL3VXr0tK/8JHfCSaZv8pcorCM32zKv
         T0N20iOR9SNWDT1aUHngNMcSsTS6C859I01MEAMxHTmgx0ayGGqcBx5QUN0p0ngABmEm
         r1wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797308278; x=1797913078;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Es0M4X+2xb3IljhAXbH2gOdKhxc4XkmPsi2w1YZNIO8=;
        b=mbxATCes4UPyC/oa0dY7qX99cFWlVOJfpOZsCBOsZF+XWjhHetMxZ5a5i0sAqMT3Ka
         T71Hy8fzTMMRwyPJxrE98LHtGb7t1IDgXKpEgaAlx1D7bFYlGZnoUgKgm0oV54Jb68AX
         bTC8epbOWjvSxidLhsCcnmNVOi2YlMJjllB6lOt4lD+m9a1OX9hntwFohK0cMj16guvA
         tIt8MZn7aIPAtcNd3M2hXc0VM3nimSuSGXzrxO1ojQ9RKMZPbqwY0KaDgWSDQtUoMTM2
         GfD7JSNkHJbmFa2AmRSSNoYDWy8u5etRfL9spsmkPVJYpKWnVnELqXT5maPUPnckGQe8
         08/Q==
X-Forwarded-Encrypted: i=1; AL+hErGV0mc5Msub4amXsmWAA7oYapjlGTWE/6XllMAgJtyn057VEXspFN7lkZGYLYwYVn0GOdSsB+crjnjef3M=@vger.kernel.org
X-Gm-Message-State: APuU4Z/fxP7rdpchqC/qM/ZrjC4Xz4qEoxlPp+JDnGMB1p9nycXsWr0t
	TFEzW9qmERYh9gsZko5/9Ysnrc2f9Mmlv7jKvW9ALjIGkyYtw8Xfw0l4r13TCL5iPtGkoFZHPDI
	1HIB0TdXPrMC/bIBrVewq5pqK9owiCz906qcXAes=
X-Gm-Gg: AZFdTZeIgdHw2GiQYXKoPaAq/MOXvYg7hYljBweJwkYfb55cCOwUhlKog2MPO82+ogI
	UygfQfK5oB5NyLTPcTi/+8VGFKSoh23pxo2N8TBKRwMHo8Jy+BySGPkDh5fZU/tQJ6HcUpJAv9R
	UdAx2Un1dafCDNVVqSZe5rRxnqQ+MRdfsoCleQyVHlhvfqPFOj2lkTDCcYLrw+Q/eW98hfQf3jj
	cwIMItUdKuHgUqbnn8qUb/p4sUVjocGQGD6dw7JgzcQKxcPrT8wTRHnjEhvGlPhaItiQ4zFKATp
	IdsUKXSV6jyKOi7MOO0m5h6NjXj3qk85xu3li2B9k2bq/jCDRkepj78WDInpiiIVcTslcO4mpK2
	/vBLtpFNb7kaqXlQCek46WvUud88bjShreZiZacFYPdeY9GbaB59uiY3HcgA8RyTBzaR9Z5a+43
	YlY1qp
X-Received: by 2002:a05:701a:cc9c:10b0:1b5:8f84:57c1 with SMTP id
 a92af1059eb24-1b62532bdaamr6184022c88.21.1797308278435; Mon, 14 Dec 2026
 20:17:58 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 14 Dec 2026 20:17:57 -0800
From: Uphold Justice <justiceupholdyqm@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 20:17:57 -0800
X-Gm-Features: Aa3M54p8H1EbLFPxFIEixtMxGTZMhsEzdUiF0y2dmqyhteg0RaoJG5cHwSzm5xc
Message-ID: <CA+TLk-7HHEkMC1cb05PdU0cz+qaxKWZhk4WoNCgeCBFhHeiCzw@mail.gmail.com>
Subject: [PATCH] perf/core: drop oversized PERF_SAMPLE_RAW records
To: linux-perf-users@vger.kernel.org
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	linux-kernel@vger.kernel.org, bpf@vger.kernel.org, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Martin KaFai Lau <martin.lau@linux.dev>, 
	Yonghong Song <yonghong.song@linux.dev>
Content-Type: text/plain; charset="UTF-8"

perf_event_header.size is a 16-bit field, but the size of a
PERF_SAMPLE_RAW record is added to data->dyn_size without checking
that the total still fits.  perf_prepare_header() truncates the size
when it stores it in the header, while perf_output_sample() writes
the full raw payload into the ring buffer.  The record no longer
matches its header: the ring buffer is advanced by the truncated
size and userspace consumers parse the payload as subsequent bogus
records.

In-tree, the raw payload only gets arbitrarily large through the BPF
perf_event_output() helper.  Its size argument is bounded by the
verifier to the memory region it points at, but not by the perf
sample size, so a BPF program with a large map value can overflow the
16-bit size.

Reject raw records larger than PERF_MAX_TRACE_SIZE in the helper.
Tracepoint raw records already use that limit, and the remaining
sample fields are either bounded or clamped against the header size,
so the sample stays representable.

As a safety net for raw records saved by other paths, drop an
already-saved raw payload when the sample would overflow the 16-bit
size.  This has to happen before the stack and AUX sample sizes are
computed, since those are clamped against the current header size.
The record is emitted with an empty raw field.

Fixes: a43eec304259 ("bpf: introduce bpf_perf_event_output() helper")
Assisted-by: LLM
Signed-off-by: Hanyang Zhou <JusticeUphold@gmail.com>
---
The overflow was reproduced on 5.15.0-198 with a CAP_BPF/CAP_PERFMON
program; the affected code paths are unchanged in current tip.  This
patch is compile-tested on v7.3.9: kernel/events/core.o and
kernel/trace/bpf_trace.o build cleanly with it applied.

The helper size limit is a behaviour change: a raw record larger than
PERF_MAX_TRACE_SIZE now fails with -E2BIG.  This matches the limit
enforced by perf_trace_buf_alloc() for tracepoint raw data, and can
be changed to a dedicated PERF_MAX_RAW_SIZE if you prefer.

Hanyang Zhou
diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
--- a/include/linux/perf_event.h
+++ b/include/linux/perf_event.h
@@ -1421,6 +1421,20 @@
 	data->sample_flags |= PERF_SAMPLE_RAW;
 }

+static inline void perf_sample_clear_raw_data(struct perf_sample_data *data)
+{
+	struct perf_raw_record *raw = data->raw;
+	u64 size;
+
+	if (!raw)
+		return;
+
+	size = round_up((u64)raw->size + sizeof(u32), sizeof(u64));
+	data->dyn_size -= size;
+	data->dyn_size += sizeof(u64); /* empty raw record */
+	data->raw = NULL;
+}
+
 static inline bool has_branch_stack(struct perf_event *event)
 {
 	return event->attr.sample_type & PERF_SAMPLE_BRANCH_STACK;
diff --git a/kernel/events/core.c b/kernel/events/core.c
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -8839,6 +8839,20 @@
 	return size;
 }

+static __always_inline void
+perf_sample_check_size(struct perf_event *event, struct perf_sample_data *data)
+{
+	if (unlikely(perf_sample_data_size(data, event) > U16_MAX)) {
+		perf_sample_clear_raw_data(data);
+		/*
+		 * If this still overflows, some other sample type has
+		 * exceeded the remaining space; the stack and AUX limits
+		 * should have prevented that.
+		 */
+		WARN_ON_ONCE(perf_sample_data_size(data, event) > U16_MAX);
+	}
+}
+
 void perf_prepare_sample(struct perf_sample_data *data,
 			 struct perf_event *event,
 			 struct pt_regs *regs)
@@ -8862,6 +8876,7 @@
 	if (filtered_sample_type == 0) {
 		/* Make sure it has the correct data->type for output */
 		data->type = event->attr.sample_type;
+		perf_sample_check_size(event, data);
 		return;
 	}

@@ -8881,6 +8896,13 @@
 		data->sample_flags |= PERF_SAMPLE_RAW;
 	}

+	/*
+	 * A raw record saved by the PMU (or BPF) can be large enough to
+	 * overflow the 16-bit header::size.  Drop it before the stack and
+	 * AUX sizes are computed from the header size.
+	 */
+	perf_sample_check_size(event, data);
+
 	if (filtered_sample_type & PERF_SAMPLE_BRANCH_STACK) {
 		data->br_stack = NULL;
 		data->dyn_size += sizeof(u64);
diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -699,6 +699,9 @@
 	struct perf_sample_data *sd;
 	int nest_level, err;

+	if (unlikely(size > PERF_MAX_TRACE_SIZE))
+		return -E2BIG;
+
 	preempt_disable();
 	sds = this_cpu_ptr(&bpf_trace_sds);
 	nest_level = this_cpu_inc_return(bpf_trace_nest_level);
