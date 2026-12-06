Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584927;
	b=zH/l96ih8WmgEXA7szDjYiFi+mwx1SEwAuCra2w9dOZTD/nHlxa6zotJl5nLdLX0Pe0m
	 buHJu9D/pQDVFX34nc727PU7j0CIaWzdkO/90GGdcglfg6wYKv1zt9pE8LPdoB4EVuLJP
	 HJzkmbqi4z5786ybBWpaf807Hrz7Yry0KFQawHGZMUdpEUxBfOFO8dMornU81quV2O50e
	 5SvdGNi2gT//HTNWXlpVOXwgivaf7C1Svr0or6yQeaER/ReVtimbu18poHWcbFH56JWn4
	 HNZOn5mwDQP/pJwoOlclSs4cBM1+MpZID5JyKnhypwj0SmZGGgj2FnVd2OTPRj1pO1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=tCnDIBDARC0mEheJrAoOjuO5uZMxgZJVjS4ZYJW4f2g=;
	b=JMWpO72Q3miGspU114agd1y9hQC3zjG5y2oeObja/xe1Mq+TKqVpuNTQETSAKXKM/6WK
	 jy90HWsbTnwVel0nlqAfOh9uzJQKozOe4NkJTSvIijshtj+3Yu1jl857ap5balx38WWKu
	 3JAAbkrBA+zNo9qKpv2OmaiLC3tC9XDW4TwnF6lRCFEe1O+rnfDQOituQtrq78OXQS3e3
	 4pCCwMbgpqA0np36S5bv2r6AEtDkXfNKVxr5wacTxeMmidx85F5YI9FUHCcpddXkoWZ3e
	 SC0XLPxvNShoAYzU66h4lQulpeId9iCgNBmFLXMUPi7Zxr5H9U8IHmK29GKC3N5Eq7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DNFWZt2d;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5284C606A33A
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 19:22:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5284C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DNFWZt2d
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3869accaac2so2394996eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 11:22:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796584925; x=1797189725; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tCnDIBDARC0mEheJrAoOjuO5uZMxgZJVjS4ZYJW4f2g=;
        b=DNFWZt2dkQBpPJwzyfP5Xo74kvLsJj3+5itpIOOx+bUqI7T9WYkt24IDwXfujqdIsC
         n3KOR6/VUHCa0/Dj7lrj0VZERqcAmTe9cwBzWQZyPzqJWY2lAtR9v1NxzTOeAmV6v5wZ
         jm1WgUBHyscTcYoxAhrcsbLluiWOTutrDOLqtZ8SvrvCeOQ+pGuMCbrMT0mJAmYTwx5g
         WzMhsjVzDGv1Tg9RGOBORuv2wMSwGFaUfN/k1ehmyM+4kdTYtwjM9RfC0aoyU22JJ/jF
         OSQ7r+JHCXnV5Jh+LbAiXtkfSNUVpw+xKD6xxCAqKSRQJfM5zcy3RkjzO3+hc7RKrg8O
         xUCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796584925; x=1797189725;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tCnDIBDARC0mEheJrAoOjuO5uZMxgZJVjS4ZYJW4f2g=;
        b=owqSaKqALzupm1w8NV51Nmr7xGXI8+JoT8xzVsnlrTBpylc34KZjKquxR8wKXBGHq4
         Mx4aGpUInoQ5ulmitTnKv5v/+PTlqkfXVC8scD44XWB3CxOKb2iq3UHTBmk+gTM7tFmW
         4C8NVOxReXpwpFTfPaWPxj5hV/EWR6mEBhN4IzRBUrAS1dW/pm8IuSrpL2nAHfP+ua9V
         HB07BOpBRXyhByKWpQRthZBMKiyfltBeinukea0lnk7NpziwopzpysmcqDoxKb7OmaP1
         n6TEzWYVcKOZB+EjhwvjYRZRPPF8HKIf753AzcaQsXz0vaavRlaA/cvbplflzyEU9B5r
         oN1Q==
X-Forwarded-Encrypted: i=1; AL+hErGupT1tveUCRV5qZqGpmybYYFg6wkeUDl1JAPDeo6cWCI78RtdT9hUKaLILtaplssry1SLETRNAerJw66g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGe3T4Wp35T4lwTfgdKlq5adg1lzTXhNWzlp5DonlpE7b8/+3Xu
	SnPUZWeU4FLORuOFmS1M29+HBVjNzfEreNZdlfVETuj+jTtdCMm2Z1LTjLAyc2htfFPnBl9gu9I
	TudRbBdAnaA==
X-Received: from dybzy15.prod.google.com ([2002:a05:7301:e10f:b0:386:a06c:3241])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:8212:b0:386:a75c:4a78
 with SMTP id 5a478bee46e88-38742d6a693mr11810878eec.15.1796584925182; Sun, 06
 Dec 2026 11:22:05 -0800 (PST)
