Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962604;
	b=tsCXLeXt5BJVcxdeAAzaEwwQITTuPfObxHE2D9mzI8VYAPBWj0bT4fhkJLyVmMaR1wQl
	 2IGMZMh2Uv8NVvcQ0gZwV1xuDhCKb7oTF+xEFfxovtkcdAceHBXJZ3/+gp//EU4ocWyhm
	 WnxtrM0/31HeXYVjsJnKT9wA6l5LiyHYYq0ZVnswxkRNwuC1Cw0IqIiY58NsIa1Scf6W2
	 hpJ3FXj6k8/zl1AgUe1R0s+gmKRHUWxsUnSNSMEmcQ0txz2OWfzqDPIUCJuahQyDlzjoF
	 FvNllvEdNCrY/+owz/a0pGE5Hy5HRJANh36b5e9XgiLLz/KhzcjKMBFHO9j2ihzUbiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=x3sAkSTzZRgQ00k0qZs1zOGblS25Suo3hqrjqlNbYoo=;
	b=ZCRTAL2wKXplt0ZicLlUaPYEVcW1dqYFDyB2zqfV4C+RVyCajbsbHhda9OBHqhlbWZV4
	 9idvfTGUeyfWDOjB4auGl1NqG3M/sMO6rA3JchOE5AHGgK8qMVo+jzzoFshkZw+X9cXsV
	 EJKchv/kkSn8SciPRDrJG1zF/OL4OZBoBKj4rSJjZ3ixPtdN/JJXPAWPhXG2xJZKmpXib
	 dBmB5ttuZtmyWDmuf1PInBoDJAARsUSHg9Aj+G8Es807YPnrUmYosXtS2hNxkKS90VANm
	 Sj/FJ2qR7HbFlU7LYMXkEfHMCf35/O/ldG4dKxbryHaxdgRH1X6jdqEwrxnVmWCdM4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g0XUGLXY;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FCA7606A33E
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:03:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FCA7606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g0XUGLXY
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so10118825e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:03:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962602; x=1798567402; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=x3sAkSTzZRgQ00k0qZs1zOGblS25Suo3hqrjqlNbYoo=;
        b=g0XUGLXYS5tyCsrCRsL6T7sqzYO8ObmtsUQ4vkMdc51oGRSkCoYS+GqqsL3moFHRNh
         u6aKzR9Af+YZQeDHOynoYjKkeGAhEAHCwMR2tD6j3OmIjGdzDsx3lN3Ms7MQVJ5XRRsj
         EXU0hXUTZfu09baLZ6QJrtp1iwcliLUUY8UVYKbB+0hgkx7AmPOG/cnvPtX+41zgPkeI
         kDZxJbVoaRMi6OwiXfj2TJSsBnLPFqcav1nXSqmfDboRDvMAwXSPPScapOPtkIGvJ4a4
         gkq3rnqV/ZgmF0R+dkRWiDJRvinPXBUd3c9GZgm1lr8dvCMBK4zrRkTh6eunk20A0CyP
         huFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962602; x=1798567402;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=x3sAkSTzZRgQ00k0qZs1zOGblS25Suo3hqrjqlNbYoo=;
        b=r5z7JAUQw97HkNY8BkN3CHw0z/I9z2r1E89IMuFecSJ2mW5XzBor3Me3bP7teSQc7p
         tIx4934d79zksK1oboy5kwsiloZGS4eTbu8qdBaeH15NSwgo+Br/ga74+3pkgotBWmKf
         UF+5yPYjLFAPGcloDqw8QVWYmgIg7iuckhEpn4dQgUHKkNpl6wN57/GUkfoFzTZwOFJL
         CCUmp0bum683d+QY5SxgCRebJ6J78HYFFyZ6ovIGKEwQQfmbcoUNL4aBiC/hTYxsn3xf
         zsc0YDRQONzIe3jouDbQMlFOSpV02fwHZ6SUdZRDHKJ3xlD9QTRGDiOpb2p8yxOnMtAv
         Wh7A==
X-Forwarded-Encrypted: i=1; AL+hErGRgZhHpPAX9tjtBwoc5VXqE46km7H2vyxi3lrmAh6eIf8mlagllSebbR2EKFeh4FAoNJjERJwvASREPFo=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8VzBZDZRR+AHmhc3sqCO3g9EXPG3YpmW/XGLOdPWeGM7dvT1N
	fR+h2uxFGx66wMVjyg+iDQ1f/btlwfnA3u4dkOfBFragaH0w/L35bPnn
X-Gm-Gg: AZFdTZccaB2xywAzcupAcUcuQ0MxvzwM3zG9k10Y/mpVoQnI8M9E5zLc/5o//W0BUne
	qcYa+lTuDu7AiaH6UV/t45QL2FPcgvdMWegAHOM167kYnGRuPO11g31EG44g/xJp2EwNBeck0hy
	8GA54XKy9SyEtw5JUJGAok0wWIsyw0ma1/YwYtkOVl0vMJyS74qbNcCfABDsDMObF7ig98FSdOs
	wPOg1WnHw4MFP9F2rtYzdChCqZBeBoCBjGuElvthplsSQkbPzXwFUBS+/zf5Stcw0P+eunZeV/1
	BobB33amEtc0YtbUpDitKzeqPzM36y1J0VNu7Zifp3THP6ginU1OycHKbCgowNbqMvmexvWdsQo
	tdcDic4BtkzNrV0T/10oBo6ITgwc+ijU0UPZGLhqjIM3XQaWXWtdVrCalIM1jVgrqU82F3SAGs8
	JmA3psmAFmCZxsbNOen3U8NJ38z9VyJarvXu9WV9L7JP/i3FxcNwyCCSUbPHbiDXcGZVu4WGfVc
	PBx3MUcJzCANYZOoZFtCvXe2NDmjhX8pUCN8yk7C8RdnrDUCHauKJqE1zb1aJ0SS27qIRCPbBtB
	ho65VL6xpyxdtlsocRaPl9H0nc4zWBYNRI5uMEFmLxUPf5j9bXvfD555ka6GetUvnAhpeqrvdls
	=
