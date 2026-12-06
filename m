Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584906;
	b=Hu9mYe0AB0UzUaEhYSU4o/LwGAtsu2TahC+LSU56c93GTyKhidN1szpt4HS/Mc2twi8s
	 DvAwgUQS+sduB72Y1uQjs/fc2glT1E4LbB1wxWszeG/OWNHw1DZsD+M9SUY2lbQ2Po0cF
	 qYw4i/eBD4u52xWIJBDWziEByDjMXOOToDsFMUNeyFCp+cAFQk9wbAY0r9QvCAMy5u+WY
	 AN7rMyRpDBeQv0BfP6DUVdBmqOgU3PCz9KtlNh6APpkFt9j3ME0xaqTd84QYN6/E2ayM1
	 1PgwqwLg7dNcNxAxGaP8qHzfIivJH0eLlIUfKDcDrLhpgsKWKfla0J16ZQk4guIICfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=KNCBLCsXhPszGVG/r8AKmbmWSQfkog0Bw/E6VKh1oR4=;
	b=sjGlyjzRIm8F8vYqXQw4r3s811O6lbPIEN8N1cY3NsdBxGFiL6r+aGteeCU2lLBgyfFH
	 UzwpDCX1KGf5EA45jWItnDwKgf3+7LsvYOfjjPT4AzAiPXkq1SpwmyxH4NKa0b2yAka+v
	 5RZEKSCW4JTlVOKPhRpNRgHwtLq+Jm7BkTbep4Vzbvi9GZLKYxQXnX7xN5rss0Kzw9gK3
	 jGvUX5twBko7buw2pyG6aHi6gCpEinJGFgXx6Eb0eFthhTizd4dBGGEiJVmuUlECGkbek
	 zVC5r4flSuAQ8GFd5w7WtXoT0d8/XtGe7GRAVP5VYGtnGCZ0z+vURPUSAf6ydParlDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SnLy0ZOo;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24451606A33B
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 19:21:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24451606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SnLy0ZOo
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3846d5f54c1so2940761eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 11:21:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796584905; x=1797189705; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KNCBLCsXhPszGVG/r8AKmbmWSQfkog0Bw/E6VKh1oR4=;
        b=SnLy0ZOoR4rUrBOu5hPUMN1+yit66h8SdVnv51OBtfsD2nVCsdmy1tUFiRayxpfy+b
         6cs4oxnWYk1mfwQmShTaxxoNp4NmLlJWPkgHCBxLirDUB7MjNVwqgC8B3xulpnqyk40C
         3S4tVpmqXvfkvum30P9bGzoOoawcktDDKDIXDd6lyp04qj8GuFXq3aoMduoCXwBLEZp9
         OYbAQUfgGw8Ge2I2nbceWAdZq+P5y3rzp7zmATw0DrXSY80E51YzxqZwxqWcG8rD5eCg
         76u7bwvKeBLG+chbE0zMhLgqsn67KHi6B2vuoPv9T7L9CvuxMLkE7JLPVBMA/yj3R9th
         K3pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796584905; x=1797189705;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KNCBLCsXhPszGVG/r8AKmbmWSQfkog0Bw/E6VKh1oR4=;
        b=XMvW0LrMNl9vGRugHwrUitDnmNjaMelmiINTcc09vRDHYoQNzwenzpJsVXl7l6ct3U
         owyeIlz9L1ekmT0ThOiCkNekCKocPnnyN0WuikkR22DPZ6jJAhupPWETewZ49Xumn+5g
         fPqV/zH1XHqoZ3LKxAzpcfu8AgKTC2o7B8QUgei0lT0GSloGPiCOU2SfoJdz9JO3NO5c
         hTzPX779bN4aet/skrYOir4YWwi7J2uiAHOSe47ltAdBbMz60yHls4hKnQ4HIObwxDLV
         z/OU4ocwa9SnV0sZRS/T7++9Fg/JzADtCXCHMXaO5URwsnRBj3F8st6/5L9bh6rVCbfQ
         C7+w==
