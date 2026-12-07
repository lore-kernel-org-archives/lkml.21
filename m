Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612355;
	b=xcmDupITgJJKVzrbViOwvxK4dfl54vpsFW85p5h7VeEKTrvJPx3meezSCAEj+qKQ79zF
	 nqqXNiHTibHLvkQm38/um3SAm62onJl2Malrej7DTyCQDJZy2xfCIlvCf9cuHulZQOgvK
	 4HB/r3q3945AMO/hTixcVZ2Td+V44FimQaDZG8EADK/s/tLn/kIS+2TXQJI0IiEKbqmXu
	 srnUgdwj5wHusS9C7CaEduWNLkNCqDbX7fRKRsEQdhzO+P+KfdGM0S3Kn5vmJ+Cw/tx/c
	 66rmNs9uWQoVqg4mPUQHRLKg/vgbL5Lx3iZ4Kn8YCnjbvpBHrKC+dY3wD05nZU8Sw2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=3/I2aSS2AQCVcJnkzV+H+UrHuMmtXDOZ/6El1OZ379I=;
	b=SJ+7skO2RZ+fcRK1+bFNGMlEOXcBF9CLe28cYtCGmkt8PlhPJRnjXpp47FC0s/Eh/svf
	 zfUAyjvoviZrDPVxyc3J/a1AmP3JTJQGfoaJQ88Q8Kr6ntC7eJ/Fd7V7ZcdPow9eQ1VSN
	 bO8GZ/oDo1XAZEJsG8VP1SYbtHxe/VG0LC7UxGYV9jn7KnzU9YsBOMzudNF5BLadw1VvV
	 4NbuXz2nccik2VPGogKiwA8xEsN4875cCHTgc/2yzdtQvmRv96HEf5ULn8Et9gVYsJCKt
	 guYZdnxNaSKwMBM3u+PdmgfKDRA9enVI89sCPzYBf9xavcJJRtsUFCSUUSd4/I18AAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MjN5z8cA;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8CF3606A334
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:59:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8CF3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MjN5z8cA
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-382af5cfc58so8095628eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 18:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796612354; x=1797217154; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3/I2aSS2AQCVcJnkzV+H+UrHuMmtXDOZ/6El1OZ379I=;
        b=MjN5z8cASJth7HjDxmDhULZmPXggBcePSLVK3wsvFRjZ993JrabhUvA9vIJ1q6GjBg
         EGtkYM3qkXA02P9Kp8Tli4wVxhYgOxl/Tr0rL/zl8RjRDtPpCdHIqlSMuKoR4yF1htmp
         hZwuJiQJJ3zf3THtyj+yp0TtHi4DyA8cHASIepywhSeG7TyajcFqfrXw6o+iDLFMwkMj
         SmiKaSCaG6KuqxMj0C4R7ZgEVdxe4YIxi4HXfjv8KqlMxFg+501yXp8qz1P71eVcdf2x
         0Wc+Hx/2Edz3u+WKKpFn/ttLJ6/NsseN8FAAsykYrrqCoMgzjovmSqxnTO+ELls5Izuk
         Y+aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612354; x=1797217154;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3/I2aSS2AQCVcJnkzV+H+UrHuMmtXDOZ/6El1OZ379I=;
        b=HT4c0nRvKD16RMOaL0x4pirC9cnDfj2gN4ulS/T7X9ryPkf1dJpU1Zi45Ng7Bq1FxY
         9p+yD1zkK60Ez2xfKENB2m8bzIjnC/AdcqaK4023e635ZcFx69PyLSJ0eEgVGdQ3x27g
         beicL4oTSsrqt9LHnVSnzrENhxDDU8ockEyTCv+NqTJc4L2S5e6e150jBN3+FAYDNZkv
         Yu6cgmD/3VqiRxFHQs5CMocRrpLhih7VmXttDRxWBd3rjGP0ZMdKQHKW0WRiFhwIjXNw
         lzzY9dqRGtOukTAPiTu1YfOMSV9/uiBJjTGtrxQ3qSHZlfmy8757ZzNWsOdnfDHtKAXT
         wGsQ==
