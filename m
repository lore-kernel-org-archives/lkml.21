Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861081;
	b=NFHHhtTzYxR04DrvmXwS7p+zl9wFhuxbsCw7+ZfhczFna2xKi2oYWdrsmCU8q+eRCbr3
	 MzoGHY4Apbg2cvQ3e34FLciJzNwaFhgPgTzidMpsBW+0D5QbdZJqDJjooh0BRD1I7OuzC
	 u3vpVa9AitK7pOepupTlAnwchIfff1b2ooC44ZLOBR8umhkhd6WetA1kVkkdtdgXT/Gp0
	 OfIPzMeldi6DGyxH0W1kc3UfOfF6i8q5+B1VW2H7noE0zHAnLOYTeLjr04FtldXUghJ+o
	 zR4deaQL4GfvPioB2pA9k0g1rerT3eabTQXnlh9BdUKX9xckwIv/QSYMo4IhgaIJUOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FCc9GtN9JApPR6rxJNlLRLZkUhr34n8jzqvkLcIZWJQ=;
	b=IPABSpyS6yXvYSekOjyDK5XFwMopk9eAFwH9gwVlQQxknli9Z0KH6gkSR2+YM4LZZPJT
	 94LCG5uGVj4BTXp/OSrsvNAMl6GMxFkhpvylHFBYut3D1vmeLcKVZ58Jrr9+P2OxrUHVY
	 uXRBSnD+IUyD+af5fYrPI6Fjh3AKzn4bb2jIdOlXl9uKNjYlAu+gxZRBEQYB6z4IXfrl+
	 e+FKKMm2U8hYcE1Fd+Eafq2siU1sl2HEkSdrwGN8oajQmTis48OT+yCyZW+Zl1SyWWNO4
	 gpk7o5BeRH1YBRQMwkWuFTSfMpfF04WohGG32JDnkk+3TdQMZFC2bqeIwTZPQXz2CDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0kIc7bb1;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22167606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:51:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22167606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0kIc7bb1
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8b2382bf051so2023090b3a.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:51:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797861079; x=1798465879; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FCc9GtN9JApPR6rxJNlLRLZkUhr34n8jzqvkLcIZWJQ=;
        b=0kIc7bb13GlvsFMabp4GZINc8BBlBWvRj6hpZS2tGwc/cMej92SefVTFRk/mQhvFAw
         CxBRdV08NfioFdBPVjXiDqWUmEsqMXWS6e7K4Wv5uQHoAMBMU4UTj9Kmjt3aFoHa4r3S
         2SScE0WPzyWc06IvAmHujYkYClHb+17n4VDTI1ekUrLfO4rOdxH25kjIpspjdO+VfHcH
         4/geyXGM87YelIoJ9rTiMIN5YeO5a0g1tzhJx5IG3C0y+jJlPXLjdqqkG1qaQLwgpeNV
         T87W/HXO64HzvqYa1uG17N2PNLrz3mEv703uspmAPoiLWnDGGAnujnEdi15QRoXmG2Wz
         zMOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861079; x=1798465879;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FCc9GtN9JApPR6rxJNlLRLZkUhr34n8jzqvkLcIZWJQ=;
        b=Eqb8a8C9esUpFOX+51Fb6RmADiD/JZueMSVw6FKYZUV66pgB+Y56pZCYPBSO1B2nl0
         cA6IlZZKc3NlDMQYWeV/LHL3ZE91XShBVjB2zJNO+Tub5yY7Lr6/pwJIxAvvWeLH2xxZ
         ey/uy5H/+JZdpOTbrjGTyWMZyhRUYWGYEha2YM0GzAKChEqnnWyaHDyIkwTIPw0ywzDJ
         XQQRcorOUI5BwEVaFApcCWZz4j9rAU1/LEHZ0dZdJb9sOjve1gWMIt/agaMjJsOwkSSF
         FSC8szPisEDNUQBajIjGJJMU56VNFv4cm2tRriJZdy1fU3paKvPphMTePyCeUm1dWGdz
         +G4A==
