Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797210458;
	b=X2tEiUMhNWjvPCPLR3qFY8FksyNIaP+1Q0SOjL77K6hecU5XA7t+mXQFDDdzq9Xef//M
	 oEfSbrYOOis1cggG+sMPWTen58gj62mlvYihXw3l7eLp8MkbdFfNKWYoACppk+tNbisjP
	 jVea8YMTX0n7MhT5wA9AU/7FJonFnEsCfQe2veZXp1QBxyaIG0+scBqF0AE2FXgSJE821
	 oj8FFHSBha3oeIgNFRi5wwQpHnqXe1uvvK/jfW7iXfRcCHfWyfB2MOgPnKq7OTQzy9/IM
	 J1qLBJyDyVYerAOTZPfE/yILhkfIHlDooPPV0qmlJam5DidmGsnYTZxM2IJaDa1Vfgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797210458;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Content-Type;
	bh=Ner1nScAe9FUAu1cL5ZNVqXSkq0TQ5yY4M9lAiA9yNw=;
	b=fz+OCf5iva6DEAh+BmNoMAiVgAOEYFMoaNaeWJea73Ads1S4ju5Z/QXpA2vT6dNGEIxm
	 x544W0QFPLSiSVwA5uCZDy/PEGVWVYOd5BXXFreJRrbF7hnhJTpHlubYXqR2GUPtLsPBl
	 mGpyS8KpxtN7HtHQJ5R0fJ6HLGWYj9daXJX4ElBCZQFsjXk22nZjFfmR6h4eFN3gKMntw
	 gYROCjp+rVBLqJLQaVX2Qqfkz6CsqUFCrTP+FK712UgHDTJocYd7+dPX+QcnP/ICw1v7I
	 lpLctW4hSYi7CHBThatrGb+q/aJ4pki6X05GI1CT3Rg0t6/wSdHW3t6+iee/gUjTlOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aCf5afUv;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5D4C606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5D4C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aCf5afUv
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386c3309469so5374733eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 17:07:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797210457; x=1797815257; darn=vger.kernel.org;
        h=content-type:to:from:subject:message-id:mime-version:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Ner1nScAe9FUAu1cL5ZNVqXSkq0TQ5yY4M9lAiA9yNw=;
        b=aCf5afUvHXdN448NPsuF5pech32F2Mq1VvpoyEP3pHGZcP5IAis/Dq6sXhFkVv/Om8
         sOgVhSHATXG8jb5vVIQwWBE4sy34MzsK2Y8zTPpeGlyRrm7Vjr44Sqdpp5yaomrkAwOx
         MPNMOmvOs5UIjacTJKSLpVaEvqwmGkZB54qOb+naYtVCmfuoNLBhnAxxFlXllY4T08Iy
         w92gTVf71iKqsckrlhCBf7zIBDwrnSvOsHv2Wfec+AOTSG/Qaymydl7HPrFKdOPzjU2M
         ImtOMBMvep44RWfboCIsqIcgQk8Obk9on4W+StH94yoJHBySa7yUmMUVq2sgphkoKxVu
         EeRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797210457; x=1797815257;
        h=content-type:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ner1nScAe9FUAu1cL5ZNVqXSkq0TQ5yY4M9lAiA9yNw=;
        b=0RbFcI2cW0aj+brR/9F0nlf/CTpf9mDVxxlwCeH2LYJW8gRxItbU1VkEDCLARe0FDn
         sdJFytOWzXM8k66prmFqn113APQGnov1mXmGy5+VgtmV1wZDDe3vR+dZuZkMPfovyxzC
         eiLUtr0AQdN3fwB6q0euBhikBPz1UTkgt7lZrGMk67cmBob8NfOb3LQ47fQx6WUoutPr
         SwFeFk6hqkqvyQXIqXaTwfXtPqd+sEw9T00WWFH/U5D5E6SOOCdzCYSjsfQQIBnNKZKo
         AbSbSj7j/ZcwYf5kqqb+O21XLpLxQm0sVau43ZE02GSzk3uLH3M6ptUbCGebPM4M9Ngy
         IElg==
X-Forwarded-Encrypted: i=1; AL+hErG5Vpmm7qRThT36kNoeY3XWuFPbCWct4Ba3Y3xQAv02eyGKT8ZQXGuM4zNxuDz2QD7EJBN1ACEPyidhWzY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHLvCluJr+6csoOHwEDz07lnwGexREVbEcMqh49uHWNLIcxqh6
	xZwU/93+gbBihRQ6NYwdqMQCFYxVs5Q+UsKJ53CKTPawLrjrbq2TsPexcIx6u2kuZbbUemtt7Mr
	WjX8ks5C6jw==
X-Received: from dybgv17.prod.google.com ([2002:a05:7301:2311:b0:387:69ff:6e29])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:1922:b0:385:cbc5:7eeb
 with SMTP id 5a478bee46e88-389f634056dmr6804389eec.15.1797210456637; Sun, 13
 Dec 2026 17:07:36 -0800 (PST)
Date: Sun, 13 Dec 2026 17:07:33 -0800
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
Message-ID: <20261214010733.183032-1-irogers@google.com>
Subject: [PATCH v1] perf python: Route libperf logging through perf's veprintf
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

libperf initializes its print callback to __base_pr(), which prints all
messages (including LIBPERF_DEBUG) unconditionally to stderr. While
tools/perf/perf.c overrides this via libperf_init(), the Python extension
module only called perf_debug_setup(), causing noisy "libperf:
mmap_per_cpu" and "libperf: idx N: mmapping fd ..." debug output
whenever a Python script calls evlist.mmap().

Register pyrf_libperf_print() with libperf_init() in PyInit_perf() so
libperf messages respect perf's verbosity setting via veprintf().

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/python.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/tools/perf/util/python.c b/tools/perf/util/python.c
index 7adf914da646..c43d97590519 100644
--- a/tools/perf/util/python.c
+++ b/tools/perf/util/python.c
@@ -13,10 +13,12 @@
 
 #include <linux/err.h>
 #include <poll.h>
+#include <stdarg.h>
 #include <sys/stat.h>
 #include <unistd.h>
 
 #include <internal/lib.h>
+#include <perf/core.h>
 #include <perf/cpumap.h>
 #include <perf/mmap.h>
 #include <structmember.h>
@@ -5500,6 +5502,12 @@ static PyMethodDef perf__methods[] = {
 	{ .ml_name = NULL, }
 };
 
+static int pyrf_libperf_print(enum libperf_print_level level,
+			      const char *fmt, va_list ap)
+{
+	return veprintf(level, verbose, fmt, ap);
+}
+
 PyMODINIT_FUNC PyInit_perf(void)
 {
 	PyObject *obj;
@@ -5540,6 +5548,7 @@ PyMODINIT_FUNC PyInit_perf(void)
 	/* The page_size is placed in util object. */
 	page_size = sysconf(_SC_PAGE_SIZE);
 	perf_debug_setup();
+	libperf_init(pyrf_libperf_print);
 
 	Py_INCREF(&pyrf_evlist__type);
 	PyModule_AddObject(module, "evlist", (PyObject *)&pyrf_evlist__type);
-- 
2.56.1.987.g2ec0ab4260-goog

