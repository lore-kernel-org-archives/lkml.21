Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796766718;
	b=T3oWvP8CLbq00E95GgthyGsB56zxxKJRlRVTEUiQUqeMSWiUUv/LKZx3ZOE32YhG0FFQ
	 Ot9AJOZuQL4KapD1dQOGmXEj6/olPsTDr15Eite6tk0mmxvKl5FbPfmcP+5MkzRon1+Dv
	 v9EoKlvRpbOmdET+KMkiSyQeECoCQfggbuBa9BxzHmMu+6AwCW6dqgDSnn7JqhuDZ4yAg
	 W1pnzOKEIZuP49e06KNye5HNUIJwzicx0ucDu799SGVcrPDJJnv2EmAETd+nPD9zeJ+SJ
	 sRkBQWllNW3hIjJqAWfK/r/o+fqi+gY6uzBORQoZ/ldLKBHVOaDVtHBdrLmkn32mEfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=cYiDRxL6NkonjCidtJ1sJ4sWPagbR9wfHC95X3FRZmQ=;
	b=vw92RayIo5m2/3gLX4OBXRK529X5MMxKV5cq2kjNqSPw+dWPJAMj1GTSWG5eICZTBpea
	 fz6VaVdGFgz9gQaAdxjsRn7uGL56qpeh8jURoPfl0bfGaLBC8LZUKNxVagZ7jUUx7pqqj
	 vnK45eK4iFFxsJRzxBtTbiSuZHVXscFP1x5rlfrbOJs1x9ogIiw1Y0RXm9s/WFNwaxWG7
	 MKhxbjthZmYk2tZcZC7njsHHEZzyEq2Pa1yqHPkFqLO2RJz4ZWQdjhx0P/Dldpxs+p1WG
	 QFjpyWmzBaSvJooJ8zuzLSO0Px4ExVKU35sXOB01d/cig7WH623i5h6QNDGX8D9I0kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kwxo2kB8;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCB4B606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:51:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCB4B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kwxo2kB8
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-375bac6bd21so416398eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:51:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796766717; x=1797371517; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cYiDRxL6NkonjCidtJ1sJ4sWPagbR9wfHC95X3FRZmQ=;
        b=kwxo2kB8x85X3gMdOWsQ1daCogqo+D2p7zLB3cL7CGIiD4hjDWXiRV1y5irRfwao8D
         lMuDw/NaPE/ecBA92D1xLPvnGNak1NXzQNfroGFutITWjxK4RBO4AMeZsqmr3LEsCR93
         XqtyCuJkresuL6sgQ1LHtnlZCBEI5JJl4k15T5EC371+1N0aI46hGITJWXbtS8UYCjF4
         hl0YLoQ92tQTPX7Lv2dShtIu4vmF4Xw8J4r5m1pZGkp46FssStIYlKA0It+xY4NJXADq
         NtHqLICZ0IRw7l0eUOs01Mch6DCn1YBFvxa3uKwlBbt6VZMF+jcz1lPOSWhmZom/nVAO
         RE7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796766717; x=1797371517;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cYiDRxL6NkonjCidtJ1sJ4sWPagbR9wfHC95X3FRZmQ=;
        b=Tx9wSK14GzRPxRvv/lqh9HaN3KT8Szgcg5nEnVTtk6oknCpR9fSQMtBGjYBoRsjnzd
         3wbCnjauuYXa5+cyHJMk8Xhb0g5OUaYqhGjKkqjP4pbTIGEXj8pVmuCIcJov6/ehQ9zT
         oLZhjFyxIYm4DnOIIFkGUhpbmz1C1BfrIildcFw8hhifn8p26EUSzJqlQK8IpHZKbFxJ
         7cPqj8agMN5LQ4wZUSQ4h65wUZ/7axbFSj3ZWvf88AWvZocQug4Wlf9iZiieDJaoypPo
         ImLnMebfm4fIW5yIy6BvEf2br3sLdIugnw8lI0vLFB/JT7ZkfbTxGhvOTXdxxsdbwpxL
         YTVQ==
X-Forwarded-Encrypted: i=1; AL+hErFWXe3jp09SqeAYBShfxLKj4tm4rC9E6XEwBI8QjUrV6YaFJOZlId+ZkjxnU5Wo0vGoDyoHRR7qLcvQxE0=@vger.kernel.org
X-Gm-Message-State: AB4q+uERyJl+FEP0arlGvWgjbYcKeXtg3kQCYCLoWqb19oVOwjQ07p3K
	f3bE82o6pQSnqMcSC5m/evTYc5Yyw2WgXJ1vBlCAN0nSoZvPa2Z1hvAXzUiLXfvgK8EttnPv0nk
	8iJmEe7YCuQ==
