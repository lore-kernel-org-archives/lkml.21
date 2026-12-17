Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527486;
	b=yDU5dCKRgeTdn7rC2Wy9GbHv0YAmEQpt/fecrSiRDkjXKE6Q9/GK10s2JMl60zAroDmq
	 O2K/i00xBlPwewdcs5JReuRvQATZSs3aYJJ3oPU72Pajo1yHnLgNFzMKZ5b07wlpHZbF0
	 I1gjemJfvfnOI3HtYfR8kNFPlIjnVf33K/Po1biv/yRAODcx2W1uflf8Twu407kWCdjiH
	 NZMkONEotH4vlXIfOORPtcYmIrliq4yoksrdzM5A8T33+WcMxZ/wWy8BTkBJrSltpk20g
	 iDe7NTAPhaHPehYDY32jLIPZtSRWFSzNllApiiZ9MX6/v3ESbR1Z1PLyNIrEixTuGtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=fJ205B2WNU4uMGrbZBxBtRN3YEyqJAmz9EFEtX5c8Ik=;
	b=fIuJ8V4dmyjsl/ornqX81+1sDfaysB0WYUc0dwa3w+3P3DO0ReZRdMaftTt+81Am+qpz
	 Sp4YQPWkX23nqBftYhUGRuV9UBHsgFDXXWCByaSRfUz1uh+x87Swcv8OKW1awNzPjfUjq
	 cLCBHsaYgVXjOw5DJkKmohUEUCv/Tlfu6eGAID/bcrrNd6J+juy4jrfO0m6KbCGtvfh7a
	 nOWV+Ns8fGyp8jvoAokjbOFWstUjuxT8SmSIiYCLLUjpROfJ9X+8oZ0Fb/E/CE3gxYZQ3
	 3q6ooNmJjSZZ1nM4MSXzj8wVHuHLi/EDb/aepJKAX8z03ye+1aPq+BtpO7dg+1h5O3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SASv4q15;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DE98606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DE98606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SASv4q15
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so8770895e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:11:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527484; x=1798132284; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fJ205B2WNU4uMGrbZBxBtRN3YEyqJAmz9EFEtX5c8Ik=;
        b=SASv4q1569ElZcPAhEPz9Jx2xr2kPP0zZcbycJkS/V7gRuTiityF6rpKj7zfqS9F72
         KX02qeYF89Xr9kmO5f0ktMzEjRshR2bf2RFhO2JqkZpqe3C2gY6ATal5BUxSMBZHykFI
         Kj3ONqs30Onz4l3mzmDOCuM/oqEFjy3gClXCEaNnG8VpjU3iOr3gqK5BxDS9YoRZEYHp
         i/pZA7U2RxJbBIxoDKvE4BWDW9aCku7EoG/QHvlLyBB+fhfdOqX86ArKSNvRxP+OhVky
         XkNoqVU9d0pcWLXPgjoCPhoZDVg1aaPjZxjHrB9z28uiQp3T6zTNmxWqVn3YKsdcGe7l
         JBZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527484; x=1798132284;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fJ205B2WNU4uMGrbZBxBtRN3YEyqJAmz9EFEtX5c8Ik=;
        b=bg+TCHNt+vpzQYL91PYAMIVpJ0ZNfL99jD+MmkDHaMv5xpV6SYVoYvnP44kSr2ln6B
         gNltTcSink1kUMeK3+6EeifFv/ur7DSPKFGzGT8VOQ/MUN5YLxl6KOHQFSrt4Pg5rZWi
         ST3blaU4+aJiqn37OQFoolljRxub8th7hZVWeu8BIRK0JeXI+isWAqV3iA7CItv1mRrm
         innuPve+l1SWqwkV4zcjktLUD8cDBiInm3ir1ay1WfxfKLn0djK7/IitzFOwJSGye0SH
         YsMCw8RB9GxGdbE9m1EG1EOBYcZ5mGvtBg/ucOWaPI0cVQlNJRxGCMPHknaepFmYaaNv
         XzpQ==
X-Forwarded-Encrypted: i=1; AL+hErEzFssE9tcN0QZEb1hpweQj9THD8s6DwEW2+g8KR9d1WHC54v46YYsxcetv5XJyoF57yA+WV/zjZM/dLxs=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2r9JF29g6RLFZnIP9z+c+jg+jTlCdjLvb1+GhN/JPnNZxW3hN
	EHARLc0NeQmHEFqpD3MOApSLana2vZHRT6Kt/YXkqKXMKA6eOfiLdUcV
