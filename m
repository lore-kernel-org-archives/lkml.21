Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763080;
	b=vC/OPJRVcnH9RSODqL6qKeLNK5LZaUNBG40oprfYwGdS3EuROGCg1BFKHKpA4hRrY49f
	 tnP0L3gadr/0ystZdoo4UpiYAaebVPa059FxxKakGg3qYOkJaVK/hMl6zEuldEEEZNR+4
	 b6N3Mj78ol8K9xQ9rV0DI9BvOnyQ6+1I6x2v+Zd12x5FnLgDpKjSRHpCgHMdNheTZpnYd
	 uFHnPWsgiTeoH9ALwUJC+OEas0d9eMez6UfcwXQMt33FmblMr1eCRwxrYBsEcHsRKxfRg
	 dSx7ev6nyRgRQlWwhJr5YX64ky/6JQjB1vlJhWEhh5TnNd/GbEuuw9iOLT0eFU/vVRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=iS8EY9eId6SEKSpDWyOLV2oGEyFcW/3irY5eGr8umoA=;
	b=Dn6xxzmMRQbx/3I8Rix/RuIfRc4ZxYQerthB9hcqckUIouvvdMOlRzoNXa5e8r/gGD3t
	 JHK0Nl4Z6v1voCIzDNkJ85tMn7NjDLyxooqNZVortcxIQONy/2AxtBTMCLfAJfMj56jMn
	 GGlYb6ODjYMhGIzbcCAQ13ojpbip4NB+SEZLW8IKwLT6Rgcm1/gNwUEb3gp47C6JdB1vh
	 NPP4LRfAZMHfUZpkegqSiXtITcpafGwa5z5ZULnRuqI1X+tzSmq01ZNL2dzAk4dzFvx7P
	 78ZuO4U+X+oeuPquH8FbOXM6llxAB9Pu0D/GKZGwjmFFuAmHyXROIyNL9/GXzrMjr+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WebbK8tQ;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 571AC606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 20:51:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 571AC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WebbK8tQ
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a65fca25so355078eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 12:51:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796763078; x=1797367878; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iS8EY9eId6SEKSpDWyOLV2oGEyFcW/3irY5eGr8umoA=;
        b=WebbK8tQcwephA8iOqDLxG56UxYCNx1t7t2kZp4E7hYmjMHjRHQodudw0p/zPRsxvN
         bNpFE3Q/DFydGtZoOsQQbeZzxfhEeWJ15hh/1fxeAxF4FFQL4/nwCc7tydlB2UBVBADZ
         IaOFDdSCnpOZZl5ssMRjhvUe/z7YXpQyW8oOPiriFdQcDMUy6yb1iLBA2W5dh50zTFWz
         h+MwWK9/jT0w7hvXUMm6bmyVVUwVL6gG/x/oJmVIlkvmEP33erL843NcwMrpQt2/TPhH
         LUZOpf7H/138mU25nrqYP0GpKDef4qkjoUf9FCVSNobBzMRgUtpvvlbc+hgXe3A94Z94
         IulQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796763078; x=1797367878;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iS8EY9eId6SEKSpDWyOLV2oGEyFcW/3irY5eGr8umoA=;
        b=1ywoQ67+EptQHXK8+WxOgCALvr7c0p036xuORu0YZleVAYlxw/NmtozKRUM1zUsqTb
         04hHMXKqyYXKwdM/TNVM8rrQpIOue0FNvuco4CUH+f/7nDx1lTQwLv/5cKa6rRtcorqW
         pyomNfpZGU0yF2HyvkyA/KISlujM3DJOwM0UosmoCnUCQMEZuZoulG4wTAOGN/plS5ho
         8gbsSgxDEPADrR6S/hPJy/ID+AAwkAV5RgIeFUP/WgwLvQZDHby5SQZPnsmPcTugOg/s
         4DfzhTI25QVx9LZG2MTFe95ceL+b0ldpmGfRlR6zli++JZNvwz8T3vz0Qpu4x1SmJ0Da
         L1yA==
X-Forwarded-Encrypted: i=1; AL+hErHeI4wsiBBH/TjJhhNjW4aZOEOcdNwqlcJIRO2vTeZHglnW07SGZMCmjIO+dEgZmWWzCKi2w3gm2JmJMpM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/E8J4GaeWscukhmE+OB48/ydw7aG7QGCwhX0Yu4B+RweqnHvLq
	N0QQxg3AZC1cX3wmzz+7MnmP0mZzQbrC4a4U4JchT8BuLP34DgSagPe5kltw+TlopGpNMWZaobm
	dNmShrx23+g==
X-Received: from dlar19-n1.prod.google.com ([2002:a05:701b:21d3:10b0:163:a42e:b837])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:204e:20b0:189:d6bf:7eaa
 with SMTP id a92af1059eb24-1b5fe82bf3fmr288986c88.16.1796763078071; Tue, 08
 Dec 2026 12:51:18 -0800 (PST)
Date: Tue,  8 Dec 2026 12:48:50 -0800
In-Reply-To: <20261208204900.2063768-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208204900.2063768-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208204900.2063768-2-irogers@google.com>
Subject: [PATCH v3 01/11] perf build: Track dlfilter compiler and linker flags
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
index 9091d4423dfb..00ecf01fd4c7 100644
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

base-commit: a8f12b3d8ab070014eb2908791e52381ddeff077
-- 
2.56.1.987.g2ec0ab4260-goog

