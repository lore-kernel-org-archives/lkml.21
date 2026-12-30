Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798607159;
	b=NZGDBUDCSOCvHwkMAy8jxQopaaouOLrQROq022XFF6HUZI/eA9xgWjHvps6uM1eEbX2o
	 EeA6+K1sUHk6hfCP9XpuLdo2DOdnJRCeVW9NleE/vMmVwcQNlc1CsyH/56EBrco0DqUOf
	 6078kzMHNvlLwtqCIcFcS3KEqv9UF6RdGaOW3YOsCbFmPT2RmUVQc7t4kR7dTeaDxyobU
	 H75qCqoKGWScIxd2mF8RwK0VQJhTZBx+CTwzt8uid11QoeNt3CNw/kBhsw1pMlwKLYzQB
	 MzzQtoLI+GILqMKsdaa/Wmi2FIlvRPbXpXPkJgpSCMuNVTeZhj1lgrQv4/go63we0qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798607159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uciU3dnqWmASmhxEILJDXCOY52hv2yqD9/1rbOIDSWY=;
	b=rgzjJHkIFmi1fB5b312jvq5dQhv3HBywSe/um/CsCgRvpSHp2qMnnJIShiedauXFmKiW
	 c+27iPqPWlDQ7W1qsN7D5orGkg1KzwDgfXZzOU9mD/7ZuydQ9SVboCIiiA/yglzcK5IjO
	 YiAAn06znodk8itTFLeP6DtqhJSDzt0+C7jFHcwR6V4QP45usewtSM6xKBLZzouB7JIgK
	 wiBksKHc9tNCYQJLJKrGOUwX2w1Sl3++/R1zWphbsMKh7JeB+/iJpkTcqCY0qqthpb8AE
	 j29R9c6UvlOaFDCrun+QIDLcxguJiGgj04ftj48gtgdkJ0oWH/ixIIRUFXsGiz9r+Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nLpp+V3C;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 207B5606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:05:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 207B5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nLpp+V3C
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3bbaf7b53d5so926640a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 21:05:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798607158; x=1799211958; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uciU3dnqWmASmhxEILJDXCOY52hv2yqD9/1rbOIDSWY=;
        b=nLpp+V3CVTSgU/lC73/5qDwzA/UvXpdmQwg5tRXMdr29EPdpp2eM0nUIYGAycrsj+w
         T3Unrc9gqrr2dr/4j36VWV3hA1Ut6+spjz/BJdPe2mthWQK14s+ihroDFk2kSzMTANof
         vID/5s4pcwo8OS7kVbfZogp3kwhZ2Pr1y3TVm9BnhCVGbCNGJiy0tXpMCCztrqoHR+nc
         WTrpR9bXFT/C/ccBW852xc4IOcRbxbE6adFMJAKV8qnX6Bd76xpd7bWX007jVCss5J09
         4oTmSTfs3seNE38xgdLDG+jFgC6HiilzZ/IKKT4uYnV9xdhydLZ+Xv3oEATdV0aMBDhP
         waXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798607158; x=1799211958;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uciU3dnqWmASmhxEILJDXCOY52hv2yqD9/1rbOIDSWY=;
        b=egyvFnUz0FxQ5UQSQnX4h5s9xgHtTkKWsiyZlJqOABuSPi9qZtfjCu/5rIN1KJCWEL
         uoy0QsUvqA7abxZGMsH50HDP+QS7q/HlWEgTFxrzDSfKWOIbuljGOE8WuDQUIQURuleZ
         FA6C9mWhEQTbf7TA5kmHebO5owaHPPDpmuA2d1yXTW4ujhmxOjIGatRhu/V0DHUJk7wG
         DMJ1VwlS7cpEnMhui6cF1MalAzXIuIjKu4vqTqI5pllFm8nAR83BYn0fC1+Id2YBQkRc
         5VO7rtUtOHvLUK2bBziipJYpHTtyZS/nuuu7JqJ7KRAWwp+H1wcNFf3zgIj6JHiZEkWu
         9yPg==
X-Forwarded-Encrypted: i=1; AL+hErHaWVmj04Viia3lKRbz2M3NeGnVgbJ3NWvz6H6KA9fegfAmWoSJNsdiGZ8Vx4Iv57mS64aX0/H3rhwDKyw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMOv3TcOVo1WbY004AFrzZBMMSwBMfYZw7xArEPcPrTjNrTy03
	F3VW/AFrmrYlMsh2Wz42TQS+GhkFY9iwwz9/4gMwXFU7GJVsAfh9hDiS
X-Gm-Gg: AZFdTZchlt0Z0ZxLlYxuRKuApknv/g7ph8PcaPWEGaXO59pCTsioQuQd3FW8dSjNwqf
	UezhbJp2UqAsXqwa8v03KAKRtlg7+FxKy8cF8iKtp3RIXZyxFiFOEV+t4gIqUVeXNYHYD4qMfXo
	mauSjvXGJIR1t/29019J++8W63jbVkeHLbubYV2DLt5b1ULBHTAX+2mUwDCcIAYIc5EnEtHAOta
	48ZJ0AYM7qH80gW7MoD2jl0adn57PTCeCryypJ9Dg5+fC1Zpbq0ZurDaS/s7cc+sn2MpkeLi1rN
	b58horY1Jam2Kj/CLbi0WT/HK7kMkkEXINeuIfy130+mjO7lV8R3BE0nSWcm7vO6dIFTaSvbJQK
	4h/JVBgiF0BzxT9UvsgXBdur7fJ6d8mdPHapeupys2iJf17jOIvJsjbPAolzzAkntdHrh66/NsE
	Z0I2K07w/0qK3mMOFWfX1TATodUsPIbYuRpuzCzzJx3IYxFQtTPMgfnSD3yt3hWUdz/+rBrGrN/
	5Wr66JTS7N+VVVK9l5eOQPpICmSUsdnkfQKN8pseEfxiaslr3QMieamPmZ0jOzkBeupbEGyRYey
	9jJtx4t9alwm8R7TC348REl7xrgIbteLDE3kF/lCSBPx7b+4QER7oq6UnjUNMHoVQG9ULV0=
