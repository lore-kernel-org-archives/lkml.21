Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612365;
	b=ZZEQolpjkxWuj7iSygEpK0nf1+b30r381pMu8vwjvY3+EURIE+gIZ/GWJ4WjCBCMwlD+
	 IH3eNprSbcUwpf2+Cohe13Bnku+I3MraKOWV2FwqvyFM0GkbOjrvQFj2K0EukPtbrMI8J
	 H82yw3/ClHyQZS4f8oDh0s3I9vyR2Na6RMFyYrFqEJD2aCz8QuHjwdw1JZhaLJb/WZCZn
	 CUmhUQ33roUFbO+xkkWKBewwyFPIBE8+ucBEj03+JeOVQSn3l+o8PJUZoGBFjvysCR/zZ
	 8awLIKGkE47zi36B4nZBJnjfrP0/Y05QP6S08wdHPrpVH3PgYnOu0TtjmHfotOunH+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=r/OX18UwsUFANISmQT5yGGYErg+LA4ahkJsqg9emgU4=;
	b=ANFcpppjkoE0DoYrFKdHiOBatkhRGPWTqYPgUHXEWk3Ui3oo2ioccOOMSDt2Lg0J8ogO
	 0aiCHEW1z1TGWIRty8BHdpm+R/WbR+zA4at+bfj0M+j5zs7qBzYa0jNoU9zb0JjGbX8OO
	 zQUFnfP6zE7PnnNdW5KxHcIjr7eGiXy3Va41icFYhVv5B3fjpMA+ZrYR/GqIFDmz46DQL
	 wVgCqy/oN5m1IQ0kwIQX3cV0cjCdanud4FWx86aFsxKRIY0pkFCM5ugYqcmMGeOQaObcm
	 l9w5TEaG1fajfa+zPAhM2YA2FbOkndYot0u9DcpouUwSv6ZU2UIL/4qEpZDLhY8idVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OUKQQnKs;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1DBA606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:59:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1DBA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OUKQQnKs
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386df943355so3270562eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 18:59:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796612364; x=1797217164; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r/OX18UwsUFANISmQT5yGGYErg+LA4ahkJsqg9emgU4=;
        b=OUKQQnKsW9V0gCWZ1Aiki9y17bV7F5ozFLazbt86GkEK6Iwu3/i4y+KvT5jdEM1jDa
         DaLiGmevSFVQ+g56qQ+Ev+L/VLeM3wLm70WDUWHO4uI2JxRPmpFz7fAdF8rVYwAJYWWj
         YUYQoO5MOflwpa3I+o9GhxDiRzIhfOeA/BNtaHFiepnSQWjF9xwULLHmLjNtTCNfyIA8
         Hreg4ozK7Rws5B29XtPYySeCJI/OosfE87sp0bJIWGgtc6R9m8zFOhWEeLtj9JsWjljy
         AtF7e7J/0GwRIN0RSaBNOFeaRfxZ4wIyJY7aFr610h4KRwivZDxZTp21h2HBQWUeug9P
         9KFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612364; x=1797217164;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r/OX18UwsUFANISmQT5yGGYErg+LA4ahkJsqg9emgU4=;
        b=bW4lSkFAgAJzZrLsBRRlmVluoPIl6PUTJGkgtaO+rmZE48I81lwHv1FMOQ6CJ+BEFX
         h01RxUVHILiyPTHMh5fZDaO+pEKF6sMoZ2rfw8RPQDsbxVLsjMWQQtvkhqS6IuBAE7nb
         +6rmfrkacPN4AXIaj+juw33mAYvDRBa68czkkL3Q2Mk7bVanfmmw8OnT9KQlb1cg7c5X
         NQuPoi7EQRgAZawePXvLQG7dx5APT9BggNzA1G36BfDJPVhiOD1MMRdch5CzlurctOrt
         WjMGbnPxDIMcd9I/Ha97EwIMShpyUdhj3QxQQZQjRGn4HoParmBVfb1AA/g9jkv9cdsz
         i2fg==
X-Forwarded-Encrypted: i=1; AL+hErE5BTGLTS5NHwakBNv6K4bXjbbW3lrW/pvQHyNWJzetRUYxOpqdIBf4BiBrn1sjKDGC59dDnzjsli6TvLM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+U4gUTgCjOp0dtLGovGjJ84+vSDqCKdjgl63kNqlOo93bMgCWO
	ECS4EICGo6KYj0HCf8KKc1r1SCZzb6ZB19mAvaSKs/pL2QGrp9ZnbayEfv7DIixRx+h38Ji0rI3
	Tm3wQPgEOHw==
X-Received: from dlbur22-n1.prod.google.com ([2002:a05:7022:ea56:10b0:1a7:17d1:fc4a])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:2412:b0:1b2:6b17:28e6
 with SMTP id a92af1059eb24-1b5d70d7906mr7735178c88.9.1796612363894; Sun, 06
 Dec 2026 18:59:23 -0800 (PST)
Date: Sun,  6 Dec 2026 18:58:08 -0800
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
Message-ID: <20261207025812.925633-13-irogers@google.com>
Subject: [PATCH v2 12/16] perf test: Free dynamically allocated script test
 suites on exit
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	Jakub Brnak <jbrnak@redhat.com>, Veronika Molnarova <vmolnaro@redhat.com>, 
	Michael Petlan <mpetlan@redhat.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

build_suites() kept its suites[] array static with a TODO noting it
avoided needing to free dynamically allocated script test suites for
LeakSanitizer.

