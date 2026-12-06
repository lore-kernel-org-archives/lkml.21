Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796523142;
	b=2WZuNosxDaj/D3MQojPD/msRShOdHHlqriCEeaw1u1aZppHgQTm99WRvaY3wxQC6thjX
	 iFm/GGkUiUD7KoEMQEjFOPXRPzIQm5qOwnMgBS74BPwSM1j2SPzI/qeb93YPXKMyGI+6N
	 Lz6tymb7bM9oEAwoii1/ktAe0Vy024FR/MF2Ke1Dy2pbnYywzqtgNsv9ymrBO05DjayTP
	 VxAkuE1BZ/sT85p+vIa9iMZYeZO/iFTW67Oo+Fgl4IeDcTIPmIQ9DqzUqcjIEv8/+Mb9c
	 gzBfh0TpJoYgCgBFokuEGuLexqoojz40ZF2UPlM11lTcXXrlB3hR2TdJXZ7cnHWLmpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796523142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=kt/YPnPt5Hpcg84EEtUWTQU4sx4NnEtYICJC6d+fcD8=;
	b=ERnsldKRTXy2CS4ZTxc2Kju1zHgTER8ZvYnUriCDdfAgk+Oe7GlrLPpjZDCY4eB1gqVb
	 P8uiWmqe9KrQNdcFTY487w35kE1hZ59HrsD0tv79oy4IbN7ITyfdWhmOdjAi8SHp4YmPs
	 qJyCtyozYcUtGUmjNcTDtSAfyTNJjhuJ5J88hRQtk3jojKNVPAAu35vthbe0ChDafP5nH
	 uY8RolQrOh8vkRhNq1ZHmOiz7iEHIBsnFYRgtadZvtBYfiTj02DyFkj5ijjsfhxTPcJzx
	 Vb27rhmnufk6XMI1jrJSlaQXw+h1ZdZ7QFkzIkS+XnFqCBsZXaP3hIuRcmwv7RTXkdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jy0l3vAm;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB5AB606A333
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 02:12:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB5AB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jy0l3vAm
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0a5868265so21873625ad.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 18:12:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796523141; x=1797127941; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kt/YPnPt5Hpcg84EEtUWTQU4sx4NnEtYICJC6d+fcD8=;
        b=jy0l3vAm5EY3nBA199QVqYmphX+xnWXV+ltkNCv5YCChOQUYbOcC2IJx3mk1Uee5Kq
         awIrXzqIi+wR3K5NNr3e9OPw5SfgadcvqQMLFO7eWUHXDQmrzzdjLil5Pdi5RS2BKWe3
         x23tjnTfPGEdEUjPpOXgDUvF6v6kaMZBwxulzXSt8NGqijVseT59eNVHYp+ZgawcfL/+
         ZlwiEJli7c7dy8ikeHc/Cdrn5FTCBDOQu8f09GoFKCEFT8kaWHyriZnpupBJE86cdls8
         LeUNK80kWHwf8RG6BO4UHzEiUZ5NRuBlP4dXtsxno+PMrCxmL2tUFCniNDxHCYIDx6Ul
         E05A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796523141; x=1797127941;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kt/YPnPt5Hpcg84EEtUWTQU4sx4NnEtYICJC6d+fcD8=;
        b=hphqkw3KGC+xgcmpBCikJTutMKafU1TXdZBAWybvC8tTYCvgB1QZIuPu/ODrJiHurH
         DaJG9RP0FHJo2sxIgTOERGzOZjSet2Z6I8ud95Hj5CpXErrO6KtIUzo8XQy0pKxrfuoB
         ToSmVM/XH9hULRyrB8/xACG3N4HQzLbA586it5N3YHf/cFK5PxqYB5zuC6zAHMfZ1M+w
         dbPd9ILvP6wUX0d/zqdpkgRfSHivDU9zZOs7r2dWuIKWNiFWhQh0VPdKyKuxqlWBnXuL
         7yVOZ1HH7scjJn/6EFVORvHY+z2tJUNt4+/X88TGGq7LwwvtR26vilY61JoTqMvGY5Ng
         B+4A==