X-Received: by 2002:a05:600c:3e87:b0:4bd:945e:e134 with SMTP id 5b1f17b1804b1-4bdcf8cfb56mr52527625e9.25.1797962601358;
        Tue, 22 Dec 2026 10:03:21 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm173649405e9.1.2026.12.22.10.03.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:03:21 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Subject: [PATCH v4 0/7] landlock: Selftest fixes and cleanups
Date: Tue, 22 Dec 2026 19:03:05 +0100
Message-Id: <20261222-selftests-refactor-v4-0-b1eced66ad41@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XPwW7DIAwG4FepOM+VMTRpd9p7TD1QahK2JkxAo
 01V3r3QHjJN7WHHX/B/ti8icfScxOvqIiJPPvkwlqBfVsL2ZuwY/LFkQUiNlKgh8cllTjlBZGd
 sDhF0q+WBURNrJ0rxq7z47xv6vr/ndD58sM1Vqj9cDAPkPrJZcMSt1NSgXqudxBYIujEY+6kQ8
 a0bjD+tbRhqu/epjP257TzJOuVfQl1poqX25KqJAMFuyJFyrWWl/hJqIUi2DwlVCEk7xdtjow1
 ufhPzPF8BPtlqq34BAAA=
X-Change-ID: 20261104-selftests-refactor-4741be042e4f
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>, Christian Brauner <brauner@kernel.org>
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
Changes in v4:
(all in response to comments from Mickaël):
- Rebase on mic/next and drop the already merged patches.
- Drop "Propagate EXPECT failures from forked children" (02/27 in v2):
  TEST_F() shares _metadata with forked children (MAP_SHARED), so EXPECT
  failures in these children are already reported, and exiting with
  _metadata->exit_code could leak parent failures into the child's exit
  status (pointed out by Sashiko on v3).
- Patch "Assert helper results that are used afterwards":
  - Use EXPECT_NE for cap_get_proc() call in _change_cap() after all.
    The calls afterwards do not crash if cap_p is NULL -- they only
    error.  Since this is used from teardown logic, teardown can
    continue even when this fails.  (Either way, cap_get_proc() only
    fails on malloc() failure.)
  - Added missing ASSERT to cap_stacking.two_layers and matchingly
    restructured surrounding code.
- Patch "Assert audit_count_records()...":
  - Continue using EXPECT in one case where later shutdown is needed.
  - Create separate commit to use SOCK_CLOEXEC
- Patch "Use ASSERT for syscall failures...":
  - Revised some places to use explicit error checking and EXPECT, in
    cases where later test teardown must be run and test teardown
    would otherwise block.
- Patch "Assert waitpid() and WIFEXITED()...":
  - Assert the waitpid() success as well, for the same reason.
- Patch "Use EXPECT for closing FDs..."
  - Keep using ASSERT for the cases in tsync_test, where
    pthread_cancel() must succeed so that pthread_join() and later
    operations work.
- Patch "Use EXPECT for checks that later steps do not need":
  - Keep ASSERT in same_content_different_file test,
    where later code has a dependency.
  - Comment in non-obvious places where ASSERT had to be kept.
- Link to v3: https://patch.msgid.link/20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com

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
To: Christian Brauner <brauner@kernel.org>
Cc: linux-security-module@vger.kernel.org
Cc: linux-kselftest@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Günther Noack (7):
      selftests/landlock: Assert helper results that are used afterwards
      selftests/landlock: Assert audit_count_records() before using its result
      selftests/landlock: Use ASSERT for syscall failures before errno checks
      selftests/landlock: Assert waitpid() and WIFEXITED() before checking exit status
      selftests/landlock: Use EXPECT for closing FDs and stopping threads
      selftests/landlock: Use EXPECT for checks that later steps do not need
      selftests/landlock: Do not inherit audit socket across execve

 tools/testing/selftests/landlock/audit.h           |    2 +-
 tools/testing/selftests/landlock/audit_test.c      |   57 +-
 tools/testing/selftests/landlock/base_test.c       |  188 +--
 tools/testing/selftests/landlock/cap_test.c        |   71 +-
 tools/testing/selftests/landlock/common.h          |    4 +-
 tools/testing/selftests/landlock/fs_test.c         | 1301 ++++++++++----------
 tools/testing/selftests/landlock/net_test.c        |   76 +-
 tools/testing/selftests/landlock/ns_test.c         |  131 +-
 tools/testing/selftests/landlock/ptrace_test.c     |   63 +-
 .../selftests/landlock/scoped_abstract_unix_test.c |   28 +-
 .../selftests/landlock/scoped_signal_test.c        |    6 +-
 tools/testing/selftests/landlock/scoped_test.c     |    2 +-
 tools/testing/selftests/landlock/trace_fs_test.c   |    8 +-
 tools/testing/selftests/landlock/trace_test.c      |    6 +-
 14 files changed, 991 insertions(+), 952 deletions(-)
---
base-commit: 72f1b2f6248c1dad29624e0eee904310fce09adf
change-id: 20261104-selftests-refactor-4741be042e4f

Best regards,
--  
Günther Noack <gnoack3000@gmail.com>

