Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612340;
	b=SlBeDfoGWuyWEfLzaPtZr+0Ny/3k2a/BmC/TJYQkiLThbyQDiMHM0rXgH9iFUjdmjW1o
	 Vvkf8zDTUg+t01JNZd/pgtG5eyAEwRYUMs1LuNespE1ISXcwyWkaWcywLER+OmRVQqXxp
	 4eajbVmLcsLlzYGhifhFPNFGTmERxRI440HOO0Is+PUuJNyGhexjTTf7OjGKBjr5UUVwg
	 LA573tQN7eg6N0iEv2k60/Fmj6BbM3gPGC+CqwXlueUcx8Y+IeHT2CG+d1VKG5s1Gzwce
	 Sya4l39G3FHfR9hVtjczF1MORYisrZhiscrZkFjvMvbeFLGCrFER6Z5VOvPa7UOOa7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=KNCBLCsXhPszGVG/r8AKmbmWSQfkog0Bw/E6VKh1oR4=;
	b=GyaJ9aPveeU+/TCd2h/OjpR+XtGaLYLZClZ/6qaj6e30gpsdW1UjwtGqNjF0s8K/wdtS
	 TY2yV/H0vfz71jD70iwU/tmJs38GJ4DAcJD/ggyE9h0S/J4IIf2YFWqZXiwPial64C3yq
	 5K4AgVcMyJ3DVn2dNUl5YA5PwZDPu+V0H1y1Y2lAxP1Y3ufSOQzt48e8qb0DKWJLjkgd7
	 MROorboMoVY5wLxjvPHqyEvm4vTyukphkBS4PHrCeFplnChWftPh6d0wKxFkV1JLlGKae
	 780oyacw2UOMMSuo+lBXIDATRpAU6IpDe5Lt8j7MxudheiNxzh/uL1xIsxBTybNV/GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=knwKg5Af;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B9A8606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B9A8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=knwKg5Af
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b588e4bd7fso3548467c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 18:58:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796612339; x=1797217139; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KNCBLCsXhPszGVG/r8AKmbmWSQfkog0Bw/E6VKh1oR4=;
        b=knwKg5Af5uTEzwz8iJSMSg+XtP9Ix6Gd9dbGAbIQwZi9JsllfKzm2VXXEYaFs8jeHr
         kHDwrepZlaU60h2bv7a1BymgNvrWsR6+SZsQjn/Z7hfF4nFqWTJ1V2tCi8fne0qTlbOZ
         Ikfe/Umye0rDUS+UzaUqcSti7mzlqgXsV5nkYUOsJnGWP5/FFuXk9Ap9+odrpwt3Vm8v
         IFAXLgDwVqYatiJLoDJT9C8N0wLSqMl/ARyaMHIF6w0y/J1S5THPOZ4dvi/cHrNp9fqv
         jb60RzOxmezMv68UoT12iEczchniRX2hSGxZhrRlheSIyI2/oGxZ0zTDzweoaB/VYXRk
         R5hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612339; x=1797217139;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KNCBLCsXhPszGVG/r8AKmbmWSQfkog0Bw/E6VKh1oR4=;
        b=X9re4coGVfzNqDMEU3iURby8DXoFCGn5MsMQZAcxbRmYt1z1K8qDpkVTbEcQm3+YP6
         HYbN7M8CjqZN8CmA66/FWjk++ejXJWxNAQ8W43vzhBUorWuCtvdxXSTWaMAS4Ti7ACCo
         rIvFATC+g7dXGdG/S92+9DcVDkJBMxMmohSFrsvZ0EzEDOLLKshcwWU0KuBu3gOKe6EB
         KnRVw3d/Jd3Ly7O9ozVtjJJ2Ue+rzmAfUPyskNAO/aWYqzB61Z0/1QxtIScJ4aPaSAXL
         E8LNHyQjgm779Yv+ivxTK/5fg5vXuEoeSSGojq3r+CSnmoUxT5yB9VyAbv8W1EBSSYLS
         vH/g==
X-Forwarded-Encrypted: i=1; AL+hErGpC9CS8iI7N54+xHaZil81BwrJ5wjBYYgWpO+9Q+KPNIQ8nNIdkFUaTCWrux4khVBx41rCpmtCShzkQ+k=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Bol8vYPqBAZZClhfkRyxw/bCokoTBeJec0FWcXRiZvQSXwU0e
	GwxKFMgI5DAv6gntUnn/Vz7K3El21w7YQnRf0OI5pGeA7ChjyHDiwTf0LgFnDjkU+3uPN8f6KNw
	FeOK2FiUg9w==
X-Received: from dleb20-n1.prod.google.com ([2002:a05:701b:4254:10b0:1b5:3444:f158])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:4591:10b0:1b3:ad63:b9c2
 with SMTP id a92af1059eb24-1b5d7127a23mr8401447c88.22.1796612338460; Sun, 06
 Dec 2026 18:58:58 -0800 (PST)
Date: Sun,  6 Dec 2026 18:58:02 -0800
In-Reply-To: <20261207025812.925633-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207025812.925633-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207025812.925633-7-irogers@google.com>
Subject: [PATCH v2 06/16] perf test: Install shell/common/*.sh and
 base_report/*.txt non-executable
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	Jakub Brnak <jbrnak@redhat.com>, Veronika Molnarova <vmolnaro@redhat.com>, 
	Michael Petlan <mpetlan@redhat.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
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

