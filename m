Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797285292;
	b=fbIATBsgWBW6//6WLJG88QV2UzFgIaCwAYDOxUMdeHs80MLtDfNxGwh+rlaL/QEEvMUY
	 7Ad6hRIUe/AjrVo3JPcCrks4bWPDq/8VZ64vYhuVMhicckCTrS6nvzVmkFI1eXVP5aUYT
	 Nt3h3D7LN9/pfY5Idnz82vvQ1hPINUBog22fgraxKlQb1nExNMsfpSySWbPaBzaMTBHu2
	 K/nxsXFJ6r4NV/VgOf9sxy1VO1NK2dnQ+FGG3/pZIougU9oLUCFwkX+Sm4FO9BLFms4tN
	 huvlp3RzOBpXm6X4ROTizrLYY3JBseAhH5cm58oBEh7fD3kaWgXdixQ4m5cZ6vscdaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=u8TZwCX+0BOT/VoB7RZsD69rlI4vZVMYwl8dwM3vgY4=;
	b=ngLhTd3d33iZmK+gYjIq/858gbZmN/CGEjjobxda6TiDxs4/4n8Vc3eRhoSKEYTeqlD5
	 YJ1B7XpFxC/DWijlIjZV0tZ9TGZWR6hiWvzZfBzcWeqiPQi56M0w+GvrlUz3ZqdDk08ma
	 Jcjl5VWQ61NUPYJqyXqXToC8L9wG5wDs5Rx92VaoaQq2IyTsP3azQyAtxGpSZSwFNnKpE
	 GdMDBtknJAZApbpy2qXd/mtBJVcwgxwHvrv6sskKk6DaL9wqm2DfWf/SM1UIUv311pqMH
	 5FHnap9UZCEk+vCGCtiAuyPHApKWEwvcCLZTgDoiJkXSGvZKIVVMapn0vPh3z5xileQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GtKOTq0u;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F4A1606A336
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:54:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F4A1606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GtKOTq0u
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-384c78aa0dbso29489eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:54:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797285292; x=1797890092; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u8TZwCX+0BOT/VoB7RZsD69rlI4vZVMYwl8dwM3vgY4=;
        b=GtKOTq0uSkF37VLuJcilm1nUHldgvQgQlsm/J5F+4mgpb7CV0UXOTQ+12qynSJg7Fw
         PHFdWOUEXpoq2fqVHNGu1lzw3XNZr/35jXWylBvu1LUPXGtUu3zA3rCCNYaYp1I1tczD
         fVDW9pZZaV5glcd1Z+8mfUrMLRDm9RDVSzdzuKwaBNGf+sSB8qSotg3t1X/xPcilyW7U
         OubgbnQCcB3iejZKLQ+GKU+P3LALwherBNSyTMyHCmuE+sIPivXtrvfthVHjltYc2s8m
         XuUZqDVAPHxN5IG5SYxXO9jHbjOZAhVYH1nMv1RJKwBwnl8ylLr0F8A8CAqoB7ic0OIB
         UQ/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797285292; x=1797890092;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u8TZwCX+0BOT/VoB7RZsD69rlI4vZVMYwl8dwM3vgY4=;
        b=Fh2MCzY/t1VNbt4rhrAjTisqex1OGz/HemYIwPG/LyKpV8pXq0sIJNeFlBPxUEZw+A
         +aGEX6sukB7BMpGb0OYK/V9XExt97gPsDzLWwJkiItU6rzRx+RryXvdiqVq/R/3yGW2r
         jZaUCULAtBvQJO2HRSdBE0FfLX3G+Su2DSU8B0teiv2g8/lB0WFejGAdgkEEdE6Q4/Ql
         fzHBf7ygN9XGkMb1INZY01JOP2verv55iaCWQCL5b0u5u3ycXZfXPDLMuQT/5KYB42Gz
         NH4n5vxPneV55YowRh/mrjoJfmmSFaaCY51obzOfafCIcA4qE1fHL9jeQ+1XFWNADxu6
         5epA==
X-Forwarded-Encrypted: i=1; AL+hErFnefYNI6Xa17FEcIzXqHHoioeFxELzrHVgJ4UMN0lwYtUGwc+qapJSj0F5tMvukCjaABazjpGKSTJaEPI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcO8P6MdCsWFf5cdggjojVcyQ3slVzZXLKVC2h8chonzmWNsQv
	+uItyC2wBVKPTrq45gohO5bEzdfiTHTAuhTmERaWJupeb1pVIm1rFJkWL41RokYvolcbQQdlXw7
	obCOw38wbaA==
X-Received: from dycmc9-n1.prod.google.com ([2002:a05:693c:2209:10b0:386:b9bf:ecab])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:7304:b0:383:1bfc:f1c0
 with SMTP id 5a478bee46e88-389fc98423fmr8347451eec.32.1797285291257; Mon, 14
 Dec 2026 13:54:51 -0800 (PST)
Date: Mon, 14 Dec 2026 13:54:43 -0800
In-Reply-To: <20261214215445.1896086-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214215445.1896086-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214215445.1896086-2-irogers@google.com>
Subject: [PATCH v4 1/3] perf build: Add libnvme feature detection
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>
Cc: Christoph Hellwig <hch@infradead.org>, Daniel Wagner <dwagner@suse.de>, Yuzhuo Jing <yuzhuo@google.com>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Tomas Glozar <tglozar@redhat.com>, Michael Jeanson <mjeanson@efficios.com>, 
	Dmitrii Dolgov <9erthalion6@gmail.com>, Alexandre Chartre <alexandre.chartre@oracle.com>, 
	Leo Yan <leo.yan@arm.com>, German Gomez <german.gomez@arm.com>, 
	Anubhav Shelat <ashelat@redhat.com>, linux-perf-users@vger.kernel.org, 
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Introduce a feature check for libnvme using pkg-config so that the
tool-provided NVMe PMU can be conditionally compiled when libnvme is
available.