X-Forwarded-Encrypted: i=1; AL+hErHtJYXwkRv12nVtyQlGBroPYeTpzAw+ijqZBmiSnDtSTgYK6nOarOzG+rJGuZEd1M6MRyIUw2sx/hABZhc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQhV8vm/IAhO8P+Q8td5KFur+z0/lCT3lBLNbvcwMHCjJQqjWJ
	zrZc1+lOlC9781JLG5+yY4PF2Q4Q3Jt96Y2GnMmaQGR/Kb6/42e1dggXKnV4c0GwiHEt97UNPo/
	vsedtAClj1A==
X-Received: from dyw22.prod.google.com ([2002:a05:7300:8816:b0:36a:16ac:9308])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:d406:b0:386:b006:c8
 with SMTP id 5a478bee46e88-387521ca799mr8681034eec.35.1796584904868; Sun, 06
 Dec 2026 11:21:44 -0800 (PST)
Date: Sun,  6 Dec 2026 11:21:08 -0800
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
Message-ID: <20261206192116.139444-7-irogers@google.com>
Subject: [PATCH 06/13] perf test: Install shell/common/*.sh and
 base_report/*.txt non-executable
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jakub Brnak <jbrnak@redhat.com>, 
	Veronika Molnarova <vmolnaro@redhat.com>, Michael Petlan <mpetlan@redhat.com>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

In tools/perf/Makefile.perf, install-tests installs tests/shell/common/*.sh
and tests/shell/base_report/*.txt without -m 644 (unlike
tests/shell/lib/*.sh and tests/shell/attr/*), giving them install's default
0755 mode even though they are 0644 in git.

Because shell test discovery in tests-scripts.c treats any executable .sh
file with a non-SPDX comment line as a runnable test, running perf test
from an installed tree discovers the sourced helper libraries in
tests/shell/common/ (init.sh, patterns.sh, settings.sh) as test cases:

Before (installed perf test list):
  $ perf test list
  ...
   89: build id cache operations
   90: perf c2c tests
   91: init.sh
   92: Number
   93: settings.sh
   94: perf config tests
   95: daemon operations
  ...

After (installed perf test list):
  $ perf test list
  ...
   89: build id cache operations
   90: perf c2c tests
   91: perf config tests
   92: daemon operations
  ...

Install tests/shell/common/*.sh and tests/shell/base_report/*.txt with
-m 644 so installed permissions match the source tree while keeping the
directly invoked tests/shell/common/*.pl scripts executable.

Fixes: f512e08fd094 ("perf testsuite: Install kprobe tests and common files")
Fixes: 4bfe27140edf ("perf tests: Fix 'perf report' tests installation")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/Makefile.perf | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/perf/Makefile.perf b/tools/perf/Makefile.perf
index 4fc1932b5eeb..1b2592e7f880 100644
--- a/tools/perf/Makefile.perf
+++ b/tools/perf/Makefile.perf
@@ -1001,13 +1001,13 @@ install-tests: all install-gtk
 		$(INSTALL) tests/shell/lib/*.sh -m 644 '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/lib'; \
 		$(INSTALL) tests/shell/lib/*.py -m 644 '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/lib'; \
 		$(INSTALL) -d -m 755 '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/common'; \
-		$(INSTALL) tests/shell/common/*.sh '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/common'; \
+		$(INSTALL) -m 644 tests/shell/common/*.sh '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/common'; \
 		$(INSTALL) tests/shell/common/*.pl '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/common'; \
 		$(INSTALL) -d -m 755 '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/base_probe'; \
 		$(INSTALL) tests/shell/base_probe/*.sh '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/base_probe'; \
 		$(INSTALL) -d -m 755 '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/base_report'; \
 		$(INSTALL) tests/shell/base_report/*.sh '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/base_report'; \
-		$(INSTALL) tests/shell/base_report/*.txt '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/base_report'; \
+		$(INSTALL) -m 644 tests/shell/base_report/*.txt '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/base_report'; \
 		$(INSTALL) -d -m 755 '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/coresight' ; \
 		$(INSTALL) tests/shell/coresight/*.sh '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/coresight'
 
-- 
2.56.1.915.g69d5ec7298-goog