X-Forwarded-Encrypted: i=1; AL+hErFMb5ml0CDQ9PnHZq5tLzmfudbCLgd1VBUSpY+FeWPF5MLilDTI/jOg8uFPgCEmS3Z8C3lzIAsTqPxbPFI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0Wn59oHcmZS51vh/+4+Cf/mIXZhkhC26ac4CvF45+xaRIQU6+
	3f7SAkE7p5m8gaaDaVh/qGAqRDn/IiTnmxmCdtcZgNUjpTSsVO5PcFbN
X-Gm-Gg: AZFdTZcXccTZeIKce9hdpRf08GeQbhX6+VNtLqWt8zsiMy82veW+DUzTZbdaRlw9xY9
	YxAwowJRSdiHAeZl7nhk8Sp4jq63LbxmVQ1jBsUrjoJ7zg9MJSU2q1tYFbMzKtEHNIseAFABYdT
	9sLk2AaCyMYK2G/Ov+ApTDBlhURhwPEwLHETa5NxFqJLqHQZSu56HQCbTW2jCN5w4Mp4xS6Q+jm
	1NLfLAki4N8zoJk7AXqlpJ3QeJYb+hkVFFjgME1wGwIYPNq1nu7QhwDy0HeSe5cSR83jKFesD6M
	VoPDZkEXh3kWcRgSmZXXmaU5IbpOjgZwGn98gaW0C84IHTLrC4vLIuBNzRzr+yz5TCdRowPMfak
	E8+IFKo2SYoWncJxzx7nIBduVnbuS/nZP9nvKZSodNnrFRK4zx/9lwLRxgtcNquLEuixPupKtEm
	VNwHad7AghtLOarzcJDY8RltMGqXklozdqFcur9v4ms9pDvHg4dgryS8hUtHPXINx1cl2sk60Ja
	ZCKv/HSOQZRj94QbBwGFQKTO/klMg3QQW3CyftMTFXQOHOwDrx637sWO9/Uxg3ujsudp/2EIDb9
	rMRc8RZoqeBALLhREUf5YDVcGSAU0s553jDxrUhT7y6kWHixQRwB2JHx2cV7G0QqveTfP6aKd6I
	RuU5AeoY7UKZzRs98axfkDwZyUBqfvbJQL/Nav+/Xo2C5/IvPq3bLfvPiDtt3d8a8Rc+y6Dwf4h
	+LLqdQOFOmiVn9r0u3yr3G4tHU/zTGBCKqmw==
X-Received: by 2002:a17:903:98f:b0:2f5:34d5:54f3 with SMTP id d9443c01a7336-2f590d44603mr60173135ad.16.1797861079456;
        Mon, 21 Dec 2026 05:51:19 -0800 (PST)
Received: from MSI ([182.253.151.235])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212449sm46403945ad.25.2026.12.21.05.51.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:51:19 -0800 (PST)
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
Subject: [RFC PATCH 1/2] perf/core: Require PTRACE_MODE_ATTACH for user stack and register sampling
Date: Mon, 21 Dec 2026 20:51:00 +0700
Message-ID: <20261221135102.1770-2-elvandlie@gmail.com>
X-Mailer: git-send-email 2.50.0.windows.1
In-Reply-To: <20261221135102.1770-1-elvandlie@gmail.com>
References: <20261221135102.1770-1-elvandlie@gmail.com>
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

When perf_event_open() targets another task without CAP_PERFMON,
perf_check_permission() checks PTRACE_MODE_READ_REALCREDS unless
attr->sigtrap is set. However, PERF_SAMPLE_STACK_USER copies up to
~64 KiB of the target's live user stack into the caller's ring buffer,
and PERF_SAMPLE_REGS_USER / PERF_SAMPLE_REGS_INTR expose its
general-purpose and SIMD registers. Because Yama only enforces
ptrace_scope on PTRACE_MODE_ATTACH (and SELinux, AppArmor, and Smack
likewise distinguish READ from ATTACH), an unprivileged same-UID
process under default kernel.perf_event_paranoid=2 and
kernel.yama.ptrace_scope=1 can bypass Yama and read a sibling
process's stack memory and registers even though ptrace(PTRACE_ATTACH),
/proc/<pid>/mem, and process_vm_readv() are blocked.

