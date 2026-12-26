Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798251690;
	b=t49amZC+MXjdqPn5S7n+dHqLJ3U9kk+LgB3wmY37lsZe7WoRen7B6M+EnJqEZ/i7xIbi
	 d3Jw6h5tcS1psZk4liN5Ldj50SsiUzre6QPpheL+cJgSpRQC0WfNJCwWOF1ehU7K0fonM
	 wYw2/rWvjgPFS9m08y9AkskIJEiqO+p3TUfz9gdwA2OlQsSMK4PCGVaM9NUbWnTyFV6cC
	 OQvW5Gd6VLyALB2UqhZaW3vwCTu+KRc5xDcKbc8L2xR8wiBHgNs68jIt2WQzurF+5uFfo
	 aqy+PqPKF5NqrZJjyq6LP7d5liOIH7a2qHVKUc/WNzET0kWUOYzVnpSwYqAFJ0ASo4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798251690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=x2v9hlipxBSshEacRahQkwzuil6HjZZD2agLAWOECuw=;
	b=P3SvzyMKhgs+1I1HBldRRl9EMTL8IEsXTGCF3sYU2L30LiLVD5sjMzQp/Nkqo7YWNrEu
	 ycu05FsZYbyNEjbKZEHIeMDYC39s5kwsX0UsQT/urpPxRXYAp5XdpQg3kjT4ddTnJ03SI
	 2adbbYS7o0kobS7OhySrGAfjW+MycX2DMbW5FFRbq4xgoeKS6n/SEFKiaUdM2iS9wrAi5
	 15RlxpKpE56Rla8ZpR6yWWDgKKR9gp5sy4BCHJNvoR68NxBqDW3f9l0JVs8bT7RUliXDR
	 0fSen/KSpnIfiGoCLuOuYWbsKSReMD42x06uEMrC95YO89apTtg3ZoniVCmkhTkuYeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b+Hf3uA6;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21A43606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 02:21:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21A43606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b+Hf3uA6
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so1789728a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 18:21:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798251688; x=1798856488; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x2v9hlipxBSshEacRahQkwzuil6HjZZD2agLAWOECuw=;
        b=b+Hf3uA6LNbeGmCj8v88hWrq39QPQXkgBnMJlQFBSByaoIMF1JvDdy/IoVlNAhvUqX
         FQIZIxx1Vta26XTuwimso4Xyi1BmwGGWBPOWHXY+8QMm6geBRX/eV/FMAJfRnWjcDBTn
         K9lrO/lah5a5kMr+oGgGvhqvPFkbpQcbinvc7f8M77lXhu4a1gV4+u7FuuX1vEwvkDUe
         lBcQ+WQVHKA/4c9QEIN71R9qvmxfKi7n7+syBEhyjLOwMdLxPwo0vIqCzb/doPL/9j94
         YFKdCI0nr4gGNsmtlFQgvwk7rJWw4XPlDbDWnEpTUtIXrmtdvyqVjoT5lNliFJMQKy/q
         ToxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798251688; x=1798856488;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x2v9hlipxBSshEacRahQkwzuil6HjZZD2agLAWOECuw=;
        b=fz6nBLw0VP/yCSj+MPnvgrrEBNIPQDggFSRCIUr/jhKL1F4JAuekyF/RxvErdsLJZk
         02LqdFoqn1VybEPoxtlirPmN7eKdklA2Jk7zQmI381H3Oyi/tYTejSCrzY4jszzIplui
         jfXUHx00z3juqcJ3P167SF9bx6ewSyXku/f7Z5vYLnIuMpnprzqfkb65+yW2sEiL7/fN
         vmMFGRPjFRnp6XCn6ZPspI+Bkz+0PCjPUXN7i5jQo6hq8GYy+GodjhMT1BiG8K4LLf+G
         fGZONi9Zd+PCbhJgafWhDr9xJQ/ZN20NT3Awl8XuhPguMnL3hfqTXfh+zi7le+zPq4Of
         /7Tw==