X-Forwarded-Encrypted: i=1; AL+hErFcvwfi+x8FYLSDNIkIrF4Aoq5w1jkM/NOeF6bVF1uPOF735kXFuyxzIKtVY3VXfCbLURpPJiFSl84FBvc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8brZmp4PSwoSQwMLicG20vc5AcFRqRoKSArGDc14hFdOUTYlD7
	kS2bCAEVoHioL7lcZWfBDs9CE+ivLTU4/mkupzX8HW912GOxprTKgEcFvfqdqZ/XEHLOjaqlML8
	RJKnfwDZIfA==
X-Received: from dyay16.prod.google.com ([2002:a05:693c:62d0:b0:387:429e:8e56])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:6191:10b0:389:9b9e:15e2
 with SMTP id 5a478bee46e88-3899b9e19c4mr2077722eec.13.1796612353750; Sun, 06
 Dec 2026 18:59:13 -0800 (PST)
Date: Sun,  6 Dec 2026 18:58:06 -0800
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
Message-ID: <20261207025812.925633-11-irogers@google.com>
Subject: [PATCH v2 10/16] perf test: Track last printed suite across test passes
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	Jakub Brnak <jbrnak@redhat.com>, Veronika Molnarova <vmolnaro@redhat.com>, 
	Michael Petlan <mpetlan@redhat.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

finish_test() currently only prints a multi-case suite header when
curr_test_case =3D=3D 0. That worked by accident when suite__basic_mmap was
the only suite mixing parallel (subtest 0) and exclusive (subtests 1..4)
cases and sat first in pass 2, immediately following its own pass 1
output. When a second mixed-exclusive suite exists (or when filtering
skips subtest 0 in sequential/pass 2 mode, e.g. 'perf test -S "User
space counter"'), finish_test() omits the suite header so pass 2 subtests
appear underneath the previous suite's header. Similarly, -F/--dont-fork
omits multi-case suite headers altogether, and -r repeats duplicate the
header when curr_test_case =3D=3D 0.

Share last_suite_printed across finish_tests_parallel(), finish_test(),
and dont_fork within __cmd_test() so a multi-case suite header is always
printed whenever output switches to that suite, and never duplicated when
pass 2 continues the same suite immediately after pass 1.

Also order suites in build_suites() into three groups =E2=80=94 purely para=
llel,
mixed parallel/exclusive, and purely exclusive =E2=80=94 so mixed suites st=
ay
together at the pass 1 / pass 2 boundary instead of jumping over all
purely exclusive suites between passes.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/builtin-test.c | 65 +++++++++++++++++++++++----------
 1 file changed, 45 insertions(+), 20 deletions(-)

diff --git a/tools/perf/tests/builtin-test.c b/tools/perf/tests/builtin-tes=
t.c
index d5ca6c8a770b..d084b0e3f1ef 100644
--- a/tools/perf/tests/builtin-test.c
+++ b/tools/perf/tests/builtin-test.c
@@ -1180,7 +1180,7 @@ static int reap_child_test(struct child_test *child)
 }