X-Forwarded-Encrypted: i=1; AL+hErEctcQztyVS5GgKEAb1s/F3SLKUo54EyuSDWFIKgMEksxc2a4WCjJ9oC5WE9XpE8/oELwMaAg13Z/FeI9s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwozVRhWu6vvyS7ZuX2mL7dxV3pBOzKrtGGjuC7BM/bN49HlmF
	PKiPsQEnObdCMUAciAzlOVmDNEAorYO4ktMfXIeV0wq4iHZ6BXk0JTc8NEPWEBXGKgWnCt9/UF6
	8U0Yo/kxKww==
X-Received: from pllj14.prod.google.com ([2002:a17:902:758e:b0:2ef:e0e7:c9d1])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:4b30:b0:2ef:d9b8:469
 with SMTP id d9443c01a7336-2f1ba1433c0mr52677505ad.43.1796523141013; Sat, 05
 Dec 2026 18:12:21 -0800 (PST)
Date: Sat,  5 Dec 2026 18:11:47 -0800
In-Reply-To: <20261206021147.3036701-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206021147.3036701-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206021147.3036701-9-irogers@google.com>
Subject: [PATCH 8/8] perf tests make: Only run shellcheck, mypy and pylint in
 pure builds
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

tools/perf/Makefile.perf automatically enables SHELLCHECK, MYPY and
PYLINT whenever those tools are found on PATH and attaches all of their
check targets to 'all'. Because none of the other build configurations
in tools/perf/tests/make change the shell scripts or Python files being
checked (beyond NO_JEVENTS=1 skipping pmu-events/*.py, which is already
checked by the default build), build-test was repeating hundreds of
identical shellcheck, mypy and pylint invocations on every build target.

Pass NO_SHELLCHECK=1 NO_MYPY=1 NO_PYLINT=1 to every build target in
tools/perf/tests/make except make_pure and make_pure_O (including
make_with_gtk4, make_static, make_kernelsrc and make_kernelsrc_tools).
This keeps full linter coverage once in out-of-tree builds (make_pure_O,
exercised by build-test and build-test-tarball) and once in in-tree
builds (make_pure), while eliminating redundant linter runs and version
probing across all other configurations.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/make | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/tools/perf/tests/make b/tools/perf/tests/make
index 491a0813b630..dbb6407d0506 100644
--- a/tools/perf/tests/make
+++ b/tools/perf/tests/make
@@ -394,11 +394,16 @@ MAKEFLAGS := --no-print-directory
 
 clean := @(cd $(PERF); $(MAKE_F) -s $(O_OPT) clean >/dev/null && $(MAKE) -s $(O_OPT) -C ../build clean >/dev/null)
 
+# Only run shellcheck, mypy and pylint in the pure build so build-test doesn't
+# repeat identical static checks on every build configuration.
+NO_LINT_OPT := NO_SHELLCHECK=1 NO_MYPY=1 NO_PYLINT=1
+lint_opt = $(if $(filter make_pure make_pure_O,$1),,$(NO_LINT_OPT))
+
 $(run):
 	$(call clean)
 	+@TMP_DEST=$$(mktemp -d); \
 	trap 'rm -rf $@ $$TMP_DEST; exit 130' INT TERM; \
-	cmd="cd $(PERF) && $(MAKE_F) $($@) $(PARALLEL_OPT) $(O_OPT) DESTDIR=$$TMP_DEST"; \
+	cmd="cd $(PERF) && $(MAKE_F) $($@) $(call lint_opt,$@) $(PARALLEL_OPT) $(O_OPT) DESTDIR=$$TMP_DEST"; \
 	printf "%*.*s: %s\n" $(max_width) $(max_width) "$@" "$$cmd" && echo $$cmd > $@ && \
 	( eval $$cmd ) >> $@ 2>&1; \
 	echo "  test: $(call test,$@)" >> $@ 2>&1; \
@@ -409,7 +414,7 @@ make_with_gtk4:
 	$(call clean)
 	+@TMP_DEST=$$(mktemp -d); \
 	trap 'rm -rf $@ $$TMP_DEST; exit 130' INT TERM; \
-	cmd="cd $(PERF) && $(MAKE_F) $($@) $(PARALLEL_OPT) $(O_OPT) DESTDIR=$$TMP_DEST"; \
+	cmd="cd $(PERF) && $(MAKE_F) $($@) $(NO_LINT_OPT) $(PARALLEL_OPT) $(O_OPT) DESTDIR=$$TMP_DEST"; \
 	printf "%*.*s: %s\n" $(max_width) $(max_width) "$@" "$$cmd" && echo $$cmd > $@ && \
 	( eval $$cmd ) >> $@ 2>&1; \
 	echo "  test: $(call test,$@)" >> $@ 2>&1; \
@@ -420,7 +425,7 @@ make_static:
 	$(call clean)
 	+@TMP_DEST=$$(mktemp -d); \
 	trap 'rm -rf $@ $$TMP_DEST; exit 130' INT TERM; \
-	cmd="cd $(PERF) && $(MAKE_F) $($@) $(PARALLEL_OPT) $(O_OPT) DESTDIR=$$TMP_DEST"; \
+	cmd="cd $(PERF) && $(MAKE_F) $($@) $(NO_LINT_OPT) $(PARALLEL_OPT) $(O_OPT) DESTDIR=$$TMP_DEST"; \
 	printf "%*.*s: %s\n" $(max_width) $(max_width) "$@" "$$cmd" && echo $$cmd > $@ && \
 	( eval $$cmd ) >> $@ 2>&1; \
 	echo "  test: $(call test,$@)" >> $@ 2>&1; \
@@ -434,7 +439,7 @@ endif
 	+@TMP_O=$$(mktemp -d); \
 	TMP_DEST=$$(mktemp -d); \
 	trap 'rm -rf $@ $$TMP_O $$TMP_DEST; exit 130' INT TERM; \
-	cmd="cd $(PERF) && $(MAKE_F) $($(patsubst %_O,%,$@)) $(PARALLEL_OPT) O=$$TMP_O DESTDIR=$$TMP_DEST"; \
+	cmd="cd $(PERF) && $(MAKE_F) $($(patsubst %_O,%,$@)) $(call lint_opt,$@) $(PARALLEL_OPT) O=$$TMP_O DESTDIR=$$TMP_DEST"; \
 	printf "%*.*s: %s\n" $(max_width) $(max_width) "$@" "$$cmd" && echo $$cmd > $@ && \
 	( eval $$cmd ) >> $@ 2>&1 && \
 	echo "  test: $(call test_O,$@)" >> $@ 2>&1; \
@@ -453,15 +458,15 @@ ifneq ($(O),)
 endif
 
 make_kernelsrc:
-	@echo "- make -C <kernelsrc> $(PARALLEL_OPT) $(K_O_OPT) tools/perf"
+	@echo "- make -C <kernelsrc> $(PARALLEL_OPT) $(K_O_OPT) $(NO_LINT_OPT) tools/perf"
 	$(call clean); \
-	($(MAKE) -C ../.. $(PARALLEL_OPT) $(K_O_OPT) tools/perf) > $@ 2>&1 && \
+	($(MAKE) -C ../.. $(PARALLEL_OPT) $(K_O_OPT) $(NO_LINT_OPT) tools/perf) > $@ 2>&1 && \
 	test -x $(KERNEL_O)/tools/perf/perf && rm -f $@ || (cat $@ ; false)
 
 make_kernelsrc_tools:
-	@echo "- make -C <kernelsrc>/tools $(PARALLEL_OPT) $(K_O_OPT) perf"
+	@echo "- make -C <kernelsrc>/tools $(PARALLEL_OPT) $(K_O_OPT) $(NO_LINT_OPT) perf"
 	$(call clean); \
-	($(MAKE) -C ../../tools $(PARALLEL_OPT) $(K_O_OPT) perf) > $@ 2>&1 && \
+	($(MAKE) -C ../../tools $(PARALLEL_OPT) $(K_O_OPT) $(NO_LINT_OPT) perf) > $@ 2>&1 && \
 	test -x $(KERNEL_O)/tools/perf/perf && rm -f $@ || (cat $@ ; false)
 
 make_libperf:
-- 
2.56.1.915.g69d5ec7298-goog