X-Gm-Message-State: AB4q+uFVc93+gUcfSj96a52/gSnkBd+6YxinpfRaJ+aqKpFI1El4q77i
	M6YXRfm7gCAHV4tI4PY83j51cmsf/jdWcnwxwnCxPsnZ0GBheouI7SWJLvMsxw==
X-Gm-Gg: AZFdTZfKXgelb2ruXJ9NKUBDQRgwVpI3sxw8XZw6YPXRwtKZMJC3v7W9O0PAekJng1B
	jcauw7ns1m55BQwXVjX2GFdqUchrAd4QpEvF6WIcotfgVcdpHiQ404U2Rigd08P6UjDZVc8sSxS
	EaCvfk91hDYDL8fEzqV1sWlXNkLZvm8lGR3Q6md6qtOSdPRlczWVadUUNTst/LD7VsOdCCdS5aX
	ZfOBZjjT+7eCpHKxNPzwmsFwdsiQi7WWhU2jqx6rrzf5Kyo68VYLhEDbAfF3h+v3Fy9uhxRkMP5
	t7r+nWmfRCjoLFgMl1++DfqZvhJt0lJGpsFg+qqYYNpoHR3VQdsw95z4z2b1LfqaTIfmV/Sk7Ua
	hM3TsjCQHmjhk/yzOebII29qeNPXfW6hqIEHsRXJkUX+2qdc5UC8z6VY+26IHgBHaU988PEP2PX
	s9sKscbzC/kqhw/TK0k5HRvkPeK5WnRLJsYXc1r/loRAOPL2WKF5TUm4FEmNhAcRydlDtZv1mtd
	KszaDPolxmSxBkvXgIJoKV5nD71yt5Uzhy/7NSaZKHLlv/JoqnFcwCPE6CElivDxys1RUwLV/Wc
	ZR9xQpIyhsVolVQARVJ8gCqNcx3aeHy2ZRPudvLRnRIPcLbLrjnP+5ecxchaOnZrjxykCPZq
X-Received: by 2002:a17:90a:ec8f:b0:3b9:b6cc:7f88 with SMTP id 98e67ed59e1d1-3bbbb6b7824mr11019123a91.53.1798251688354;
        Fri, 25 Dec 2026 18:21:28 -0800 (PST)
Received: from example.org ([103.197.30.140])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c41db686sm32617496a91.10.2026.12.25.18.21.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 18:21:28 -0800 (PST)
Date: Sat, 26 Dec 2026 10:21:21 +0800
From: Jeffy Chen <jeffy12354@gmail.com>
To: linux-kernel@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Subject: [PATCH] perf tools: Stop embedding source path via DOCDIR
Message-ID: <ay8koSS1PXOMEbVH@example.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