Date: Sun,  6 Dec 2026 11:21:15 -0800
In-Reply-To: <20261206192116.139444-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206192116.139444-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206192116.139444-14-irogers@google.com>
Subject: [PATCH 13/13] perf test: Remove perftool-testsuite drivers
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jakub Brnak <jbrnak@redhat.com>, 
	Veronika Molnarova <vmolnaro@redhat.com>, Michael Petlan <mpetlan@redhat.com>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Jakub Brnak <jbrnak@redhat.com>

The perf test harness now groups shell test subdirectories into
structured test suites, and all base_probe and base_report scripts are
self-contained with their own temporary run directories, privilege
checks, and sample recording helpers.

Remove the perftool-testsuite_probe.sh and perftool-testsuite_report.sh
wrapper drivers together with the condition skipping base_ directories so
the component test cases are discovered and executed natively by perf
test.

Signed-off-by: Michael Petlan <mpetlan@redhat.com>
Co-developed-by: Veronika Molnarova <vmolnaro@redhat.com>
Signed-off-by: Veronika Molnarova <vmolnaro@redhat.com>
Signed-off-by: Jakub Brnak <jbrnak@redhat.com>
Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../tests/shell/perftool-testsuite_probe.sh   | 24 -------------------
 .../tests/shell/perftool-testsuite_report.sh  | 23 ------------------
 tools/perf/tests/tests-scripts.c              |  3 ---
 3 files changed, 50 deletions(-)
 delete mode 100755 tools/perf/tests/shell/perftool-testsuite_probe.sh
 delete mode 100755 tools/perf/tests/shell/perftool-testsuite_report.sh

diff --git a/tools/perf/tests/shell/perftool-testsuite_probe.sh b/tools/perf/tests/shell/perftool-testsuite_probe.sh
deleted file mode 100755
index 3863df16c19b..000000000000
--- a/tools/perf/tests/shell/perftool-testsuite_probe.sh
+++ /dev/null
@@ -1,24 +0,0 @@
-#!/bin/bash
-# perftool-testsuite_probe (exclusive)
-# SPDX-License-Identifier: GPL-2.0
-
-[ "$(id -u)" = 0 ] || exit 2
-test -d "$(dirname "$0")/base_probe" || exit 2
-cd "$(dirname "$0")/base_probe" || exit 2
-status=0
-
-PERFSUITE_RUN_DIR=$(mktemp -d /tmp/"$(basename "$0" .sh)".XXX)
-export PERFSUITE_RUN_DIR
-
-for testcase in setup.sh test_*; do                  # skip setup.sh if not present or not executable
-     test -x "$testcase" || continue
-     ./"$testcase"
-     (( status += $? ))
-done
-
-if ! [ "$PERFTEST_KEEP_LOGS" = "y" ]; then
-	rm -rf "$PERFSUITE_RUN_DIR"
-fi
-
-test $status -ne 0 && exit 1
-exit 0
diff --git a/tools/perf/tests/shell/perftool-testsuite_report.sh b/tools/perf/tests/shell/perftool-testsuite_report.sh
deleted file mode 100755
index a8cf75b4e77e..000000000000
--- a/tools/perf/tests/shell/perftool-testsuite_report.sh
+++ /dev/null
@@ -1,23 +0,0 @@
-#!/bin/bash
-# perftool-testsuite_report (exclusive)
-# SPDX-License-Identifier: GPL-2.0
-
-test -d "$(dirname "$0")/base_report" || exit 2
-cd "$(dirname "$0")/base_report" || exit 2
-status=0
-
-PERFSUITE_RUN_DIR=$(mktemp -d /tmp/"$(basename "$0" .sh)".XXX)
-export PERFSUITE_RUN_DIR
-
-for testcase in setup.sh test_*; do                  # skip setup.sh if not present or not executable
-     test -x "$testcase" || continue
-     ./"$testcase"
-     (( status += $? ))
-done
-
-if ! [ "$PERFTEST_KEEP_LOGS" = "y" ]; then
-	rm -rf "$PERFSUITE_RUN_DIR"
-fi
-
-test $status -ne 0 && exit 1
-exit 0
diff --git a/tools/perf/tests/tests-scripts.c b/tools/perf/tests/tests-scripts.c
index 3be49d6fb87b..45017946492a 100644
--- a/tools/perf/tests/tests-scripts.c
+++ b/tools/perf/tests/tests-scripts.c
@@ -525,9 +525,6 @@ static void append_suites_in_dir(int dir_fd,
 		if (!is_directory_fd(dir_fd, ent))
 			continue;
 
-		if (strncmp(ent->d_name, "base_", 5) == 0)
-			continue; /* Skip scripts that have a separate driver. */
-
 		/* Scan subdir for test cases */
 		fd = openat(dir_fd, ent->d_name, O_PATH);
 		if (fd < 0)
-- 
2.56.1.915.g69d5ec7298-goog