X-Gm-Gg: AZFdTZcBQVM2vrsPArv9lAW3DevilqAKzl4PSrFgrDvnjBnCOmLbOJOFJtHUkAkK/ka
	Sc/9hOGetiEoSoZXbmdt1uH7SNBo6jlxOH59WLMGABs7sCoIzoEKejkwXWXJZX29mM89wSZ7a4Z
	9kND0iKfPe9PWhafXNsbqB6g0DdPxpotKGcZyQrqf0FrxGBLhZJ6C4buAK45fb6e6f8TtkmKSq2
	VNf+T+KudjfAkAtTFrPpnhbhz9TI7gX3g3v7DqSbXDjnKlX7ZN6PjqACqGrLmFaQqAlTCFmomm1
	YxaUX8Pjx37CtNxjYnVcVGiZJ8PePCuDoIVwt79mViVaVInT7pdwfQ5T7STV/k+F5/XC/oVsYpx
	ZsqeZ/2vuwEm6aIrykhyTWQ9Uagn0wB6awMqC4o3LKSCd47BCvIJ92FwWQB1kytLhYUdcJ8+czf
	6WC95TrMeLryfhVY0eyVVF5hiG/F+OTGuajkVP1OLXMRjLwBnKIainAEF3tihRocZxsta8DAq+0
	Oz/YOGtfkr7bl4YxpqINuPbnJ8QkDeMKQ7ajhwB+zZO+bC0cK4XtvaMB4m8nsEJpuimubankKws
	ksUIzioQHZVtBh82bpFZipe9JDWy9UV1KGiwn1qY/j0im4GxIowP+3vTRsA8nybUNFjZe0wnkzb
	w3+G3ZEu7WP4vvn5rpiLm
X-Received: by 2002:a05:600c:4e12:b0:4bb:56bb:1196 with SMTP id 5b1f17b1804b1-4bd9e0ced1bmr47107555e9.23.1797527483708;
        Thu, 17 Dec 2026 09:11:23 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ab0csm14807814f8f.7.2026.12.17.09.11.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:23 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Subject: [PATCH v3 00/27] landlock: Selftest fixes and cleanups
Date: Thu, 17 Dec 2026 18:10:50 +0100
Message-Id: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WPwW7CMBBEfwX5zEbrtUuAU/+j4mDcdeJCYmSbC
 ITy77XTA1w49DjanTczD5E4ek5iv3qIyJNPPoxFqPVK2N6MHYP/LloQ0kZK1JD47DKnnCCyMza
 HCLrV8sioibUTxXgpF39boF+HP52uxx+2uZLqh4thgNxHNk844lZq2qBu1E5iCwTdGIw9KUT87
 Abjz40NQ3X3PpXY+9J5kjXlX4RaaaKn7c2qiQDBfpAj5VrLSr0i5nn+BeE3H/Y7AQAA
X-Change-ID: 20261104-selftests-refactor-4741be042e4f
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

A collection of Landlock Selftest fixes
=======================================

This patch set is bundled together to be slightly less spammy,
but the patches are mostly independent.  The commits are ordered
such that the simpler and more orthogonal patches come earlier.

The patch set is LLM-assisted (and that turned out to be very useful
for spotting errors).  Needless to say, I have verified all commits by
hand, and reworked them where necessary.

The last few patches are a bit more cross-cutting and probably more
prone to merge conflicts, as they correct cases where we have been
using EXPECT and ASSERT in the wrong way (details in the commit
messages).  I believe that the rationale for each of these is
reasonable, but I am happy to discuss.

Motivation
==========

LLMs (and humans ;-)) have an unfortunate tendency to pick up and
replicate bad coding style patterns, so I hope that a broader cleanup
of the test style will avoid this spreading further.

–Günther