DOCDIR embeds the absolute kernel source tree path in every perf binary
since commit 84cfac7f05e1 ("perf tools: Set and pass DOCDIR to
builtin-report.c"). It is only a fallback for uninstalled runs when
perf_tip() fails.

Drop DOCDIR, srcdir, and srcdir_SQ, and derive the fallback path from
perf_exe() at runtime. Installed builds still use TIPDIR.

Signed-off-by: Jeffy Chen <jeffy12354@gmail.com>
---
 tools/perf/Build            |  1 -
 tools/perf/Makefile.config  |  3 ---
 tools/perf/builtin-report.c | 17 ++++++++++++++---
 3 files changed, 14 insertions(+), 7 deletions(-)

diff --git a/tools/perf/Build b/tools/perf/Build
index dcba5ba55..035f1b61a 100644
--- a/tools/perf/Build
+++ b/tools/perf/Build
@@ -54,7 +54,6 @@ CFLAGS_perf.o              += -DPERF_HTML_PATH="BUILD_STR($(htmldir_SQ))"	\
 			      -DPREFIX="BUILD_STR($(prefix_SQ))"
 CFLAGS_builtin-trace.o	   += -DSTRACE_GROUPS_DIR="BUILD_STR($(STRACE_GROUPS_DIR_SQ))"
 CFLAGS_builtin-report.o	   += -DTIPDIR="BUILD_STR($(tipdir_SQ))"
-CFLAGS_builtin-report.o	   += -DDOCDIR="BUILD_STR($(srcdir_SQ)/Documentation)"
 
 perf-util-y += util/
 perf-util-y += arch/
diff --git a/tools/perf/Makefile.config b/tools/perf/Makefile.config
index 576afb8eb..2ddd863cd 100644
--- a/tools/perf/Makefile.config
+++ b/tools/perf/Makefile.config
@@ -1261,7 +1261,6 @@ template_dir = share/perf-core/templates
 STRACE_GROUPS_DIR = share/perf-core/strace/groups
 htmldir = share/doc/perf-doc
 tipdir = share/doc/perf-tip
-srcdir = $(srctree)/tools/perf
 ifeq ($(prefix),/usr)
 sysconfdir = /etc
 ETC_PERFCONFIG = $(sysconfdir)/perfconfig
@@ -1295,7 +1294,6 @@ tipdir_SQ = $(subst ','\'',$(tipdir))
 prefix_SQ = $(subst ','\'',$(prefix))
 sysconfdir_SQ = $(subst ','\'',$(sysconfdir))
 libdir_SQ = $(subst ','\'',$(libdir))
-srcdir_SQ = $(subst ','\'',$(srcdir))
 
 ifneq ($(filter /%,$(firstword $(perfexecdir))),)
 perfexec_instdir = $(perfexecdir)
@@ -1362,7 +1360,6 @@ $(call detected_var,perfexecdir_SQ)
 $(call detected_var,libbpf_include_dir_SQ)
 $(call detected_var,perf_examples_dir_SQ)
 $(call detected_var,tipdir_SQ)
-$(call detected_var,srcdir_SQ)
 $(call detected_var,LIBDIR)
 $(call detected_var,GTK_CFLAGS)
 $(call detected_var,PYTHON_EMBED_CCOPTS)
diff --git a/tools/perf/builtin-report.c b/tools/perf/builtin-report.c
index 8ca54463a..b5b18a33a 100644
--- a/tools/perf/builtin-report.c
+++ b/tools/perf/builtin-report.c
@@ -50,7 +50,7 @@
 #include "util/auxtrace.h"
 #include "util/units.h"
 #include "util/unwind.h"
-#include "util/util.h" // perf_tip()
+#include "util/util.h" /* perf_exe(), perf_tip() */
 #include "ui/keysyms.h"
 #include "ui/ui.h"
 #include "ui/progress.h"
@@ -59,6 +59,7 @@
 #include <dlfcn.h>
 #include <errno.h>
 #include <inttypes.h>
+#include <limits.h>
 #include <regex.h>
 #include <linux/ctype.h>
 #include <signal.h>
@@ -669,9 +670,19 @@ static int report__browse_hists(struct report *rep)
 	path = system_path(TIPDIR);
 	if (perf_tip(&help, path) || help == NULL) {
 		/* fallback for people who don't install perf ;-) */
+		char exe[PATH_MAX];
+		char *slash;
+
 		free(path);
-		path = system_path(DOCDIR);
-		if (perf_tip(&help, path) || help == NULL)
+		path = NULL;
+		perf_exe(exe, sizeof(exe) - 1);
+		slash = strrchr(exe, '/');
+		if (slash) {
+			*slash = '\0';
+			if (asprintf(&path, "%s/Documentation", exe) < 0)
+				path = NULL;
+		}
+		if (!path || perf_tip(&help, path) || help == NULL)
 			help = strdup("Cannot load tips.txt file, please install perf!");
 	}
 	free(path);
-- 
2.34.1