X-Received: from dybgr27.prod.google.com ([2002:a05:7301:201b:b0:383:15bf:9a20])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:40da:b0:381:761b:f335
 with SMTP id 5a478bee46e88-389bc35a914mr715961eec.6.1796766716512; Tue, 08
 Dec 2026 13:51:56 -0800 (PST)
Date: Tue,  8 Dec 2026 13:50:46 -0800
In-Reply-To: <20261208215047.2349040-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208215047.2349040-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208215047.2349040-16-irogers@google.com>
Subject: [PATCH v1 15/16] perf test: Add CPUID matching tests for other architectures
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: John Garry <john.garry@linux.dev>, Leo Yan <leo.yan@arm.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Test strcmp_cpuid_str() for the ELF machines other than arm64: exact
matching of the test and common tables, x86 stepping specific and
stepping optional matching (including incomplete and non-x86 CPUIDs),
PowerPC PVR matching, conversion of x86 and PowerPC HEADER_CPUID
strings, and regular expression matching for RISC-V and s390 CPUIDs,
where RISC-V's hyphens don't imply an x86 stepping. Also test that
arm64 MIDR matching rejects non-hex and malformed CPUID strings.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/cpuid-match.c | 96 ++++++++++++++++++++++++++++++++++
 1 file changed, 96 insertions(+)

diff --git a/tools/perf/tests/cpuid-match.c b/tools/perf/tests/cpuid-match.c
index 68c9058e5768..00a9c2bdd0a9 100644
--- a/tools/perf/tests/cpuid-match.c
+++ b/tools/perf/tests/cpuid-match.c
@@ -33,12 +33,108 @@ static int test__cpuid_match_arm64(struct test_suite *test __maybe_unused,
 	/* Different CPU doesn't match */
 	if (!strcmp_cpuid_str(EM_AARCH64, "0x00000000410fd4c0", "0x00000000430f0af0"))
 		return -1;
+	/* Non-hex and malformed CPUIDs don't match */
+	TEST_ASSERT_VAL("non-hex testcpu",
+			strcmp_cpuid_str(EM_AARCH64, "0x0000000000000000", "testcpu"));
+	TEST_ASSERT_VAL("non-hex x86",
+			strcmp_cpuid_str(EM_AARCH64, "0x0000000000000000", "GenuineIntel-6-55-4"));
+	TEST_ASSERT_VAL("trailing garbage",
+			strcmp_cpuid_str(EM_AARCH64, "0x410fd0c0", "0x410fd0c0xyz"));
+	TEST_ASSERT_VAL("empty hex prefix",
+			strcmp_cpuid_str(EM_AARCH64, "0x0000000000000000", "0x"));
 
 	return 0;
 }
 
