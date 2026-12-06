Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583098;
	b=MIgr327hNIBrPs8ez0QXCYmUDd5OXPvhghRhE4qu5cKOcVLohf1hBpisGisFOr/jc8Ss
	 5kABkCTBBVVBZsckGyI3DiXHkfoQEPe1bkMLGWqI207cYNKzfc9fm/Ha3DtWid6TQo2kw
	 IyZE04uf9ZEcn1iYcfbW87RYWlN8NCr5G9/KJSe3fI7Uh/WbDhIjbYFuH/L4q6w6Gixwu
	 K6/q+zGzqVLDGU/9luoxGK+XJpMGNwdYe6WZXJPGO/TgiWZCeYsHBlimyAznwS4IDKclD
	 0GP24n9DBotbKZPkH3kGOy/ZLdYswA/oudCfnqJrQLsRspNx5avijSBRVqFFLoT67+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=pXwDy5dQQjYRXqqrnOeysLZ9KFH/kdG1XADzA2O4Fuw=;
	b=O9l/gFM4kHqt80w2qYYy1Orx+Jxu0bjUzQWtk1NvAUgrxrOOjpznv0/rKIMrDEFxIy6O
	 vDMjXU+qxiSxABivis1J2EXKtl8JzwqW1Rz7HDT47xTX1bXM92ggHhMqaZ+5Is0B/oUP4
	 TX114YhxiCNeGeG+vscby/7VQW1ohYQtcgcbPhFk6IAWIf7EkV1oOlQkL94MY3mDJNbfc
	 Y0eE3uAHMxxEQ+5UjnDgbCwYARaHQTFupzpqIX369hLNgDTi9qNtTXOrkMqDMTeNm0YAC
	 WkB8mpMHp7tLkh3VcAgma91rilY47e51v6pEFxtrSPFFg9pwhFUurvIibUCR2kqX+lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cLoweouv;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 169C4606A326
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 18:51:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 169C4606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cLoweouv
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b587df8d13so1255643c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 10:51:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796583097; x=1797187897; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pXwDy5dQQjYRXqqrnOeysLZ9KFH/kdG1XADzA2O4Fuw=;
        b=cLoweouvRUxMsgUha494iNMc2GviY8Mapxc4F9GozSAGJgzMDwRD/UIuLAoJSkyyKr
         EolAL4BiDs63Blcc81ZGb900KdnS8NtCsJOmVZwOntkA8iL43OLi0+ROVfui8qFOD9si
         top5ZUSGA/IdYcI0ZDJOWVWBmIhcsbrOgjpmlpi2EtKrC/hq/hSIsNR0AN+kPbMAuZKg
         i9N3MilZobmv+wsq1jVym8iITz7DiGaY4L9eJSuI5++RlnqOrymzbClPbilEc8OMYYWv
         QllLnKgkE3NuFQHKMIfBWHSUNj6FLogGa4I7s37lQsTDKCn0jmdUJ5jApnBT/KMldakf
         V1SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796583097; x=1797187897;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pXwDy5dQQjYRXqqrnOeysLZ9KFH/kdG1XADzA2O4Fuw=;
        b=CI+XeMtZRiE6OCGdETJBKrdoOU6qt0K6CmGQx0EmA+x+MpeNmnKM5oETjgJGI1Kfwe
         OHfS6WK9srQ6Xz0ETRzirYlXp5tbZK8BSlFmFa3OJgvUAMgIWgBT62Zy5oen+Q4BvYs9
         R20PacbshzIXOYSdD0Qfn7iP18nlGAZuspJVE4U4fNeE6+o6a68SVRtNCPrBUIKApKjM
         eQO2+gD1KUnkPwBAQB6kiLz0bA/QKa8tORPuaTrF7demCqXfnxBo8tXONEBP1YN31F++
         d4n3qeioy8OcZs9Hc3FQ4ZlCc1aCZgtpVhN/PlrEWdrq8d4XyUiJh3xHXVV8cjCRuZd8
         5gMA==
X-Forwarded-Encrypted: i=1; AL+hErHpglf0Gs63IxQS0+L5ps1GxGGDkmMyQMs3pHwlP0wngY2DhQAbQZGVLfmS6LJ+x1WejMgwXoYdjS6ZDto=@vger.kernel.org
X-Gm-Message-State: APuU4Z8wbZuiug7F4+NYDutwdopKuka+hMnuR8OKWkVyS2UjafRRtk8f
	MrCweRL0+ihLLu4juvUR6SzEDfhSnJchlLm9JXe8JaVBZ/faCzGXGwfpsgtg/df364hCrqo67Pb
	AG2OqnaMLpg==
X-Received: from dlfd1-n1.prod.google.com ([2002:a05:701a:c9c1:10b0:1b5:22d1:1ece])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:110:b0:1a9:4d51:8c33
 with SMTP id a92af1059eb24-1b5d710c25cmr11489920c88.18.1796583096782; Sun, 06
 Dec 2026 10:51:36 -0800 (PST)