=20
 static void finish_test(struct child_test **child_tests, int running_test,=
 int child_test_num,
-		int width)
+		int width, int *last_suite_printed)
 {
 	struct child_test *child_test =3D child_tests[running_test];
 	struct test_suite *t;
@@ -1205,9 +1205,10 @@ static void finish_test(struct child_test **child_te=
sts, int running_test, int c
 	 * For test suites with subtests, display the suite name ahead of the
 	 * sub test names.
 	 */
-	if (test_suite__num_test_cases(t) > 1 && curr_test_case =3D=3D 0)
+	if (test_suite__num_test_cases(t) > 1 && *last_suite_printed !=3D curr_su=
ite)
 		pr_info("%3d: %-*.*s:\n", curr_suite + 1, width, width,
 			test_description(t, -1));
+	*last_suite_printed =3D curr_suite;
=20
 	/*
 	 * Busy loop reading from the child's stdout/stderr that are set to be
@@ -1419,7 +1420,8 @@ static void handle_child_pipe_activity(struct child_t=
est *child, short revents)
 	}
 }
=20
-static int finish_tests_parallel(struct child_test **child_tests, size_t n=
um_tests, int width)
+static int finish_tests_parallel(struct child_test **child_tests, size_t n=
um_tests, int width,
+				 int *last_suite_printed)
 {
 	size_t next_to_print =3D 0;
 	struct pollfd *pfds;
@@ -1427,7 +1429,6 @@ static int finish_tests_parallel(struct child_test **=
child_tests, size_t num_tes
 	size_t num_pfds =3D 0;
 	int last_running =3D -1;
 	size_t i;
-	int last_suite_printed =3D -1;
 	sigset_t set, oldset;
=20
 	width =3D get_max_desc_width(width);
@@ -1505,13 +1506,13 @@ static int finish_tests_parallel(struct child_test =
**child_tests, size_t num_tes
=20
 			if (next_child) {
 				if (test_suite__num_test_cases(next_child->test) > 1 &&
-				    last_suite_printed !=3D next_child->suite_num) {
+				    *last_suite_printed !=3D next_child->suite_num) {
 					pr_info("%3d: %-*.*s:\n",
 						next_child->suite_num + 1,
 						width, width,
 						test_description(
 							next_child->test, -1));
-					last_suite_printed =3D next_child->suite_num;
+					*last_suite_printed =3D next_child->suite_num;
 				}
 				print_test_result(next_child->test, next_child->suite_num,
 						  next_child->test_case_num, TEST_RUNNING, width,
@@ -1571,12 +1572,12 @@ static int finish_tests_parallel(struct child_test =
**child_tests, size_t num_tes
 			}
=20
 			if (test_suite__num_test_cases(child->test) > 1 &&
-			    last_suite_printed !=3D child->suite_num) {
+			    *last_suite_printed !=3D child->suite_num) {
 				pr_info("%3d: %-*.*s:\n", child->suite_num + 1,
 					width, width,
 					test_description(child->test, -1));
-				last_suite_printed =3D child->suite_num;
 			}
+			*last_suite_printed =3D child->suite_num;
=20
 			if (verbose > 1) {
 				if (test_suite__num_test_cases(child->test) > 1) {
@@ -1619,7 +1620,7 @@ static int finish_tests_parallel(struct child_test **=
child_tests, size_t num_tes
 }
=20
 static int start_test(struct test_suite *test, int curr_suite, int curr_te=
st_case,
-		struct child_test **child, int width, int pass)
+		struct child_test **child, int width, int pass, int *last_suite_printed)
 {
 	int err;
=20
@@ -1629,6 +1630,15 @@ static int start_test(struct test_suite *test, int c=
urr_suite, int curr_test_cas
 			struct timespec start_time, end_time;
 			double elapsed;
=20
+			if (test_suite__num_test_cases(test) > 1 &&
+			    *last_suite_printed !=3D curr_suite) {
+				int hdr_width =3D get_max_desc_width(width);
+
+				pr_info("%3d: %-*.*s:\n", curr_suite + 1,
+					hdr_width, hdr_width,
+					test_description(test, -1));
+			}
+			*last_suite_printed =3D curr_suite;
 			clock_gettime(CLOCK_MONOTONIC, &start_time);
 			pr_debug("--- start ---\n");
 			err =3D test_function(test, curr_test_case)(test, curr_test_case);
@@ -1682,7 +1692,8 @@ static int start_test(struct test_suite *test, int cu=
rr_suite, int curr_test_cas
 	 */
 	setpgid((*child)->process.pid, (*child)->process.pid);
 	if (sequential || pass =3D=3D 2) {
-		finish_test(child, /*running_test=3D*/0, /*child_test_num=3D*/1, width);
+		finish_test(child, /*running_test=3D*/0, /*child_test_num=3D*/1,
+			    width, last_suite_printed);
 		return 0;
 	}
 	return 0;
@@ -1815,6 +1826,7 @@ static int __cmd_test(struct test_suite **suites, int=
 argc, const char *argv[],
 	static int width =3D 0;
 	struct timespec suite_start_time;
 	time_t suite_start_realtime;
+	int last_suite_printed;
 	int err =3D 0;
=20
 	clock_gettime(CLOCK_MONOTONIC, &suite_start_time);
@@ -1868,6 +1880,8 @@ static int __cmd_test(struct test_suite **suites, int=
 argc, const char *argv[],
 	 * runs the exclusive tests sequentially. In other modes all tests are
 	 * run in pass 1.
 	 */
+	last_suite_printed =3D -1;
+
 	for (int pass =3D 1; pass <=3D 2; pass++) {
 		int child_test_num =3D 0;
 		int curr_suite =3D 0;
@@ -1913,6 +1927,7 @@ static int __cmd_test(struct test_suite **suites, int=
 argc, const char *argv[],
 						append_junit_testcase(desc, desc, TEST_SKIP,
 								      "user override", NULL, 0.0);
 					}
+					last_suite_printed =3D -1;
 				}
 				continue;
 			}
@@ -1925,7 +1940,7 @@ static int __cmd_test(struct test_suite **suites, int=
 argc, const char *argv[],
 						continue;
 					err =3D start_test(*t, curr_suite, curr_test_case,
 							 &child_tests[child_test_num++],
-							 width, pass);
+							 width, pass, &last_suite_printed);
 					if (err)
 						goto err_out;
 				}
@@ -1933,7 +1948,8 @@ static int __cmd_test(struct test_suite **suites, int=
 argc, const char *argv[],
 		}
 		if (!sequential) {
 			/* Parallel mode starts tests but doesn't finish them. Do that now. */
-			err =3D finish_tests_parallel(child_tests, num_tests, width);
+			err =3D finish_tests_parallel(child_tests, num_tests, width,
+						    &last_suite_printed);
 			if (err)
 				goto err_out;
 		}
@@ -1942,9 +1958,11 @@ static int __cmd_test(struct test_suite **suites, in=
t argc, const char *argv[],
 	signal(SIGINT, SIG_DFL);
 	signal(SIGTERM, SIG_DFL);
 	if (err) {
+		int err_last_suite =3D -1;
+
 		pr_err("Internal test harness failure. Completing any started tests:\n:"=
);
 		for (size_t x =3D 0; x < num_tests; x++)
-			finish_test(child_tests, x, num_tests, width);
+			finish_test(child_tests, x, num_tests, width, &err_last_suite);
 	}
 	print_tests_summary(&suite_start_time, suite_start_realtime);
 	free(global_pfds);
@@ -2264,18 +2282,25 @@ static struct test_suite **build_suites(void)
 	if (!result)
 		return NULL;
=20
-	for (int pass =3D 1; pass <=3D 2; pass++) {
+	/*
+	 * Order suites as: purely parallel, mixed (both parallel and
+	 * exclusive subtests), and purely exclusive. This keeps suite
+	 * numbering aligned with pass 1 (parallel) and pass 2 (exclusive).
+	 */
+	for (int pass =3D 1; pass <=3D 3; pass++) {
 		for_each_suite(t) {
-			bool exclusive =3D false;
+			bool has_parallel =3D false, has_exclusive =3D false;
 			int curr_test_case;
=20
 			test_suite__for_each_test_case(t, curr_test_case) {
-				if (test_exclusive(t, curr_test_case)) {
-					exclusive =3D true;
-					break;
-				}
+				if (test_exclusive(t, curr_test_case))
+					has_exclusive =3D true;
+				else
+					has_parallel =3D true;
 			}
-			if ((!exclusive && pass =3D=3D 1) || (exclusive && pass =3D=3D 2))
+			if ((pass =3D=3D 1 && !has_exclusive) ||
+			    (pass =3D=3D 2 && has_parallel && has_exclusive) ||
+			    (pass =3D=3D 3 && !has_parallel && has_exclusive))
 				result[n++] =3D t;
 		}
 	}
--=20
2.56.1.915.g69d5ec7298-goog

