Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842120;
	b=gpcCDJzOx+cm9/0glwRXU7pud1rhJgEmPGHy8zsIZBxb5mKjKaLD3uI5Dys/DjRlVA8N
	 rf1cdl+TSEAJhh9xG6QVPSTLWwQagOYKNewF8shawuBSF9sfILV1VEjUZe9Je2pPqOOfV
	 VFppVB9zFgCnfbljmEuB5jYmIJ+ROwgFV13WMMyY5LA+vQQbd0pr9qSPYaRthbVph3rmH
	 x/jX/ni93vJs1vIo+5z2lw3Xrbjjbii+dzrvPX1h6zi7kAca6lwKpz0SyP6yNCTkkJSBS
	 MnDX0Il/J7+XQZQPAlJqt9zY4ykJlT3ijKxM36cX0qQeLawWOiIkFSHIOlBfN1bRGaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=oGE2JVNB2HZD06RLHARZeDUiV4RCfgo7eW0jAemwAnU=;
	b=CJfsPMTDWbF+k1gM1AJVxAHbvTO3/rdozHfTVfc+klH0oW0jgQL2+b6M5p1wBqtevHEF
	 pmbP9qQBsZEueZ5XG7ofw3jurxtq/gDfhS+H2iFPuO2kDZ7/UEqMQBkMcjvqKaCbnjGru
	 yh3du9GPV4C88cHBPchAXLzneSQsMqvKxz1Vq+MiDlO2I7RHmHcxAh92gEYRZQRxD383+
	 b6vJR8MFGAAQjggy8zpSEuogBTXdFGn+JQ6YnH+jOOqwRBK1rTQnUeRVJGDY6kt4g5phP
	 aFs9ScpVTRcWIbtifRNvqeh9BJd3BTe0TEZI6QNFvKO5x1zQ/Ehmih44HNJKgblncKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YAYvKCGA;
	arc=none smtp.remote-ip=209.85.221.70
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com [209.85.221.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 120D4606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:48:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 120D4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YAYvKCGA
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4c42d1a8d38so899804f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:48:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796842118; x=1797446918; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oGE2JVNB2HZD06RLHARZeDUiV4RCfgo7eW0jAemwAnU=;
        b=YAYvKCGA824aZdAvA5G7gbV6e//JPx/lJu1dR7BsqTj31EE3M/otxfbU35Ni6Q1lH5
         5t/w6y/v98zWGrtxb3o68gIfyZ3k1KJVK5AP100bFET9mkQI5oz7sVNytdn+s87X2R8V
         6KQ6ZWvzSikKNuKSp/Hgqw+1Zj5TQ9CeSMt09sKYXUtqPA30TLIni9rv3Lmiuk0UDk3q
         bdNb2OPaOuKsm/KkuR4VXL4DWJmXtaIOh50ksuQ5slWM/b5f6Oe2aEBWB6FIAmuT0q4X
         UvB+G1i3WKS7zQGpojjQ/lWuMwLfVTkI2B+WCh/HqGwa784yk1Z2Ci/dK5lOVzd4xqBt
         yL4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796842118; x=1797446918;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oGE2JVNB2HZD06RLHARZeDUiV4RCfgo7eW0jAemwAnU=;
        b=fKI6+1o8xVm669C3pc9uFd12F3Q2G59zujYGpcWtUm+eSOPtFLOR7tmbbFd6Hgo3mt
         7Cx9xOkWXQDhvI1bTDx26ffCCpFfc/P79bPFhfQxfCddJ3H04XzjQUyHje+6+wH1rjo7
         EI8lrqCbAHS5e02PZ5EJRlpvvt9O0SrFoYGQPoDafM/MauzkcDdImXS4HPNBKiiNtNP3
         Y8MZM8RVgdGXuR8690ASYvfBWE30J6WvxZGzOwCuf9GuGYIDmqMgj+9XfefBJJgydhXm
         tQuHVXAtDqmlwwRm86gJF7Wbaz6mVXXHBLImxZEoSm+saeIrZgOZXq7eyLV0bYTgNJ1+
         eprg==
X-Forwarded-Encrypted: i=1; AL+hErEJWua1gZKFcKJ850qjs26h1Gw5kf0m04JechUbOs98kPYTWTUUb60UYgHKNjvdVtVmsmNygjuRbjkz2Ho=@vger.kernel.org
X-Gm-Message-State: APuU4Z8uumPPPRlbQxl5Udr5XdLE760+SrsEQiDw8+ViOTXaXxN/zi4m
	nMD2yebEz6ky8h/rvJn1MrjGNVpW10B72vyz+XginNC3DmNr//yNax+BEoAu5OPoTNgassNz6Tf
	eW2+8+HZaVFYX9w==
X-Received: from wmbc19.prod.google.com ([2002:a7b:c013:0:b0:4a1:f1e1:c6d6])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:46d0:b0:4bc:8dd:dafc with SMTP id 5b1f17b1804b1-4bc0ed1fb4fmr74630835e9.25.1796842118351;
 Wed, 09 Dec 2026 10:48:38 -0800 (PST)
Date: Wed,  9 Dec 2026 18:48:35 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209184735.68735-1-jpiecuch@google.com>
Subject: [PATCH v2 0/2] sched/core: Don't count voluntary idle picks as forced idle
From: Kuba Piecuch <jpiecuch@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Tejun Heo <tj@kernel.org>
Cc: Kuba Piecuch <jpiecuch@google.com>, Ingo Molnar <mingo@redhat.com>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Josh Don <joshdon@google.com>, David Vernet <void@manifault.com>, 
	Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>, 
	Sashiko <sashiko-bot@kernel.org>, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In pick_next_task(), core scheduling increments core_forceidle_count
whenever a sibling picks idle with rq_i->nr_running > 0. That mistakes a
voluntary idle pick -- such as a sched_ext task parked on a non-local DSQ
while pick_task() returns NULL -- for cookie-mismatch forced idle. When all
siblings voluntarily pick idle, core_forceidle_count > 0 with
core_forceidle_occupation == 0 triggers the warning in
__sched_core_account_forceidle(); when another sibling is busy, voluntary
idle is billed as forced idle and triggers forced-idle-only paths
(queue_core_balance(), forced_idle_rq(), sched_core_idle_needs_pick()).

Patch 1 moves the core_forceidle_count and core_forceidle_seq increments
into the !cookie_equals(p, cookie) fallback when sched_core_find() returns
NULL.

Patch 2 adds a core_forceidle sched_ext selftest covering voluntary idle
with an idle sibling, voluntary idle with an untagged busy sibling, and a
sanity check that genuine cookie-mismatch forced idle is still counted.
Without patch 1, the selftest triggers:

  WARNING: kernel/sched/core_sched.c:262 at __sched_core_account_forceidle+0x23e/0x260, CPU#0: swapper/0/0

and fails with:

  ERR: core_forceidle.c:472
  Phase 1: voluntary idle counted as forced idle (obs=1 fi=1 zero_occ=1)

This series is based on tip/sched/urgent (ff8007b7c4a1). Patch 2 touches
tools/testing/selftests/sched_ext/ only; please route through whichever
tree is more convenient (or take patch 1 via tip and patch 2 via
sched_ext once patch 1 lands).

The patches were written with the help of an AI coding assistant. I have
reviewed the patches and verified the tests run by the tool.

Changes in v2:
- Patch 1: Rebased onto tip/sched/urgent (ff8007b7c4a1) and added Tejun's
  Acked-by; no code changes.
- Patch 2: Wake busy_st before unparking parked_st once and letting it
  re-park on SCX_ENQ_LAST so Phase 2 enters the core-wide pick_next_task()
  loop with need_sync set and occ == 1, and drop unused busy_running and
  core_forceidle_stopping() (Sashiko).

v1: https://lore.kernel.org/all/20261201120123.3678974-1-jpiecuch@google.com/

Kuba Piecuch (2):
  sched/core: Don't count voluntary idle picks as forced idle
  selftests/sched_ext: Add core_forceidle test for voluntary idle picks

 kernel/sched/core.c                           |  15 +-
 tools/testing/selftests/sched_ext/Makefile    |   1 +
 .../selftests/sched_ext/core_forceidle.bpf.c  | 204 +++++++
 .../selftests/sched_ext/core_forceidle.c      | 513 ++++++++++++++++++
 4 files changed, 724 insertions(+), 9 deletions(-)
 create mode 100644 tools/testing/selftests/sched_ext/core_forceidle.bpf.c
 create mode 100644 tools/testing/selftests/sched_ext/core_forceidle.c


base-commit: ff8007b7c4a1c44253b9768ad665192e34254a63
-- 
2.56.1.987.g2ec0ab4260-goog