Date: Sun,  6 Dec 2026 10:51:15 -0800
In-Reply-To: <20261206185123.4143797-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206185123.4143797-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206185123.4143797-2-irogers@google.com>
Subject: [PATCH v2 1/9] perf build: Track dlfilter compiler and linker flags
 instead of FORCE
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Commit 380b5bd2947a ("perf scripts: Add a coverage harness for perf")
added FORCE to both the $(OUTPUT)dlfilters/%.o and
$(OUTPUT)dlfilters/%.so rules in tools/perf/Makefile.perf so changing
compiler or coverage flags in an existing build directory would rebuild
the dlfilters. Because FORCE makes Make unconditionally run both rules,
all three dlfilter objects and shared libraries are recompiled and
relinked on every incremental no-op build.

Replace FORCE with write-if-changed command tracking files
($(OUTPUT)dlfilters/.dlfilters-cc.cmd and
$(OUTPUT)dlfilters/.dlfilters-ld.cmd), updated atomically only when
CC, EXTRA_CFLAGS, or LDFLAGS change (and already covered by '.*' in
.gitignore and '-name \.*.cmd -delete' in clean). This skips dlfilter
rebuilds on unchanged incremental builds while still recompiling when
CC/EXTRA_CFLAGS change and relinking when LDFLAGS change.

Fixes: 380b5bd2947a ("perf scripts: Add a coverage harness for perf")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/Makefile.perf | 29 +++++++++++++++++++++++++----
 1 file changed, 25 insertions(+), 4 deletions(-)

diff --git a/tools/perf/Makefile.perf b/tools/perf/Makefile.perf
index 4fc1932b5eeb..a794fe410954 100644
--- a/tools/perf/Makefile.perf
+++ b/tools/perf/Makefile.perf
@@ -788,14 +788,35 @@ $(OUTPUT)perf-read-vdsox32: perf-read-vdso.c util/find-map.c
 	$(QUIET_CC)$(CC) -mx32 $(filter -static,$(LDFLAGS)) -Wall -Werror -o $@ perf-read-vdso.c
 endif
 
-$(OUTPUT)dlfilters/%.o: dlfilters/%.c include/perf/perf_dlfilter.h FORCE
+DLFILTER_CC_CMD = $(CC) -c -Iinclude $(EXTRA_CFLAGS) -fpic
+DLFILTER_LD_CMD = $(CC) $(filter-out -static,$(LDFLAGS)) $(EXTRA_CFLAGS) -shared
+DLFILTER_CC_CMD_SQ = $(subst ','\'',$(DLFILTER_CC_CMD))
+DLFILTER_LD_CMD_SQ = $(subst ','\'',$(DLFILTER_LD_CMD))
+DLFILTER_CC_FLAGS_FILE := $(OUTPUT)dlfilters/.dlfilters-cc.cmd
+DLFILTER_LD_FLAGS_FILE := $(OUTPUT)dlfilters/.dlfilters-ld.cmd
+
+$(DLFILTER_CC_FLAGS_FILE): FORCE
 	$(Q)$(MKDIR) -p $(OUTPUT)dlfilters
-	$(QUIET_CC)$(CC) -c -Iinclude $(EXTRA_CFLAGS) -o $@ -fpic $<
+	$(Q)if [ "$$(cat $@ 2>/dev/null)" != '$(DLFILTER_CC_CMD_SQ)' ]; then \
+		printf '%s' '$(DLFILTER_CC_CMD_SQ)' > $(OUTPUT)dlfilters/.dlfilters-cc.tmp.cmd && \
+		mv -f $(OUTPUT)dlfilters/.dlfilters-cc.tmp.cmd $@; \
+	fi
+
+$(DLFILTER_LD_FLAGS_FILE): FORCE
+	$(Q)$(MKDIR) -p $(OUTPUT)dlfilters
+	$(Q)if [ "$$(cat $@ 2>/dev/null)" != '$(DLFILTER_LD_CMD_SQ)' ]; then \
+		printf '%s' '$(DLFILTER_LD_CMD_SQ)' > $(OUTPUT)dlfilters/.dlfilters-ld.tmp.cmd && \
+		mv -f $(OUTPUT)dlfilters/.dlfilters-ld.tmp.cmd $@; \
+	fi
+
+$(OUTPUT)dlfilters/%.o: dlfilters/%.c include/perf/perf_dlfilter.h $(DLFILTER_CC_FLAGS_FILE)
+	$(Q)$(MKDIR) -p $(OUTPUT)dlfilters
+	$(QUIET_CC)$(DLFILTER_CC_CMD) -o $@ $<
 
 .SECONDARY: $(DLFILTERS:.so=.o)
 
-$(OUTPUT)dlfilters/%.so: $(OUTPUT)dlfilters/%.o FORCE
-	$(QUIET_LINK)$(CC) $(filter-out -static,$(LDFLAGS)) $(EXTRA_CFLAGS) -shared -o $@ $<
+$(OUTPUT)dlfilters/%.so: $(OUTPUT)dlfilters/%.o $(DLFILTER_LD_FLAGS_FILE)
+	$(QUIET_LINK)$(DLFILTER_LD_CMD) -o $@ $<
 
 ifndef NO_JVMTI
 LIBJVMTI_IN := $(OUTPUT)jvmti/jvmti-in.o

base-commit: 114463420e8acafacaecc4f8caf15d544c3801c8
-- 
2.56.1.915.g69d5ec7298-goog

