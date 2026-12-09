Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796788827;
	b=B1OVEcb9+tfCpfL29NxIyna7qYmpfPfZp+VhMvAWdCvMB0iWC1Pqy3aVMeGrGMKqYize
	 SFPM3vHTRIZ407AR/FXl91MaAnCSTQHNygUuaS1wSqDkG40+88IKoySFO2CES8slwfpoZ
	 F2jQpe1FyQUxB0/NKc67pUAxhq0cdHux+RDEdlPxlJMR2mZFqis8GPAUjoWtwws/XfX/T
	 FQk5dPpSFdKkcG0VgGEO4C9FRtBEhLGWC7gzAnuZRw38tfOaRV4aLCxVlg713KcpEckxN
	 x7zI3VxkZPLCnG3PYSPLrTNqtpAqOF28r/KCFhuayxgMMsmwrXVUIeQU4MF57duMFBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796788827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=cYiDRxL6NkonjCidtJ1sJ4sWPagbR9wfHC95X3FRZmQ=;
	b=yOuOyucHtJOMuzvyXAWzgE1YwzwB1AX4tc+6b7oKwxp8KQI3YtHhO7HV78m+VkfVSCFv
	 6S8kZ9FUktrhLL0R4AcTHSPkZkk/9FxDauWSE6kC+tDMcaJ01c1sVQCZicyN+AA39Pgpc
	 XlZpGqAbTiwMTGH7naF6U4YNiKH0cSTUTOG0lHpiEl7TSv2iCi2w60nGOpogFR/PBZohI
	 1SdBQ3oiflcjOzZny8CgajOGhkOSHNt7IvGcrKdNgHkCvtfOi1NmPeHw13rqjJtFzTgtl
	 tw2Zq/1QrAzhA/d7swRXtaUMg0z63DOErtDLF5Zn4sUDPFXBgeYkDg3NNYN8SlM/eRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WCWH9jTB;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B09B3606A33B
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 04:00:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B09B3606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WCWH9jTB
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5d5f5190fso618927c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 20:00:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796788826; x=1797393626; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cYiDRxL6NkonjCidtJ1sJ4sWPagbR9wfHC95X3FRZmQ=;
        b=WCWH9jTBAVaWAcQ5LZuhTTd7R+8WoApm0Y7rMVVtuk9JUFyfPzVQRsuw9f7K6Ihtdz
         zOCcJmpRyUn6akxNlgcW8l+f6zf3QY36vHzszz+8Wapay1tv2RNfGr515WfMOwzugfah
         o3IYx8wdzX5dp9/2oKM4UPQpfyxbm1ODq6FyGdLRy8LZmZkm7QOh3ozXOMk5qor8Dq2E
         QyOFose6Jky9w9pMdPr5s5TQDPWVGheFdz0rz8hL5/QFfl6feiIPaMGycQj3WeoXhjfO
         a/zmxPLtpxxBMKo6Ha4zL/q9r0nW1Dntuy7zURORdflU6wFwtw98a91x2socLdG01GqB
         aEKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796788826; x=1797393626;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cYiDRxL6NkonjCidtJ1sJ4sWPagbR9wfHC95X3FRZmQ=;
        b=H8AEmXyMjccMZu/QnRN7C1r/puH9f6iLrZmzMRGcOFEsMgXXtpmqTAjhOwH26eUpIg
         PLdPScvkcGgjGu3aMNWrejntXfFVFORtWKwvBOsy9omzG0UDvv25dWvYAa2LRGYqjn7b
         Kdx9pZXsp8auywIH8nvhP1qK/1TgDaiK7PQ293RakPFdeYe0Os/EU/rbvkPtAF1uD8zW
         YyTa6faDD6k6V7w2IOKPak5wQMh58rFVKrrj1WHZeLTBYckYVVo16buEMElKcAofOv0b
         mFkwJXPxslWUSvz400RW9IVtAZypltf3sDf/ePyqDACIsjzpGM3/xcElnHGITmp9fM/+
         Ul5A==
X-Forwarded-Encrypted: i=1; AL+hErFVIujr4eQGKkZOkdnLYzyeu5AngiiOTLp5JdCVi8ORBwBaPk/McqJNS8acq929Dio3lhH8Rpv6puhFudE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+FA54xFmbS06lX3orziBQTZXlcEhT++cocB9MLBFxyz5CbNV3d
	8vftbgnoltr8Ry78EiOi+jfoPcGWuG4seFcy3AV7ws1fvK7pr+a20DyhUkQg8wD1nwGun1ghmS0
	nRgCGRJSh+A==
X-Received: from dlgj32-n1.prod.google.com ([2002:a05:7023:e60:10b0:1b5:f8d2:d2c2])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:ea54:b0:1b5:b04:139
 with SMTP id a92af1059eb24-1b5fe652244mr1037052c88.0.1796788825133; Tue, 08
 Dec 2026 20:00:25 -0800 (PST)
Date: Tue,  8 Dec 2026 19:59:41 -0800
In-Reply-To: <20261209035943.18788-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208215047.2349040-1-irogers@google.com> <20261209035943.18788-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209035943.18788-16-irogers@google.com>
Subject: [PATCH v2 15/16] perf test: Add CPUID matching tests for other architectures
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

