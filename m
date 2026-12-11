Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796956190;
	b=OD0BvvH9iSQ1H3opm1bxqhQXZxbV/HELtF0Llo4w+Wi5FZJiZlZA1nEv9u4pE+UtDcDN
	 ObdyEEUo4k/9ehn/5+Ha7rwgkkC0TJK91ZJOwX9vrULYpsuZCo92mijS8XiMQHDLpTJ1B
	 P9m1q/Z3Qq4YeeydwKnMhgZx2GO9o2Te1a3vjG0rDcQHUohtjHf6pNuvbyMfiad1wQcrq
	 ix6BDFY5ahsOqfxSFGPsCc9+o/bfdFP9D9O1pFwrSLyrzMH+Z+0Ay/Mei1q7QTcfdU9uo
	 2vikptBqaLLAiMza/XnNNoEIyUbF5KtM3nYiS6+OukopqdpUivScXQbUcPS16biqTKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=sSxkvVSIxUmvFSKZfBSLxHJnBz7m82EEr0RtZk6B7zo=;
	b=15w+I81TTXuUVAJFDkiYGfLf7YV3t0XdaXZJBtRsh+nNUYtqb8ABkcQYJWE/mq5l8u0B
	 kfpL6fuzwf0/xrqEdksyTX1pw9yXjo26nS97CgArFUOt18EutnJcmkQ6hB1c7FCMflh3S
	 lbCOlCzFcb0g3Phpo+TkPGrW0QXgd9L/nsqofQEonx1kRFiBRp9WUDhXfvL5xo1Gw9I5r
	 7dW/RYoe7FOKqY8Ip/uCX74WxrdINe93YcQtvnkqws5LeHEJE1gnYhWDzOkxTW0iqteK0
	 rZ9qxMyrakxKAG+oDR28e1OSkDmtMgdga7OeQSJqNPp64jVKtRpcGlvc5BCpIPFG+PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bNINgtWo;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8246F606A33A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:29:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8246F606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bNINgtWo
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so736215eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:29:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796956188; x=1797560988; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sSxkvVSIxUmvFSKZfBSLxHJnBz7m82EEr0RtZk6B7zo=;
        b=bNINgtWo/YOOG6nhf1LrFMmv5Mf4gAW6eS0xwFGVX6bshRr7l7qfLCEceWk8SfAq+k
         Bbpl3Mv7B4uwpqFHO2ww56QKg/HhQGcZ/zdc6w/g9SEdDa+8kaZiROCdklqa7VKbUTpb
         7RUN21MJyZ/sXPiMP2y+jy5OQvnkilW36mGnfbDiXFZKetzmHvFR4ebTcolGGlsrxsUf
         p6nG/ahrxk/2Pv9su8OD/iw/+kg7LgMtG//0wiqmCrUa2hbdP5OJJ07Acu1yVTnXHxjY
         1pmf+Cdm3T4f023xBKD0rm8mwX3/5MBCgDn5xNwNUHDUQEF95WxM0YEeyX/8HQF6UrJN
         wIvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796956188; x=1797560988;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sSxkvVSIxUmvFSKZfBSLxHJnBz7m82EEr0RtZk6B7zo=;
        b=ny4NOApfMAfnmb7lAV0wE4byCndZ6OjcXKrWknz7wpNypSPch09udTQFyahSCs64N6
         L25bsTRNQlxl101DO1FKDFA+QMjxuhAvNqg6xXL8XD9VQRB45375rjtTlIc/rDk1OwJR
         Y4+g4BsKRxAr4dCQRAp8cHqiMOclXyO1Te9lyIb4HOYPmswLmYVAQEQ3Zu3KY+B2pdfg
         p++Bfa6LXRv/VGRMro04Qy6JBT3rZIpSLpPzTo7OPCRWGn8XzDJn+PR4r7qQ531vnI7P
         0SUhJz7BrUGmW+nJgKhSodFoePkNhrvRVg1f4NX96b0IPYUnsAgOQoYYsIe/5aMJxXXj
         rYGQ==
X-Forwarded-Encrypted: i=1; AL+hErEpj7iKuogsnRF0oObcqbo9alqDk7vpozdmFjjTL9HnUXWFlpo61B3mRAWRwG2FuDnWaESIzlqMFwEvxsQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEEspSUMYCOON13e4efAlil8EmOxm19s5QzT9UY5C7XFButSKo
	j9Kvcb9g+u1UoeNMUFSlxan/JbfjwpropbQSfL9a4b0SLftBZjfXIkfoUkGcPIW/O1YQZgSWL+W
	oaCKjJLen1w==
X-Received: from dydd25.prod.google.com ([2002:a05:693c:61d9:b0:386:9fbb:9f3e])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:6cab:b0:387:717a:9086
 with SMTP id 5a478bee46e88-389e3641c3bmr1214990eec.21.1796956188214; Thu, 10
 Dec 2026 18:29:48 -0800 (PST)
Date: Thu, 10 Dec 2026 18:29:33 -0800
In-Reply-To: <20261211022943.4144106-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211022943.4144106-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211022943.4144106-2-irogers@google.com>
Subject: [PATCH v4 01/11] perf build: Track dlfilter compiler and linker flags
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
index 74228d1d81ca..1ca525eb1e1f 100644
--- a/tools/perf/Makefile.perf
+++ b/tools/perf/Makefile.perf
@@ -794,14 +794,35 @@ $(OUTPUT)perf-read-vdsox32: perf-read-vdso.c util/find-map.c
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

base-commit: 3dc5484d7309f69647db289939896fe08248ae00
-- 
2.56.1.987.g2ec0ab4260-goog

