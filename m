Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612348;
	b=CgjiTO7TWSPcXZW2NxTVIy4IopmevXPjN5NIft9/AkY/bV3EBiPrG3AICsVoCUXkwasf
	 XhEY/NfKWeqBxOfrYw5IIC8CCmWrn+mUF+bpR8WvzXxmOKOAkz3m7XuM/5cWzdjG5FZRO
	 oeXwVxTyw4YC07RzxP06hMmDtO+4RZFyB26mBINDPe/CICFGCj1qPvZL13TnoOnLM3zUf
	 tZktWxHhStcUrWnw+WBgsfksu3Y5W60R6zyZKEsRShVz2PQYVb1Fc/ghEk107vxw9wY9I
	 +rIrIc3qAQLipHHbMVka3mA/hyqhG+fiI14oFpYu+jyCWzGHF9kykHdjv7Wy84DKGjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ofM/5ustGUVVLb0Embx9sB0bKWCvxSmWwfp4cttJpq0=;
	b=lfZ1sUyEp6PRTh+Fg9iEldYBiIhFO7dzU8+h4e457ElQPFpYvjFnWK75qYuqtzkSWi1q
	 yS2DqhuUM44KQG4H/71SF+jjBhliyAnJLkxnogzyljWVGmFee6eCO5BJIUFBU+65ETQhi
	 2B6SCdWXpdptdAXfRAIAU9kvPHcow/VkiL5EuDRdqh/BEQQgukRItgtabkbDzrBLi2l0U
	 XvsHuxmH89Q5xvwYR/+/e/LhRzD6q9TppqR9c9OsL//0ypKxO3jJczt4N981cdIyW8+mn
	 prE5OoBUcVg48atM2ONf1hUocQvitApULJHWPYPBUGFsFwiuvFCLQ+BpdwSiTFyVL4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OFJJ2V2+;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E989A606A33C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:59:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E989A606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OFJJ2V2+
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso4222355eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 18:59:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796612347; x=1797217147; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ofM/5ustGUVVLb0Embx9sB0bKWCvxSmWwfp4cttJpq0=;
        b=OFJJ2V2+JjO+9C8piolS+ppOvTGE8Joga9qXlbF/0oSMUu/ZmSPMnwEaYJvqauHlIB
         VrcWgFLWX7CpepnxOAdzjqMpDsFa2SZYDpDosdZwgnYSt8eb1StufTTkquo7zYXXz9WB
         FP+PDkzS1/s+6Z/kMXRsvFO/JAMEfQQ9DkA3/voO+5EJpJXrqYMUSWGM9vHyhqyYzWUD
         5PfviLGkwwuuv1bo1Iy8fzPPqtoAB5EQPRVHvOKiH/k3aSl0aSMWuofGctj0UftbXgBQ
         lyhXlKSpMyi7fq96BhFmaqsmYMF2Yp4KI509XZgtypyPGywgTKzWdgHf4mGrkFiMEWV6
         nsAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612347; x=1797217147;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ofM/5ustGUVVLb0Embx9sB0bKWCvxSmWwfp4cttJpq0=;
        b=kxd8LxUlkcFfM8DdSV9I4wdnJkoPACfs6zF/wimH/snJsK5bX3/lSKfh2Rq2OKijJw
         zIdnXZ9O2x1LjN57uidOaWKc91c0cNaZGFM5ZRFCmdDiFoowSeFDd17xt7ymui16+IT1
         1777N7MPGekPkUh2gdt2rxGS7XtuTULpDL0BmdV79jM84oTvtwbSsiaSLp1xf+hr1BGb
         lV/f/DDWAW7oW3VoTzuKc3AA3hcZTWfvGzoFIic0Zu+3KzO6qGaRfn5EGcvITtvplpNE
         nmcIb5FjAr/4uSj6o3WRdOpDc/iNahjJTNxD0u3hAgD9VIx8K329/Rp+ePje8+Aa0kp9
         19yQ==
X-Forwarded-Encrypted: i=1; AL+hErGIg0vJHbZ2Hx7r6rYqFIYVdzLm8dB5x5g6PSwCcAj6A1hdHbkKUtUd17q+whn/4c8vos//TaFPwf970xs=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+aCDPwDmekrjg78gJbZFzue8KJBCRU9eYRQYQo5iFBXJnLbx0
	3/seEimy4jD2osBQYKy1sTKu/oG+hGF0PDI7A8QX7dtHzxfjcsy9Bf+42bljjVkYx+oiiEe64oh
	eUOJH3u0ZZw==
X-Received: from dyvp26.prod.google.com ([2002:a05:693c:885a:b0:386:2134:b328])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:ac82:b0:386:b621:d8ec
 with SMTP id 5a478bee46e88-3875218f90fmr11777035eec.19.1796612346679; Sun, 06
 Dec 2026 18:59:06 -0800 (PST)
Date: Sun,  6 Dec 2026 18:58:04 -0800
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
Message-ID: <20261207025812.925633-9-irogers@google.com>
Subject: [PATCH v2 08/16] perf test: Match subtest descriptions in perf test list
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	Jakub Brnak <jbrnak@redhat.com>, Veronika Molnarova <vmolnaro@redhat.com>, 
	Michael Petlan <mpetlan@redhat.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

__cmd_test() and perf_test__count_mlock_budget() match filter arguments
against both the suite description and each individual subtest
description, whereas perf_test__list() only checks the suite description.
As a result, 'perf test list' and 'perf test requisites' print nothing
for queries that match only a subtest description (e.g.
'perf test list "Read samples"' or, once shell subdirectories become
multi-case suites, 'perf test list "abort entry"'), even though
'perf test' executes those subtests.

Update perf_test__list() to check subtest descriptions when the suite
description does not match, printing the suite header and only the
matching subtests, keeping 'list' and 'requisites' consistent with test
execution.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/builtin-test.c | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/tools/perf/tests/builtin-test.c b/tools/perf/tests/builtin-test.c
index c416d21fa235..98f2a6bd902b 100644
--- a/tools/perf/tests/builtin-test.c
+++ b/tools/perf/tests/builtin-test.c
@@ -1949,9 +1949,22 @@ static int perf_test__list(FILE *fp, struct test_suite **suites, int argc, const
 
 	for (struct test_suite **t = suites; *t; t++, curr_suite++) {
 		int curr_test_case;
+		bool suite_matched = perf_test__matches(test_description(*t, -1),
+							curr_suite, argc, argv);
 
-		if (!perf_test__matches(test_description(*t, -1), curr_suite, argc, argv))
-			continue;
+		if (!suite_matched) {
+			bool skip = true;
+
+			test_suite__for_each_test_case(*t, curr_test_case) {
+				if (perf_test__matches(test_description(*t, curr_test_case),
+						       curr_suite, argc, argv)) {
+					skip = false;
+					break;
+				}
+			}
+			if (skip)
+				continue;
+		}
 
 		fprintf(fp, "%3d: %s", curr_suite + 1, test_description(*t, -1));
 		if (list_requisites)
@@ -1962,6 +1975,11 @@ static int perf_test__list(FILE *fp, struct test_suite **suites, int argc, const
 			continue;
 
 		test_suite__for_each_test_case(*t, curr_test_case) {
+			if (!suite_matched &&
+			    !perf_test__matches(test_description(*t, curr_test_case),
+						curr_suite, argc, argv))
+				continue;
+
 			fprintf(fp, "%3d.%1d: %s", curr_suite + 1, curr_test_case + 1,
 				test_description(*t, curr_test_case));
 			if (list_requisites)
-- 
2.56.1.915.g69d5ec7298-goog