X-Received: by 2002:a17:90b:3c0c:b0:3bb:97b9:981f with SMTP id 98e67ed59e1d1-3bbbbbd6535mr33968506a91.6.1798607158370;
        Tue, 29 Dec 2026 21:05:58 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4a09a5358sm2979925a12.6.2026.12.29.21.05.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:05:58 -0800 (PST)
From: Junzhe Yu <junzheyu1@gmail.com>
To: Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: linux-perf-users@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-kernel@vger.kernel.org
Subject: [BUG] perf trace-event: use-after-free on cached evsel->tp_format when trace_report() runs twice on one perf.data
Date: Wed, 30 Dec 2026 05:05:53 +0000
Message-ID: <20261230130553.215110049-1-junzheyu1@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Hello,

perf script can hit a heap use-after-free while decoding samples of a
perf.data file that carries its tracing data twice: once as the
HEADER_TRACING_DATA feature section and once as an inline
PERF_RECORD_HEADER_TRACING_DATA record (the file reader dispatches type
66 in file mode too).

Since 6c07d49ef3be ("perf trace-event: Avoid double free and leak in
trace_event__cleanup()/trace_event__init()"), trace_event__init()
unconditionally calls trace_event__cleanup() first, which tep_free()s a
handle that may still be referenced: after the feature section is
parsed, perf_session__read_header() caches each tracepoint evsel's
tp_format as a struct tep_event * owned by that handle
(evlist__prepare_tracepoint_events). The inline record re-enters
trace_report(), trace_event__init() frees the old handle, and the
second evlist__prepare_tracepoint_events() call returns early per evsel
("already prepared"), so the dangling pointers survive. Decoding the
next sample then reads the freed tep_event in
event_format__fprintf() -> tep_print_event(event->tep, ...).

Reproducer
==========

A small program writes a 4200-byte perf.data: one
PERF_TYPE_TRACEPOINT evsel (config 49), a HEADER_TRACING_DATA feature
section with a hand-written ftrace blob declaring sched:sched_switch
with ID 49, a PERF_RECORD_HEADER_TRACING_DATA record carrying the same
blob, and one PERF_RECORD_SAMPLE with raw data. perf script -i on an
ASan build of tools/perf from c44104f3642d (v7.4-rc3-803) reports:

  ERROR: AddressSanitizer: heap-use-after-free ... READ of size 8
    #0 event_format__fprintf util/trace-event-parse.c:49
    #1 process_event builtin-script.c:2695
    #2 process_sample_event builtin-script.c:2912
  freed by:
    tep_free <- trace_event__cleanup util/trace-event.c:71
            <- trace_event__init util/trace-event.c:28
            <- trace_report util/trace-event-read.c:441
            <- perf_event__process_tracing_data util/header.c:5999
  previously allocated by:
    tep_parse_event <- read_event_file <- trace_report
                    <- process_tracing_data util/header.c:3049
                    <- perf_session__read_header util/header.c:5499

Two related details that shaped the reproducer, in case they deserve
attention on their own: trace_data_size (trace-event-read.c) is a
static accumulator that trace_report() never resets, so a second call
in the same process reports double the bytes and fails the size check
in perf_event__process_tracing_data(); and the file-mode reader adds
the handler's return value to header.size when advancing, which
double-counts a tracing-data record's payload in a file.


trace_event__init() can simply reuse a live handle instead of tearing
it down; the pre-6c07d49ef3be code did that implicitly (and leaked).

With this guard the same file parses cleanly and the sample prints
normally; the handle is still released exactly once by
trace_event__exit() at the end of the command (that function comes from
"perf trace-event: Free the global trace_event when a command ends",
5a3d7afdfb6c, which does not guard trace_event__init() against a live
handle and so does not cover this case). On master ec4bfec84a86
(2026-12-29) tools/perf/util/trace-event.c is identical to the tested
commit; perf script there reads the cached format through the
evsel__tp_format() accessor instead of the evsel->tp_format field, with
the same lifetime.

I can send the reproducer (a generator for the perf.data and the ASan
log) if you want it.

Thanks,
Junzhe Yu
junzheyu1@gmail.com

Fixes: 6c07d49ef3be ("perf trace-event: Avoid double free and leak in
 trace_event__cleanup()/trace_event__init()")
---
 tools/perf/util/trace-event.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/tools/perf/util/trace-event.c b/tools/perf/util/trace-event.c
index 819542a..44779c0 100644
--- a/tools/perf/util/trace-event.c
+++ b/tools/perf/util/trace-event.c
@@ -25,6 +25,19 @@ int trace_event__init(struct trace_event *t)
 {
 	struct tep_handle *pevent;
 
+	/*
+	 * A handle may already be live here: a perf.data file can carry a
+	 * HEADER_TRACING_DATA feature section and an inline
+	 * PERF_RECORD_HEADER_TRACING_DATA record (or two such records), so
+	 * trace_report() can be entered more than once in a single run.
+	 * tep_event pointers from the existing handle are cached in
+	 * evsel->tp_format; tearing the handle down would turn them into
+	 * dangling pointers used later during sample decoding.  Reuse the
+	 * handle instead of freeing it and allocating a new one.
+	 */
+	if (t->pevent)
+		return 0;
+
 	trace_event__cleanup(t);
 
 	pevent = tep_alloc();