Add libnvme to FEATURE_TESTS_BASIC, FEATURE_DISPLAY, FEATURE_PKG_CONFIG,
and test-all.c so fast-path discovery and individual feature checks stay
consistent with the pkg-config flags used during linking.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/build/Makefile.feature       |  5 ++++-
 tools/build/feature/Makefile       |  4 ++++
 tools/build/feature/test-all.c     |  5 +++++
 tools/build/feature/test-libnvme.c | 11 +++++++++++
 tools/perf/Makefile.config         | 12 ++++++++++++
 5 files changed, 36 insertions(+), 1 deletion(-)
 create mode 100644 tools/build/feature/test-libnvme.c

diff --git a/tools/build/Makefile.feature b/tools/build/Makefile.feature
index c010049d9720..3a60cf5c5b08 100644
--- a/tools/build/Makefile.feature
+++ b/tools/build/Makefile.feature
@@ -73,6 +73,7 @@ FEATURE_TESTS_BASIC :=                  \
         libbfd                          \
 	libbfd-threadsafe		\
         libelf                          \
+        libnvme                         \
         libelf-getphdrnum               \
         libelf-gelf_getnote             \
         libelf-getshdrstrndx            \
@@ -144,6 +145,7 @@ FEATURE_DISPLAY ?=              \
          libdw                  \
          glibc                  \
          libelf                 \
+         libnvme                \
          libnuma                \
          numa_num_possible_cpus \
          python-module          \
@@ -169,7 +171,8 @@ FEATURE_GROUP_MEMBERS-libbfd = libbfd-liberty libbfd-liberty-z libbfd-liberty-z-
 FEATURE_PKG_CONFIG ?=           \
 	 babeltrace2-ctf-writer \
          libtraceevent          \
-         libtracefs
+         libtracefs             \
+         libnvme
 
 feature_pkg_config = $(eval $(feature_pkg_config_code))
 define feature_pkg_config_code
diff --git a/tools/build/feature/Makefile b/tools/build/feature/Makefile
index 359da8b98bc5..52ae95b6c807 100644
--- a/tools/build/feature/Makefile
+++ b/tools/build/feature/Makefile
@@ -25,6 +25,7 @@ FILES=                                          \
          test-cxa-demangle.bin                  \
          test-libcap.bin			\
          test-libelf.bin                        \
+         test-libnvme.bin                       \
          test-libelf-getphdrnum.bin             \
          test-libelf-gelf_getnote.bin           \
          test-libelf-getshdrstrndx.bin          \
@@ -148,6 +149,9 @@ $(OUTPUT)test-libcap.bin:
 $(OUTPUT)test-libelf.bin:
 	$(BUILD) -lelf
 
+$(OUTPUT)test-libnvme.bin:
+	$(BUILD) # -lnvme provided by $(FEATURE_CHECK_LDFLAGS-libnvme)
+
 $(OUTPUT)test-eventfd.bin:
 	$(BUILD)
 
diff --git a/tools/build/feature/test-all.c b/tools/build/feature/test-all.c
index 4a6890290f74..155f92efc2c8 100644
--- a/tools/build/feature/test-all.c
+++ b/tools/build/feature/test-all.c
@@ -150,6 +150,10 @@
 # include "test-libopenssl.c"
 #undef main
 
+#define main main_test_libnvme
+# include "test-libnvme.c"
+#undef main
+
 int main(int argc, char *argv[])
 {
 	main_test_python_module();
@@ -183,6 +187,7 @@ int main(int argc, char *argv[])
 	main_test_libzstd();
 	main_test_libtraceevent();
 	main_test_libopenssl();
+	main_test_libnvme();
 
 	return 0;
 }
diff --git a/tools/build/feature/test-libnvme.c b/tools/build/feature/test-libnvme.c
new file mode 100644
index 000000000000..3fefad70a680
--- /dev/null
+++ b/tools/build/feature/test-libnvme.c
@@ -0,0 +1,11 @@
+// SPDX-License-Identifier: (LGPL-2.1 OR BSD-2-Clause)
+#include <libnvme.h>
+
+int main(void)
+{
+	nvme_root_t r = nvme_scan(NULL);
+
+	if (r)
+		nvme_free_tree(r);
+	return 0;
+}
diff --git a/tools/perf/Makefile.config b/tools/perf/Makefile.config
index 576afb8ebfb6..128bccda466e 100644
--- a/tools/perf/Makefile.config
+++ b/tools/perf/Makefile.config
@@ -1130,6 +1130,18 @@ ifndef NO_CAPSTONE
   endif
 endif
 
+ifndef NO_LIBNVME
+  ifeq ($(feature-libnvme), 1)
+    CFLAGS += -DHAVE_LIBNVME_SUPPORT $(shell $(PKG_CONFIG) --cflags libnvme)
+    LDFLAGS += $(shell $(PKG_CONFIG) --libs-only-L libnvme)
+    EXTLIBS += $(shell $(PKG_CONFIG) --libs-only-l libnvme)
+    $(call detected,CONFIG_LIBNVME)
+  else
+    $(warning No libnvme found, disables NVMe PMU support, please install libnvme-dev/libnvme-devel)
+    NO_LIBNVME := 1
+  endif
+endif
+
 ifdef EXTRA_TESTS
     $(call detected,CONFIG_EXTRA_TESTS)
     CFLAGS += -DHAVE_EXTRA_TESTS
-- 
2.56.1.987.g2ec0ab4260-goog

