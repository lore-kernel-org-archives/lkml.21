Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798260122;
	b=RSCZRF5xj/lbizOAZLKZDv0FJJiln+NLWXE9CJNr+8+dWiegteE/refw6hi3HqUgTCug
	 y6EZz8G0wyAZynAHiP9ku2A0FibQhZpbQwp07oQmpnfJR7SPwF1lmvDzMEI0FlFCh+i1x
	 rjAQOHIgtMfLShgO/2zPQBpgcb337+JFqDdFbYOiY9TC91qQ0ltDrHO7mPMo5h9Hf/AwP
	 QYvyOgtvkZrKinsN0qax+NoNap//lOHM9/0M3Y42+Vmbo/V9aRvnyNs+8XqW2x+7EN0EO
	 nsLUZ/IZedD1gZ34Tjo5lo3d/QUKTezj+bz0RdM3RH5QNiKYGfxYbyvh5fyKf6Kspbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798260122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:References;
	bh=zIJ651g9k1W5lqIaVHSWpow0lhcUoMAUKj9wJjI82gE=;
	b=YxO5uffQ8UWUQZ9GDu3bHaGY29EwUAuA1W9zuta5gsDbQHElUd+nl+BSXc/Y3qmPk0C6
	 05mIXKfMvmGu99IzkznWGeruTFBX6hPnguJFm/RRT1SKGR+HgW23JEnuXCQN92JL/70rz
	 dV8XTq0zqCQ+NXKsF05ibzOdt01y2QGLNlvMgZfiRO+37LDYHrzjYNeWz9GTmbmgWVpcV
	 rCYt/GCVtcUCcoEI08SwjbCQaCENdHKUew49OIAOUDgVFLOSf/jxq9TPU3hQq8040Wps0
	 qwT8Ns5LeTDSbHvFWgcxn+9Gbzk0hvlbCpGHvXWzduoqJLKezM5RcxaBiv/8XQsZlZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mNHN48Op;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94411606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 04:42:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94411606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mNHN48Op
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f71743cfafso23603235ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 20:42:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798260121; x=1798864921; darn=vger.kernel.org;
        h=references:in-reply-to:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zIJ651g9k1W5lqIaVHSWpow0lhcUoMAUKj9wJjI82gE=;
        b=mNHN48Opekw/Kk7DPgdDXDz3k+otIMPXL9FLeD+P5sx4YSxo/RQ6wGJRCfJWX0/LNt
         LJa65l/GfpRcYcQyG2LUNEabdYITOT62fRr6vfgFSVhK35fa4VEm6z9rmItBYJUI4XJ2
         hz0/iolTqdlN56MOQQ1XPYGrYbUA4m2B47WevinAcWmWbIxEJE99zWIKB65DaDSkLDAV
         i1SpwfqBEkx9JzVrvfoG9zI5BXxNJAOGmPqIScUTuRsDI1XJ8u0awJNDrrmh8LwqUL8O
         YaO5xmP1sDl8fudEWhqiry6JR16d1+sx3e/CUT0QzO6At31WNexY6dEfWdLGM/m8I/5K
         wBBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798260121; x=1798864921;
        h=references:in-reply-to:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zIJ651g9k1W5lqIaVHSWpow0lhcUoMAUKj9wJjI82gE=;
        b=wfTrdAVWYF2/yc+R2aN6EAOhpiDg7ic5JhA0RKYixKRE2yRajZiNm20D3Trs9dGYYw
         C3B+TVFT8UjhiFEWbmXaJ2GAU0HlEmnGAGtZJAZMhNNf/WMIG3gIaPadJEubE2Fuh1XY
         Cu2vo8sc4SKRH5Av+KdSdYIQo+1tS05DlKxas0DsLPEJs1WOr7KCyCIQeFFROaHe8Gfy
         I2ruLiNAbaMQnpib+jYEF/+TAbPsU7vnJDqCwhiwd+PgriO2Ds9E8elPxiHmQryJRi/0
         xqUc4gy15Zwr5pMEcCCsh+tqNEIQrmQLwLZQRgFqlaMnyFksb6ydjAR39eoOvZcMpJUb
         CgiA==
X-Gm-Message-State: AB4q+uHW7RAOf8g+2BfAKHSq4hvqRiBOrF5W06mvNQ3q7zABIfsZvyQh
	VrjgKTalZlfhFN8rhbKSByRTrdUPwLW8ff0CUph6jpTuBbh0TawtomAl9Wxuvg==
