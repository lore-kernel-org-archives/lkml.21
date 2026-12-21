Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861074;
	b=zdLE8k97w93s45EuOK6qMdx9Vc/v2MH+p7gxTBIh25C2nKtrenkNxbxvf5UcenwpGC72
	 eZcmM/sn5xe9FdIKoc62it9bWupFW1Z/1j9XfHTT/p0/KRHdYXC1nH8HMlKBBnfJL1Qmm
	 t53vNWzpi5HE9LM12j8KssSDB8xNcq5NVLSQ2OyS5U7/7lO8oDx25nUYj3+laCqKM52qN
	 ZJD4yOet1xIKdX6OhyrApCJF7e9I+ImIQgR+oKu2+gqGkId6v+NevUTM9LyMkZSTHGkXz
	 k0sBaRD1rHMqL4hViSP8+hOkAnFAL3z3kvV/d+X61IyyLjGV0aADm9w/AwOdJkkf0iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4e3Gx3yZzqOcZNoDLlNZmtgmJel5Ao0V3kBqXk52TPA=;
	b=SQ9Li3gT5iPsJ82tmd1P6hmhp1FQ/CAeG/IplGp+MA0y81QHO0Ptt3jxKXxyaNVfmrHw
	 6BzBUnL+q3QIhASgREueF2+Z5QNWNdfi55EksxnAta5wzbIeaFmxzSsIE0A+c2ZEGPPd4
	 w2yoYSZ4B4BYTfSUglTvCXm9PnoAZWJyPj6YIWaN0tfnMjQS2iNyt/0S3vluXPcEm9yor
	 JLpD7HFVxxragJlPtrmcCWMDbmUihoLJXHMUm+oC3TLAC6ozuPzC8Nn6NDxtesT48sqP0
	 OjCUgtJ46Cpl6cf8UIA5iKAKiZaXvnzYUUE7HKTw4nhbiUnnUJagY8DRRNbXm1pbUTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xp06NSQk;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1E29606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:51:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1E29606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xp06NSQk
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f715bcb8fcso8132335ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:51:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797861073; x=1798465873; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4e3Gx3yZzqOcZNoDLlNZmtgmJel5Ao0V3kBqXk52TPA=;
        b=xp06NSQkODmKczYWue9+54ceSPIRCUa+Dd89V+HQqr/2ljlANPDjYBDYKYQ0q7vUUc
         klKOzRGUuqjA7Cs0ngtW1I8VFoWw9mJxsRXHHD4xZ40KvSe7sgjicWQ/PQZYjwn0Vd0f
         iyusk2afvxkgcu4dZsBcGzUlVGjwPO3j8OFazLf51UWzjauJBIXA/ACJU+JMucVya8d8
         iHJ3dcABPupdWWfj1RG8pLMkOh+UMWgTvqsmXclbQcn/LV735zfgHgZEkqmHN5dkjlW+
         njkwr0NZ5C5N/AIkqa99K2jR6kQ+6se09YE4nfGWzk9vs9cqwEhwWDLa+GsT/yx7fzIK
         UGqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861073; x=1798465873;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4e3Gx3yZzqOcZNoDLlNZmtgmJel5Ao0V3kBqXk52TPA=;
        b=LOPuu5B52aYaRSIkcLqmNnmONP/Fiupsa4HAwRhe6vVMwRfCTbcCljMd/YGTkwmaQ+
         QRRxSKmJGGLRsrNa2dyMQhBoJMvk6I7PgTLY6DG0XnIMsZwFU3Ta1E3Ikibf1iWaQyLj
         0X75PaJcclMTrG26Xi2f5R7qopjLXaXcns8e9MgG29xRsdvdFxRiq5mAhdkukLlojli5
         V0auEWA1JmDO0Go5jlCt4gFPsdH2AVAjpZiHlfQ4CxkGj0HmP2QCSDSgSg/EFOPRijmh
         8tSlM7dFRcR2zCrXekJBzT9RO5brFfXiie71Ykvf5awls+Kjm9owRCrOQk2lpja0LBU4
         X0dw==
X-Forwarded-Encrypted: i=1; AL+hErHsJCRmYR40FhbHs8f/KxjADzheV6GNO6SWOiqu7FhvDpzHrTezWyLOwMT2wJsz1gIeV9MCmq9TpvhFWp0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWYGFry+1W2hkvmcP8Ae2xO8HxP58lH7OxFu62fWdZMyl8cjq1
	ZBfw/V/nIuLgYcAosi1q7B/jnISJRyfK6v4TgZoGBtFDMPbBEVFWCt1W