Upgrade ptrace_mode to PTRACE_MODE_ATTACH_REALCREDS in
perf_check_permission() when attr->sample_type includes
PERF_SAMPLE_STACK_USER, PERF_SAMPLE_REGS_USER, or
PERF_SAMPLE_REGS_INTR, and document this in
Documentation/admin-guide/perf-security.rst.

Self-profiling, descendants and PR_SET_PTRACER under ptrace_scope=1,
basic counter/IP profiling and frame-pointer callchains
(PERF_SAMPLE_CALLCHAIN), and CAP_PERFMON profilers (which already allow
CPU-wide sampling without CAP_SYS_PTRACE) continue to work unchanged.
Unprivileged DWARF unwinding (e.g. perf record --call-graph dwarf
-p <pid>) or register sampling on non-descendants under
yama.ptrace_scope >= 1 will now return -EACCES, matching gdb -p and
process_vm_readv(), and confined SELinux, AppArmor, or Smack domains
without CAP_PERFMON will be checked against attach permissions.

AI coding assistants (Antigravity, with Claude Opus review) assisted
with auditing perf_check_permission(), drafting this patch, and writing
this changelog.

Link: https://github.com/KSPP/linux/issues/117
Signed-off-by: Elvand Lie <elvandlie@gmail.com>
---
 Documentation/admin-guide/perf-security.rst |  8 ++++++++
 kernel/events/core.c                        | 12 ++++++++++++
 2 files changed, 20 insertions(+)

diff --git a/Documentation/admin-guide/perf-security.rst b/Documentation/admin-guide/perf-security.rst
index 34aa33432..f85a4c6cf 100644
--- a/Documentation/admin-guide/perf-security.rst
+++ b/Documentation/admin-guide/perf-security.rst
@@ -93,6 +93,14 @@ CAP_SYS_PTRACE capability is not required and CAP_PERFMON is enough to
 be provided for processes to make performance monitoring and observability
 operations.
 
+When targeting another task without CAP_PERFMON, events that sample its
+user-space stack or registers (``PERF_SAMPLE_STACK_USER``,
+``PERF_SAMPLE_REGS_USER``, ``PERF_SAMPLE_REGS_INTR``) require
+``PTRACE_MODE_ATTACH_REALCREDS``, allowing LSMs such as Yama to restrict
+cross-process memory and register inspection. Events with
+``perf_event_attr::sigtrap`` also require ``PTRACE_MODE_ATTACH_REALCREDS``
+unless both CAP_PERFMON and CAP_KILL are held.
+
 Other capabilities being granted to unprivileged processes can
 effectively enable capturing of additional data required for later
 performance analysis of monitored processes or a system. For example,
diff --git a/kernel/events/core.c b/kernel/events/core.c
index 466f76ba5..2a3874cae 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -14112,6 +14112,18 @@ perf_check_permission(struct perf_event_attr *attr, struct task_struct *task)
 		ptrace_mode = PTRACE_MODE_ATTACH_REALCREDS;
 	}
 
+	if (attr->sample_type & (PERF_SAMPLE_STACK_USER |
+				 PERF_SAMPLE_REGS_USER |
+				 PERF_SAMPLE_REGS_INTR)) {
+		/*
+		 * Sampling user stack memory or registers exposes target
+		 * process memory and execution state, matching interfaces
+		 * such as /proc/pid/mem and process_vm_readv() that require
+		 * PTRACE_MODE_ATTACH when CAP_PERFMON is not held.
+		 */
+		ptrace_mode = PTRACE_MODE_ATTACH_REALCREDS;
+	}
+
 	/*
 	 * Preserve ptrace permission check for backwards compatibility. The
 	 * ptrace check also includes checks that the current task and other
-- 
2.43.0