X-Gm-Gg: AZFdTZctGmfbM8tBSooOkcMN8yYfhlvLIe5J0/0oH+N1EAYrTCvuWi7LJxtsCOkT2wl
	R8n47YtupV+foWH0pc14B8FW9d2JI0Qv6xOugr9grkf13RPvnG0hyLgwoR1+fYkCkYfxDGufN86
	MQIXIqZ6sgo0d9TFnlabLa7Q2+6wAqtZAejZghQXvJr6duvwvz88X1VEPNJMZzzMBsbSYUE16qQ
	VJhzbMhdKjdIKRyaLjilEFrY260jJpIsTnsLb4xSxwWV6jWPJMXOATAPL6A0P5CS5MVD0rR9szU
	hgQ0RQO/fNGHEh9joEXF75XeKjFtJBXcHkChgAwnTxgIVpf2ByRwq1TkfXg7OVRmlufYYDtyClu
	0ZGxL0pKhCHaizGVIhprRbMx0awidVVPVISNnGjK+bpw0D18RYJzzFJ7PVCU8TKv33CVMR7hmzH
	13UlqFysZpo0KP3D4Rvef6MWtqV5xw7bG4E96obl2HrpGV3Key+nUQxzh2+ZzZJEsYslf8xtiTI
	70LOplLMN8goTXmPVU5EU0twj3rcFMFPP5Y8yOlPWcaBOjS3raErTEPxQDF/95RlcwwFI6zl7vo
	8W0QeFSVpSvOupTyQP45JW1ja9/EYhhYkFYU5VD2F0mxbaKxRFM=
X-Received: by 2002:a17:903:244f:b0:2f4:2a5:ddb2 with SMTP id d9443c01a7336-2f772334c7dmr112497025ad.60.1798260120685;
        Fri, 25 Dec 2026 20:42:00 -0800 (PST)
Received: from example.org ([103.197.30.140])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212449sm140848225ad.25.2026.12.25.20.41.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 20:41:59 -0800 (PST)
Date: Sat, 26 Dec 2026 12:41:53 +0800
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
Subject: [PATCH v2] perf tools: Stop embedding source path via DOCDIR
Message-ID: <ay9FkYF8CcwF5J_6@example.org>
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
In-Reply-To: <ay8koSS1PXOMEbVH@example.org>
References: <ay8koSS1PXOMEbVH@example.org>

DOCDIR embeds the absolute kernel source path since commit 84cfac7f05e1
("perf tools: Set and pass DOCDIR to builtin-report.c"), used only as an
uninstalled fallback when perf_tip() fails.

Drop DOCDIR, srcdir, and srcdir_SQ. At runtime, use perf_exe() to check
<exe_dir>/Documentation then <exe_dir>/source/Documentation (via the
$(OUTPUT)/source symlink for O= builds, following tests-scripts.c).
Installed builds still use TIPDIR.

Signed-off-by: Jeffy Chen <jeffy12354@gmail.com>
---

Changes in v2:
- Also probe <exe_dir>/source/Documentation after
  <exe_dir>/Documentation so uninstalled O= builds find tips.txt via
  the $(OUTPUT)/source symlink created by Makefile.perf (following
  tests/tests-scripts.c).
- Pass sizeof(exe) rather than sizeof(exe) - 1 to perf_exe(), since
  perf_exe() already reserves one byte for the NUL terminator in
  readlink().
- Explicitly include <stdio.h> and <string.h> for asprintf() and
  strrchr(), and use !help instead of help == NULL.

 tools/perf/Build            |  1 -
 tools/perf/Makefile.config  |  3 ---
 tools/perf/builtin-report.c | 36 +++++++++++++++++++++++++++++++-----
 3 files changed, 31 insertions(+), 9 deletions(-)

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
index 8ca54463a..6a4097cc2 100644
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
@@ -59,9 +59,12 @@
 #include <dlfcn.h>
 #include <errno.h>
 #include <inttypes.h>
+#include <limits.h>
 #include <regex.h>
 #include <linux/ctype.h>
 #include <signal.h>
+#include <stdio.h>
+#include <string.h>
 #include <linux/bitmap.h>
 #include <linux/list_sort.h>
 #include <linux/string.h>
@@ -667,11 +670,34 @@ static int report__browse_hists(struct report *rep)
 	char *help = NULL, *path = NULL;
 
 	path = system_path(TIPDIR);
-	if (perf_tip(&help, path) || help == NULL) {
+	if (perf_tip(&help, path) || !help) {
 		/* fallback for people who don't install perf ;-) */
-		free(path);
-		path = system_path(DOCDIR);
-		if (perf_tip(&help, path) || help == NULL)
+		static const char *const doc_dirs[] = {
+			"Documentation",
+			"source/Documentation",
+		};
+		char exe[PATH_MAX];
+		char *slash;
+		bool found = false;
+
+		perf_exe(exe, sizeof(exe));
+		slash = strrchr(exe, '/');
+		if (slash) {
+			*slash = '\0';
+			for (size_t i = 0; i < ARRAY_SIZE(doc_dirs); i++) {
+				free(path);
+				if (asprintf(&path, "%s/%s", exe,
+					     doc_dirs[i]) < 0) {
+					path = NULL;
+					break;
+				}
+				if (!perf_tip(&help, path) && help) {
+					found = true;
+					break;
+				}
+			}
+		}
+		if (!found)
 			help = strdup("Cannot load tips.txt file, please install perf!");
 	}
 	free(path);
-- 
2.34.1

