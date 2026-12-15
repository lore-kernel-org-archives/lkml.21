Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374470;
	b=X1sixAVYQNRByOZBkxRgLE+V6goZLGOfYoTLr6fVQEoGbjKN6uvxxCLiXbDxjDVaK8bI
	 8c7IVdui5OU8NovQjAe+wTPyfs+hyXNJUFTkfWCCCYgeTQotVxpaMVtQ1UKKRDCMwo0cD
	 3gjCt8w+6n7KLInrO979NTPINvXo7U4RfBteNGp6gwchIyEgcrHbrw7NwEMyJCLO3reTq
	 rmHPK8OkeY5XW9u+PYf+7mNEoZokmayr8ca/v+rwFB4fxXXhrZCnQn3M5VwmbJEc8oddu
	 hXBxgwv73rFFvWmzWe2I/Zo8Vg21R3/Y5nfBfun2O38YNBiN7U+jSjHYxtY55cSdttQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Gt0yc9uFNCisTECz2HuW51RfkryrjhlnkLR9Gck/urM=;
	b=SdZZYyZ2AiaXcQ+t1faXCIBxN+ev8+rO5PQJAxfk1X8VRi6n26CfFi32+6mPX9Y+0DrD
	 hf0dLPTJplB9l/Y7vmedk04aY07ZrRi1xvxSpC4ujXTqvEa+stRYdPDXqA5QXpLdkdmkM
	 X+O+Za5TU6gyGYv3eCBKDMvy0ljXKI3PjL+pTzROXqyip63Yf9RdhygbEPvxhHDhKbeH1
	 fYglFb+1nAEE9umEuXrUw3AUkOgsyQRKF2fbhs5QfIv5eE1IJz+xESEAtW3OHjyH/bkMn
	 cr68Sy6FawlkoPgvDjqPKx1/kJ16U/lQb+8PteJs4DabGqWAsYa7b6TzYO1Lbr+vAuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IgmGWswu;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A89A4606A69F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:41:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A89A4606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IgmGWswu
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-863475627f7so1387445a34.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:41:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797374468; x=1797979268; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gt0yc9uFNCisTECz2HuW51RfkryrjhlnkLR9Gck/urM=;
        b=IgmGWswuKFBetSqvI2+0+zoNI8VfjlxTDNCvkFGX6+ZDxmzYZ4TpAG0uB5crzpPRoS
         /PDHRzWQyd83oUkJaSK86LN1yd2TNLvtik2C42BXT/SwAvKEBt1gDz1Jjo1chZk4QPeC
         twfgqwjqkJAVKOqJo3447wwgielP6QuiYvF7X6pte3YDooUO3TZxhHtDepIDuTQH+tj8
         pKylvL9coeA4phI+aAKIUNDy9oRDvENvUjgKv+sCIGND3Xo01YBfLkyR1NfOVTGbzTdc
         feT1hQaHg2aP4AOM3X/FsVchFdUqMExg08spXIciYsTjhBSF7Ggx3WuFeA4CdIi7bXcf
         wIZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374468; x=1797979268;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gt0yc9uFNCisTECz2HuW51RfkryrjhlnkLR9Gck/urM=;
        b=nNqEEJkswZgipE/yS9QWGqein1qkONjo2iAMGUCLMiFthR4qR4F7Uq1298nFlRuED2
         CGIfHco4KNWLbqDVmwZOIY+ooRg+5i/ldEuVC3N5C0vkkxkFOwNS3/ZPWH3rhAv5Swt3
         64dJpVcdCr4hexJboh62PKuviFdgG3bRCsrPQoTHSpMBl8RpHZWIlvOXcQZ4uaBVPh4S
         2ToYF7XkUiRQ+ncHmIGEDhI6AXR36B3LV48+jyBmU0+DzRcLazDsjUDgz2Cc4oWlH4ir
         eWpWtaAyTH+7cl6NgWsZhJaJc5VYn5STtxIhubqcePRAuZ4o2wt7v1vwOyjvQCKnPHGC
         5DRg==
X-Forwarded-Encrypted: i=1; AL+hErGjOE0dHHYtsFVrikDuY+uN/Uj9ux99we+RbjW3CTu0lel59GIHGGZyHhuCADIOcNRod8sdjxRZVX0ScVw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQKoDArPkNLfHiEyFP17KgLY1Bmaa70/wvuuIxPjNtwfl/Va4n
	ARP2Ok8y6tikFDPGAtG2XEQo16tdQ6ChDwALLVTKGd0IKVnyKFlbZkm3UXhJkTlaNIiax0MC5Ku
	n2jcC5KTZ0A==
X-Received: from oovx17.prod.google.com ([2002:a4a:e791:0:b0:71a:ef5f:73d])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:c3ca:b0:71b:87ac:6ec8
 with SMTP id 006d021491bc7-71fe5292f6emr162035eaf.6.1797374468453; Tue, 15
 Dec 2026 14:41:08 -0800 (PST)
Date: Tue, 15 Dec 2026 14:40:55 -0800
In-Reply-To: <20261215224055.2181602-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215224055.2181602-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215224055.2181602-3-irogers@google.com>
Subject: [PATCH 2/2] perf: Annotate command and test structs with __must_init
From: Ian Rogers <irogers@google.com>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	linux-perf-users@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Annotate mandatory fields in struct cmd_struct (cmd, fn), struct
test_suite (desc, test_cases), and struct test_workload (name, func)
with __must_init to catch incomplete command or
test registrations at compile time.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/perf.c        | 4 ++--
 tools/perf/tests/tests.h | 9 +++++----
 2 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/tools/perf/perf.c b/tools/perf/perf.c
index d60bc929c257..9adc25bc6812 100644
--- a/tools/perf/perf.c
+++ b/tools/perf/perf.c
@@ -90,8 +90,8 @@ DECLARE_LIBELF_SUPPORT_STUB(probe)
 #endif
 
 struct cmd_struct {
-	const char *cmd;
-	int (*fn)(int, const char **);
+	const char *cmd __must_init;
+	int (*fn)(int, const char **) __must_init;
 	int option;
 };
 
diff --git a/tools/perf/tests/tests.h b/tools/perf/tests/tests.h
index 1cef7de18183..5c5eabeeec4f 100644
--- a/tools/perf/tests/tests.h
+++ b/tools/perf/tests/tests.h
@@ -3,6 +3,7 @@
 #define TESTS_H
 
 #include <stdbool.h>
+#include <linux/compiler.h>
 #include "util/debug.h"
 
 enum {
@@ -44,8 +45,8 @@ struct test_case {
 };
 
 struct test_suite {
-	const char *desc;
-	struct test_case *test_cases;
+	const char *desc __must_init;
+	struct test_case *test_cases __must_init;
 	void *priv;
 	int (*setup)(struct test_suite *suite);
 	/*
@@ -247,8 +248,8 @@ DECLARE_SUITE(vectors_page);
 typedef int (*workload_fnptr)(int argc, const char **argv);
 
 struct test_workload {
-	const char	*name;
-	workload_fnptr	func;
+	const char	*name __must_init;
+	workload_fnptr	func __must_init;
 };
 
 #define DECLARE_WORKLOAD(work) \
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