Now that tests-scripts.c provides free_suite(), export
free_script_test_suite() and free_script_test_suites() to free
dynamically allocated shell test suites cleanly. Drop the static array
workaround in build_suites(), free the temporary script_suites array
once ownership of its elements transfers into the returned array (or
free all script suites on error paths), and free all script suites via
free_suites() before cmd_test() returns.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/builtin-test.c  | 36 ++++++++++++++++++++++----------
 tools/perf/tests/tests-scripts.c | 17 +++++++++++++++
 tools/perf/tests/tests-scripts.h |  2 ++
 3 files changed, 44 insertions(+), 11 deletions(-)

diff --git a/tools/perf/tests/builtin-test.c b/tools/perf/tests/builtin-test.c
index d084b0e3f1ef..d3f037fdf6a2 100644
--- a/tools/perf/tests/builtin-test.c
+++ b/tools/perf/tests/builtin-test.c
@@ -2244,23 +2244,30 @@ static int perf_test__config(const char *var, const char *value,
 	return 0;
 }
 
+static void free_suites(struct test_suite **suites)
+{
+	if (!suites)
+		return;
+
+	for (size_t i = 0; suites[i]; i++)
+		free_script_test_suite(suites[i]);
+	free(suites);
+}
+
 static struct test_suite **build_suites(void)
 {
-	/*
-	 * TODO: suites is static to avoid needing to clean up the scripts tests
-	 * for leak sanitizer.
-	 */
-	static struct test_suite **suites[] = {
+	struct test_suite **script_suites = create_script_test_suites();
+	struct test_suite **suites[] = {
 		generic_tests,
 		arch_tests,
-		NULL,
+		script_suites,
 	};
 	struct test_suite **result;
 	struct test_suite *t;
 	size_t n = 0, num_suites = 0;
 
-	if (suites[2] == NULL)
-		suites[2] = create_script_test_suites();
+	if (!script_suites)
+		return NULL;
 
 #define for_each_suite(suite)						\
 	for (size_t i = 0, j = 0; i < ARRAY_SIZE(suites); i++, j = 0)	\
@@ -2271,6 +2278,7 @@ static struct test_suite **build_suites(void)
 			int ret = t->setup(t);
 
 			if (ret < 0) {
+				free_script_test_suites(script_suites);
 				errno = -ret;
 				return NULL;
 			}
@@ -2279,8 +2287,13 @@ static struct test_suite **build_suites(void)
 	}
 
 	result = calloc(num_suites + 1, sizeof(struct test_suite *));
-	if (!result)
+	if (!result) {
+		int saved_errno = errno;
+
+		free_script_test_suites(script_suites);
+		errno = saved_errno;
 		return NULL;
+	}
 
 	/*
 	 * Order suites as: purely parallel, mixed (both parallel and
@@ -2304,6 +2317,7 @@ static struct test_suite **build_suites(void)
 				result[n++] = t;
 		}
 	}
+	free(script_suites);
 	return result;
 #undef for_each_suite
 }
@@ -2475,7 +2489,7 @@ int cmd_test(int argc, const char **argv)
 			return errno ? -errno : -ENOMEM;
 		list_requisites = !strcmp(argv[0], "requisites");
 		ret = perf_test__list(stdout, suites, argc - 1, argv + 1);
-		free(suites);
+		free_suites(suites);
 		return ret;
 	}
 
@@ -2516,7 +2530,7 @@ int cmd_test(int argc, const char **argv)
 	perf_test__setup_mlock_budget(suites, argc, argv, skiplist);
 	ret = __cmd_test(suites, argc, argv, skiplist);
 	perf_test__teardown_mlock_budget();
-	free(suites);
+	free_suites(suites);
 	intlist__delete(skiplist);
 	return ret;
 }
diff --git a/tools/perf/tests/tests-scripts.c b/tools/perf/tests/tests-scripts.c
index da9611668d43..a1f112994234 100644
--- a/tools/perf/tests/tests-scripts.c
+++ b/tools/perf/tests/tests-scripts.c
@@ -269,6 +269,23 @@ static int shell_test__run(struct test_suite *test, int subtest)
 	return err == -2 ? TEST_SKIP : TEST_FAIL;
 }
 
+void free_script_test_suite(struct test_suite *suite)
+{
+	if (suite && suite->test_cases &&
+	    suite->test_cases[0].run_case == shell_test__run)
+		free_suite(suite);
+}
+
+void free_script_test_suites(struct test_suite **suites)
+{
+	if (!suites)
+		return;
+
+	for (size_t i = 0; suites[i]; i++)
+		free_suite(suites[i]);
+	free(suites);
+}
+
 /*
  * The requisites are a comma separated list in the parens ending the
  * description line, e.g. "perf stat tests (no_mlock)": "exclusive" is the
diff --git a/tools/perf/tests/tests-scripts.h b/tools/perf/tests/tests-scripts.h
index b553ad26ea17..1f13cf9ef9d1 100644
--- a/tools/perf/tests/tests-scripts.h
+++ b/tools/perf/tests/tests-scripts.h
@@ -5,5 +5,7 @@
 #include "tests.h"
 
 struct test_suite **create_script_test_suites(void);
+void free_script_test_suite(struct test_suite *suite);
+void free_script_test_suites(struct test_suite **suites);
 
 #endif /* TESTS_SCRIPTS_H */
-- 
2.56.1.915.g69d5ec7298-goog