X-Gm-Gg: AZFdTZcZIkFKSeyO2mNUJxqMDCkCbd3l775jz1OdhOrWwrWd/X2RifVKj3NTWfGmt04
	Y8MByx4nhJxON/vQT/UVrhINPXBCdwCcjcUMaunlNu18SkwBuo5gNrNNW+899CXMRbL4CjoKhHt
	7Fp+SFU3cm3Obo4bauFw3luvyWFN7ymrOHE+luCj76EIlcgU75hWXV2GRbRsAjocRYqR2RdHOMU
	MlJdDSRwGyupxiF0wSpAQLgqXZQABcOSM0qjRE2YTFgIFrL4eJ/f37/+5qzOgumx7t1WjoCezA2
	zYV+vfhiDpeZX2zyDH5iCT1UcFVGtbdNGxSHFxYBaXbv3QJZw9zhFjj7iYU9A7L0f1GQE42cYqc
	HPyZ362KhtE77WE51mJtJI1TZTvi2XnjoceGfsYgmWwkiUjo4U/3XkVidx7AvRu7Wzk35rjlb+Q
	EleKS0RM/Sb7cOlpqKhnZPKdhlL9j5xwgoUdbUGTWbjosfuvpejc+Y3bwOiQ0tDtgw1qoPAam8a
	lvn0tJSCbPZEna+JTB6WeX2cGGJXp9T3dghP2y6JViHcaUuk6zShnOBaQIODIEtwT6S1SJcaCoq
	XvVzdWkND5WMORW7XkeOyeT4Rd+lV6Fm8Pzt+Hgif9aFm7eNOMMDzcOgXbxS7yLGhqkQ4M/Wr33
	nUmoXcQSgZXcvZvGHSuntTS+AFz+Rjdtdn5ifHDctEIN8INvoEPw4GaSCZjXUl5/cowRzd6RrOP
	5tp7Aq5+uyN2VCG2h+2QwXp9qYdDgbT4J/Dg==
X-Received: by 2002:a17:903:3888:b0:2ed:e35b:7ef with SMTP id d9443c01a7336-2f58ccae237mr57647955ad.29.1797861073153;
        Mon, 21 Dec 2026 05:51:13 -0800 (PST)
Received: from MSI ([182.253.151.235])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212449sm46403945ad.25.2026.12.21.05.51.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:51:12 -0800 (PST)
From: Elvand Lie <elvandlie@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Paul Moore <paul@paul-moore.com>
Cc: Jann Horn <jannh@google.com>,
	Marco Elver <elver@google.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-perf-users@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Elvand Lie <elvandlie@gmail.com>
Subject: [RFC PATCH 0/2] perf/core: Require PTRACE_MODE_ATTACH for stack/regs sampling
Date: Mon, 21 Dec 2026 20:50:59 +0700
Message-ID: <20261221135102.1770-1-elvandlie@gmail.com>
X-Mailer: git-send-email 2.50.0.windows.1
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

While auditing perf_event_open() against Yama, I found that under default kernel.perf_event_paranoid=2 and kernel.yama.ptrace_scope=1, an unprivileged same-UID process blocked from ptrace, /proc/<pid>/mem, and process_vm_readv() can still dump up to ~64 KiB of a sibling process's live user stack and its CPU/SIMD registers via PERF_SAMPLE_STACK_USER, PERF_SAMPLE_REGS_USER, or PERF_SAMPLE_REGS_INTR. This happens because perf_check_permission() only checks PTRACE_MODE_READ_REALCREDS unless attr->sigtrap is set (commit 9d7a6c95f62b), and Yama only restricts PTRACE_MODE_ATTACH.

I noticed this gap was already raised in KSPP/linux#117 and mentioned by Jann Horn on-list in January 2025 without a patch proposed yet, so I put together a small RFC fix and kselftest. Patch 1 upgrades perf_check_permission() to PTRACE_MODE_ATTACH_REALCREDS for those three sample types (and updates perf-security.rst), while leaving self-profiling, descendants, PR_SET_PTRACER, basic/callchain profiling, and CAP_PERFMON unchanged; patch 2 adds a kselftest covering Yama scopes 0-2 and CAP_PERFMON.

I am sending this as an RFC without a Fixes: tag because unprivileged DWARF unwinding (such as perf record --call-graph dwarf -p <pid>) and register sampling on non-descendants under yama.ptrace_scope >= 1 will now return -EACCES, and confined SELinux/AppArmor/Smack domains without CAP_PERFMON will need attach permission. Happy to rework it based on your feedback, for instance adding a tools/perf error hint for yama.ptrace_scope or gating it differently if you prefer.

Tested on x86_64 (commit 64d0b2eb8742) in QEMU/KVM with GCC 12.2 (W=1 clean, checkpatch --strict clean): in a local reproducer, unpatched leaks the sibling stack canary, and the new kselftest fails 2/6 across 3/3 runs; patched returns -EACCES and passes 6/6 across 3/3 runs (non-x86, Clang, runtime MAC policies, and the full userspace perf suite were not tested). Per Documentation/process/generated-content.rst, AI coding assistants (Antigravity, with Claude Opus review) assisted with auditing perf_check_permission(), drafting the patches and test, and running the QEMU tests.

Link: https://github.com/KSPP/linux/issues/117

Thanks,
Elvand Lie

Elvand Lie (2):
  perf/core: Require PTRACE_MODE_ATTACH for user stack and register
    sampling
  selftests/perf_events: Add ptrace access test for stack/regs sampling

 Documentation/admin-guide/perf-security.rst   |   8 +
 kernel/events/core.c                          |  12 +
 .../testing/selftests/perf_events/.gitignore  |   1 +
 tools/testing/selftests/perf_events/Makefile  |   2 +-
 .../selftests/perf_events/ptrace_access.c     | 509 ++++++++++++++++++
 5 files changed, 531 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/perf_events/ptrace_access.c


base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

