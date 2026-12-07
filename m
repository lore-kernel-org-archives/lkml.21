Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618056;
	b=vWbVJIl1yuIvo9O+mQkXbH9JQUaqZ9nO/zKkHXPrdkLMFLqFb/J481NIdsIfYf+hZKtB
	 yXfl6Sn9eXT6R2xxP7H+fP9Oi73YXloKlu3nYh/FTX2bCkCyLJgDybeN80V2oC7iQYbjj
	 aO1y1ZEDGdw+JySsKuuFgHpAZkagLTMtcav3SEzPngZZfzB382E3nAtqiBksPCIHvrm+b
	 iSoC5zeapnkRDe2Be0uYaU4SgBuE/kuyTNTfxqXapN8K2RQaJBhPfeTDSCKgQ4u0pptii
	 eYYgfeqXiGMN34HYduI9Y85q5F5imvsmk7KbYKf0y7/WzdJ2Kifx8EqqN83dUSF9H/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=EmWBREbL1Drh0hbK6bRt49vAAGeom9EIAZwtuyNlHwU=;
	b=1wESJ45YBPBQEFn3S5gM4QME9LikPAZVOscyeQpvaasdRI6JzofR6Bke3gbiSIhNQZmD
	 0KWgU2T0E1mp0GlloNjkQBffVq5kElekg8zdlMNXEJVaImlnGiLLdpbdQ1l5+4jKkJQYR
	 tpbokbhHa/9p5vhr6MduFomVZRjYyJwiD01UY4mExTGI8VHIIN2tFd+4IWDBDOkFrSG4b
	 XGvkdgIcEmQ/jYTxq7ymasfhj3o1i6e+/+SKrMRFsa4tqNgyZ3wYviJBoWgJ7KVqmnSz9
	 tzB91ksrvRDfzr4dpx3s06KQRl2jBkcQMl/Nfq8VROfqe4H7Qn4rjFM+uSFa6q49zpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="PLoU4Y1/";
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E78D606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 04:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E78D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PLoU4Y1/
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5e0a8cdso2818808c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 20:34:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796618055; x=1797222855; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EmWBREbL1Drh0hbK6bRt49vAAGeom9EIAZwtuyNlHwU=;
        b=PLoU4Y1/AL//xHOD16wILlq39zluu/0rG0EPKktFEstrjJ118jhy9UIBLYS4DD2tGB
         ggK2AWM3aOp0vMrGV0IYfeus+etp7skmESzd5JpTeUIuM4ygJkVHFDKA/ksfCtQTUfhD
         43CveF1l0woAbV/pvB0r9Ce8nuQTDXLrV8Cl4L7bvQjDZDPga9MHEaPZjzMEBC9s7qU/
         ibO0+7efZeF8gOUa651WbyNSYUmuvv1w+XQ+mTl1ICHPogz0v8KiUHZSgm3c8P+kumCa
         CoohLroTJWWDBejJ1AEWM9HkXr7KeAeXB6uEr/PqaNuvWXn/V6w1O0/BoJZrqd0amNeH
         zHtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618055; x=1797222855;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EmWBREbL1Drh0hbK6bRt49vAAGeom9EIAZwtuyNlHwU=;
        b=xjgaKT+aezyyg+dznxbT7WGvBAt65req50sjQGwOsKvvKuy77RVlfiTUq66zcWYZa7
         qwrIzknu8Q6S7N142zNMhR0YaQjsDc4pnTrSF+F1hTSq40qIDH2oAih5usbBQUseKIqz
         umX2YXkRPFoj0KqX7C/fV43IFI10lziCglo0U9pgI8Vyf3c6tMZStm9Qo7BEREgnlYCr
         p+4QUMdePMAkdisp/23Y0jwRsxa+xDZEQ9+FG7l7P5STdQSc83Vw6y3k2TyqdAI/z5EQ
         IlBft5fFVOm/wdQgmWhEWOw+8S+4GTy2FHkzXlBavM+xN/DPt40uaStxOlilz8NYGzyh
         wL4g==
X-Forwarded-Encrypted: i=1; AL+hErHDQKGqQZf8YgHrF63Kwoxhs8bWYAJCwJnOzml6STV3yV/ejmbEEiKWgTDi0SpPjhV8aD7sitVwWc+yB5g=@vger.kernel.org
X-Gm-Message-State: APuU4Z84mSYW9sAxcvLsdke++hPDr5D/pymF9hz1SBY2TYNjTw79u4iO
	qhGPa1KhuOP6gdDm6r2cAyP6OjeB67C3WP2/lZkcm9aU0fitVYs0vcOwdOdbP72k+6Bwt5HRrV1
	7+/xCezL8ug==
X-Received: from dlah16.prod.google.com ([2002:a05:701b:2610:b0:19a:484d:c761])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:ea55:10b0:192:74cf:1db2
 with SMTP id a92af1059eb24-1b5ed0cb45emr1697027c88.11.1796618055109; Sun, 06
 Dec 2026 20:34:15 -0800 (PST)
Date: Sun,  6 Dec 2026 20:32:59 -0800
In-Reply-To: <20261207043316.1158103-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207043316.1158103-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207043316.1158103-17-irogers@google.com>
Subject: [PATCH v4 16/32] perf test: Add CPUID matching tests for other architectures
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Test strcmp_cpuid_str() for the ELF machines other than arm64: exact
matching of the test and common tables, x86 stepping specific and
stepping optional matching, PowerPC PVR matching, conversion of x86
and PowerPC HEADER_CPUID strings, and regular expression matching for
RISC-V and s390 CPUIDs, where RISC-V's hyphens don't imply an x86
stepping.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/cpuid-match.c | 81 ++++++++++++++++++++++++++++++++++
 1 file changed, 81 insertions(+)

diff --git a/tools/perf/tests/cpuid-match.c b/tools/perf/tests/cpuid-match.c
index 83e2ca39a853..7b06dbf65335 100644
--- a/tools/perf/tests/cpuid-match.c
+++ b/tools/perf/tests/cpuid-match.c
@@ -37,8 +37,89 @@ static int test__cpuid_match_arm64(struct test_suite *test __maybe_unused,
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
2.56.1.915.g69d5ec7298-goog