---
Changes in v3:
- Rebased onto master (v7.4-rc7-58-gdb76e4b3b62c).
- "Fix stale comment in audit.h" (was "Fix stale comments in common.h
  and audit.h"): Dropped the common.h comment fix, which landed in
  the meantime with commit 2c709fccbac5 ("selftests/landlock: Test
  capability checks outside the capable hook").
- "Use EXPECT for checks that later steps do not need": Use ASSERT for
  a series of renames and exchanges which actually depend on each
  other.
- Link to v2: https://patch.msgid.link/20261104-selftests-refactor-v2-0-c52f23f7ce33@gmail.com

Changes in v2:
- Rebased onto master (v7.4-rc1-132-g05441d697f7f).
- Dropped the "Assisted-by: LLM" trailers (not required any more).
- Applied the same ASSERT/EXPECT rules to the test code that was added
  in the meantime (cap_test.c and ns_test.c, plus new checks in
  base_test.c and trace_test.c):
  - "Assert tracefs_extract_field() results that are used": also the
    new handled_permissions check in trace.create_ruleset.
  - "Assert audit initialization in fixture setups": also the
    cap_audit, ns_audit and ns_proc_open fixtures.
  - "Assert audit_count_records() before using its result": also in
    cap_test.c and ns_test.c.
  - "Use ASSERT for syscall failures before errno checks": also in
    cap_test.c and ns_test.c.
  - "Use EXPECT for checks that later steps do not need": also the
    errno and WEXITSTATUS() checks in cap_test.c and ns_test.c, and the
    errno check in base_test.c's ruleset_with_unknown_permission.
- Dropped the note about depending on Wang Yan's snprintf() fix, which
  has landed as commit 8e4c736cffdd ("selftests/landlock: Fix snprintf
  truncation checks in test files").
- Link to v1: https://patch.msgid.link/20261008142604.39107-2-gnoack3000@gmail.com

To: Mickaël Salaün <mic@digikod.net>
To: Günther Noack <gnoack@google.com>
To: Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org
Cc: linux-kselftest@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Günther Noack (27):
      selftests/landlock: Propagate grandchild failures in unix_scoping
      selftests/landlock: Propagate EXPECT failures from forked children
      selftests/landlock: Check the thread result in audit.thread
      selftests/landlock: Zero-initialize the buffer in inconsistent_attr
      selftests/landlock: Fix the openat() success check in fs_bench
      selftests/landlock: Fix the reported clock tick rate in fs_bench
      selftests/landlock: Fix the ruleset_fd check in empty_or_same_ruleset
      selftests/landlock: Handle a missing control message in recv_fd()
      selftests/landlock: Assert tracefs_extract_field() results that are used
      selftests/landlock: Assert audit initialization in fixture setups
      selftests/landlock: Assert helper results that are used afterwards
      selftests/landlock: Assert audit_count_records() before using its result
      selftests/landlock: Fix memory leak in audit_init_filter_exe()
      selftests/landlock: Make audit_message large enough for any exe filter
      selftests/landlock: Close leaked file descriptors
      selftests/landlock: Check errno for combined VERSION and ERRATA flags
      selftests/landlock: Fix SIGURG handler setup in scoped_signal_test
      selftests/landlock: Fix regex_escape() error handling in matches_log_fs_extra()
      selftests/landlock: Fix off-by-one in regex_escape()
      selftests/landlock: Fix the snprintf() error check in matches_log_fs_extra()
      selftests/landlock: Use _exit() in the named_pipe_ioctl child
      selftests/landlock: Fix messages and comments in helper programs
      selftests/landlock: Fix stale comment in audit.h
      selftests/landlock: Use ASSERT for syscall failures before errno checks
      selftests/landlock: Assert WIFEXITED() before checking the exit status
      selftests/landlock: Use EXPECT for closing FDs and stopping threads
      selftests/landlock: Use EXPECT for checks that later steps do not need

 tools/testing/selftests/landlock/audit.h           |   20 +-
 tools/testing/selftests/landlock/audit_test.c      |   56 +-
 tools/testing/selftests/landlock/base_test.c       |  192 +--
 tools/testing/selftests/landlock/cap_test.c        |   70 +-
 tools/testing/selftests/landlock/common.h          |   30 +-
 tools/testing/selftests/landlock/fs_bench.c        |    5 +-
 tools/testing/selftests/landlock/fs_test.c         | 1308 ++++++++++----------
 tools/testing/selftests/landlock/net_test.c        |   64 +-
 tools/testing/selftests/landlock/ns_test.c         |  124 +-
 tools/testing/selftests/landlock/ptrace_test.c     |   44 +-
 .../selftests/landlock/sandbox-and-launch.c        |    6 +-
 .../selftests/landlock/scoped_abstract_unix_test.c |   45 +-
 .../selftests/landlock/scoped_signal_test.c        |   23 +-
 tools/testing/selftests/landlock/scoped_test.c     |    2 +-
 tools/testing/selftests/landlock/trace_fs_test.c   |    8 +-
 tools/testing/selftests/landlock/trace_test.c      |   28 +-
 tools/testing/selftests/landlock/tsync_test.c      |   22 +-
 .../testing/selftests/landlock/wait-pipe-sandbox.c |   16 +-
 tools/testing/selftests/landlock/wait-pipe.c       |    2 +-
 19 files changed, 1054 insertions(+), 1011 deletions(-)
---
base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
change-id: 20261104-selftests-refactor-4741be042e4f

Best regards,
--  
Günther Noack <gnoack3000@gmail.com>