+static int test__cpuid_match_exact(struct test_suite *test __maybe_unused,
+				   int subtest __maybe_unused)
+{
+	/* The test and common tables are compared exactly. */
+	TEST_ASSERT_VAL("same", !strcmp_cpuid_str(EM_NONE, "testcpu", "testcpu"));
+	TEST_ASSERT_VAL("different", strcmp_cpuid_str(EM_NONE, "common", "testcpu"));
+	TEST_ASSERT_VAL("no regex", strcmp_cpuid_str(EM_NONE, "test.*", "testcpu"));
+	return 0;
+}
+
+static int test__cpuid_match_x86(struct test_suite *test __maybe_unused,
+				 int subtest __maybe_unused)
+{
+	const char *zen3 = "AuthenticAMD-25-([245][[:xdigit:]]|[[:xdigit:]])";
+
+	/* Stepping specific entries. */
+	TEST_ASSERT_VAL("stepping match",
+			!strcmp_cpuid_str(EM_X86_64, "GenuineIntel-6-55-[01234]",
+					  "GenuineIntel-6-55-4"));
+	TEST_ASSERT_VAL("stepping mismatch",
+			strcmp_cpuid_str(EM_X86_64, "GenuineIntel-6-55-[56789ABCDEF]",
+					 "GenuineIntel-6-55-4"));
+	/* The stepping is ignored when the entry isn't stepping specific. */
+	TEST_ASSERT_VAL("ignore stepping",
+			!strcmp_cpuid_str(EM_X86_64, "GenuineIntel-6-(97|9A|B7|BA|BF)",
+					  "GenuineIntel-6-B7-1"));
+	TEST_ASSERT_VAL("model mismatch",
+			strcmp_cpuid_str(EM_X86_64, "GenuineIntel-6-(97|9A|B7|BA|BF)",
+					 "GenuineIntel-6-55-4"));
+	/* HEADER_CPUID is "vendor,family,model,step" in decimal, model 85 is 0x55. */
+	TEST_ASSERT_VAL("header stepping match",
+			!strcmp_cpuid_str(EM_X86_64, "GenuineIntel-6-55-[01234]",
+					  "GenuineIntel,6,85,4"));
+	TEST_ASSERT_VAL("header ignore stepping",
+			!strcmp_cpuid_str(EM_X86_64, zen3, "AuthenticAMD,25,33,2"));
+	/* 32-bit x86 uses the same comparison. */
+	TEST_ASSERT_VAL("i386", !strcmp_cpuid_str(EM_386, "GenuineIntel-6-55-[01234]",
+						  "GenuineIntel-6-55-4"));
+	/* Incomplete or non-x86 CPUIDs don't match stepping-specific entries. */
+	TEST_ASSERT_VAL("incomplete x86",
+			strcmp_cpuid_str(EM_X86_64, "GenuineIntel-6-55-[01234]",
+					 "GenuineIntel-6-55"));
+	TEST_ASSERT_VAL("non-x86",
+			strcmp_cpuid_str(EM_X86_64, "GenuineIntel-6-55-[01234]", "testcpu"));
+	return 0;
+}
+
+static int test__cpuid_match_powerpc(struct test_suite *test __maybe_unused,
+				     int subtest __maybe_unused)
+{
+	TEST_ASSERT_VAL("pvr match",
+			!strcmp_cpuid_str(EM_PPC64, "0x004e[[:xdigit:]]{4}", "0x004e0200"));
+	TEST_ASSERT_VAL("pvr mismatch",
+			strcmp_cpuid_str(EM_PPC64, "0x0080[[:xdigit:]]{4}", "0x004e0200"));
+	/* HEADER_CPUID is "pvr_ver,pvr_rev" in decimal. */
+	TEST_ASSERT_VAL("header pvr match",
+			!strcmp_cpuid_str(EM_PPC64, "0x004e[[:xdigit:]]{4}", "78,512"));
+	TEST_ASSERT_VAL("header pvr mismatch",
+			strcmp_cpuid_str(EM_PPC64, "0x0080[[:xdigit:]]{4}", "78,512"));
+	return 0;
+}
+
+static int test__cpuid_match_regex(struct test_suite *test __maybe_unused,
+				   int subtest __maybe_unused)
+{
+	/* Three hyphens in a RISC-V CPUID regex don't imply an x86 stepping. */
+	TEST_ASSERT_VAL("riscv match",
+			!strcmp_cpuid_str(EM_RISCV,
+					  "0x489-0x8000000000000[1-6]08-0x[9b][[:xdigit:]]+",
+					  "0x489-0x8000000000000108-0x91"));
+	TEST_ASSERT_VAL("riscv mismatch",
+			strcmp_cpuid_str(EM_RISCV,
+					 "0x489-0x8000000000000[1-6]08-0x[9b][[:xdigit:]]+",
+					 "0x489-0x8000000000000708-0x91"));
+	TEST_ASSERT_VAL("s390 match",
+			!strcmp_cpuid_str(EM_S390, "^IBM.209[78].*[13]\\.[1-5].[[:xdigit:]]+$",
+					  "IBM,2097,705,T01,1.3,002f"));
+	/* The whole CPUID must match. */
+	TEST_ASSERT_VAL("partial match",
+			strcmp_cpuid_str(EM_S390, "IBM,2097", "IBM,2097,705,T01,1.3,002f"));
+	return 0;
+}
+
 static struct test_case tests__cpuid_match[] = {
 	TEST_CASE("arm64 MIDR", cpuid_match_arm64),
+	TEST_CASE("Exact test and common tables", cpuid_match_exact),
+	TEST_CASE("x86", cpuid_match_x86),
+	TEST_CASE("PowerPC", cpuid_match_powerpc),
+	TEST_CASE("Regular expression", cpuid_match_regex),
 	{ .name = NULL, }
 };
 
-- 
2.56.1.987.g2ec0ab4260-goog

