Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584891;
	b=ksL3SuT6hT1bCd4LWg/HAPV+GtTkuoYponXLdGvjJL4QnSVMz+hpym3G7FyXsw7uUklN
	 foUGH2vKRjPy7lgZR/M6tnpB64laLq/yWHQyyFsW3UQC5gDlw85kL4UaZqPs9UIBOBc3s
	 QHIZpbsJmJjJotZ6D23v7AMxAN0dVcNASg/5beZQqDlfJAjEJkOBCAL7Fqif1799aEUgo
	 TdJ0yg5loRllnEoquyu+7K0HLCqUnbQVfSHOUFPwWHQJB+TMMUS2cyx6KMFhwqT/XLsAo
	 3CjZn/aGyKfR0GS/KRu4mNL5/IoAwEtXXqTGC3j7FR1B1SH1t7R17yTL29Gjm5BJSSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=jtIhJrPiyvLjrKPIYL8YUif3LKIHXWnO66nfRlQvviE=;
	b=x0Kl0KVBVnKACSG0zacc9y43ugkPU/llluGG/Gp9oeq3QFVKQ0KLdlYqpxnLuuC+w7ul
	 I8UOLFdpAwClF9MAc1icEehCO/KObhxYW5kGIifLUlQ9Z1IMTh86Z5JvySWVDcki9Iw5I
	 UM8zsOBE9NT9oq6D8+sV445uMPCVOyu6tjf2V/yMMrBX1yZ2HFIf0UT/FGkTdvt+oH3lr
	 RyZ6E94SOQBAwFVWsOUk3YOKQVy0f2rktO1fNgTJzHTjtdPGX+lkZBWK3JanrOm3f7/CC
	 4vboapFs4MxBjJhTUW792RCwDi9zImp86Z1qWBtJeGUd70tc0sp7P27R31qU/QDHIjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JpGFRgpR;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FAF2606A697
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 19:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FAF2606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JpGFRgpR
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a65fca25so4473027eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 11:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796584891; x=1797189691; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jtIhJrPiyvLjrKPIYL8YUif3LKIHXWnO66nfRlQvviE=;
        b=JpGFRgpRBN/3Ae9KOyHET937Mz1nFkPjDb44sJAzgmQ4+a5x4pGjZsfAGzaxhggBWJ
         iLDZX4Gpg4sReIRfDWhYaYcU93X2CFLY7HBK+nj62GuB/xO2CLgB1T1eGduHGgar36jl
         W/jij87h8KpzAMhbUqwZD4doOr8ok0E4ezZK2wIcWjwKsid1jYILy+LGxmnE3adw7NAT
         bU8KvbomcktTmMJonxsif9qVtthMF6PknfwVCixZckwWHNp0I1UP4yo3dRFBgUHwUgob
         GCdTVfRQh/uoCbwq+fkz3lUZKzYsfs6BIFU+eiC5Qz1vFQkPaeY8Lt5OcXOyCYIpOq48
         QwAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796584891; x=1797189691;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jtIhJrPiyvLjrKPIYL8YUif3LKIHXWnO66nfRlQvviE=;
        b=fOmHuXTaGR04fc5oSRB4V8gZcZ6iOzS+ehvtIkgxG1v9akzK85FT+nM3J3o6M2rIso
         ifkTD/H68s4ljC08SXNvS9YtBmm47N2u9g5EVyYRG4vgtRyOwh9TGqJYs2bA1Gtc9T+7
         iQm5c7nAGfN2cWCxScfOlYJAwOtGtvOjsAF3AB10FOYNGt2rR9TdygJAHgSexvuwsM8z
         ixq/yimJYIWVDDfmqBgaQNzM3q6AmaM1m0V7MR9B6hJbiAzSqV0fhfhFFQFmDiahmiVn
         pOEyQPncuC5LJBG1Mqi5o5YwKncEsc3WZCHq8bv3xAeCSGLTIw+8+Uzm4Fu78pVk/lQL
         JXhw==
X-Forwarded-Encrypted: i=1; AL+hErHrmQlrjVi+iX5fAr2E4Bx4Mif+MzQ8UgV9aJ0yafG0REyCn4xY7mwKiRAY5/CK0aEZ8YMBsjN7F0L1Hc8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwzmOQzhvwXgANOf22xumipUlmVMVNsK2KDeH3WU/7XaE79g5S
	dyOuzQuJ2rYaGTM4hNic2JrarTDFUxOIPUlxLGwdq5mCq6z4j0LjV6po4Qc/Fsb/qdP3nnh0nZW
	cHHouToLtBA==
X-Received: from dybma23.prod.google.com ([2002:a05:7301:1697:b0:386:ce6a:b261])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:1a11:b0:386:9ef2:8e01
 with SMTP id 5a478bee46e88-38751e585ddmr7968492eec.0.1796584890362; Sun, 06
 Dec 2026 11:21:30 -0800 (PST)
Date: Sun,  6 Dec 2026 11:21:04 -0800
In-Reply-To: <20261206192116.139444-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206192116.139444-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206192116.139444-3-irogers@google.com>
Subject: [PATCH 02/13] perf test: Fix relative path for 'stderr-allowlist.txt'
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jakub Brnak <jbrnak@redhat.com>, 
	Veronika Molnarova <vmolnaro@redhat.com>, Michael Petlan <mpetlan@redhat.com>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Jakub Brnak <jbrnak@redhat.com>

The test scripts for 'perf report' profiles were failing to locate
the 'stderr-allowlist.txt' file when not executed with the test
subdirectory as the current working directory.

The path was specified simply as "stderr-allowlist.txt", which relies on
the current working directory when the script runs.

Update the path to use the directory variable '$DIR_PATH' (which points
to the directory of the test script), ensuring the correct file is found
regardless of the current working directory.

Fixes: 241f21be7d0f ("perf test perftool_testsuite: Use absolute paths")
Signed-off-by: Jakub Brnak <jbrnak@redhat.com>
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/shell/base_report/test_basic.sh | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/tools/perf/tests/shell/base_report/test_basic.sh b/tools/perf/tests/shell/base_report/test_basic.sh
index b7f9330c5a14..64031f170d2e 100755
--- a/tools/perf/tests/shell/base_report/test_basic.sh
+++ b/tools/perf/tests/shell/base_report/test_basic.sh
@@ -240,7 +240,7 @@ PERF_EXIT_CODE=$?
 	"# Overhead   Latency  Command" < $LOGS_DIR/latency_default.log
 CHECK_EXIT_CODE=$?
 "$DIR_PATH/../common/check_errors_allowlisted.pl" \
-	"stderr-allowlist.txt" < $LOGS_DIR/latency_default.err
+	"$DIR_PATH/stderr-allowlist.txt" < $LOGS_DIR/latency_default.err
 (( CHECK_EXIT_CODE += $? ))
 
 print_results $PERF_EXIT_CODE $CHECK_EXIT_CODE "default report for latency profile"
@@ -255,7 +255,7 @@ PERF_EXIT_CODE=$?
 	"#  Latency  Overhead  Command" < $LOGS_DIR/latency_latency.log
 CHECK_EXIT_CODE=$?
 "$DIR_PATH/../common/check_errors_allowlisted.pl" \
-	"stderr-allowlist.txt" < $LOGS_DIR/latency_latency.err
+	"$DIR_PATH/stderr-allowlist.txt" < $LOGS_DIR/latency_latency.err
 (( CHECK_EXIT_CODE += $? ))
 
 print_results $PERF_EXIT_CODE $CHECK_EXIT_CODE "latency report for latency profile"
@@ -271,7 +271,7 @@ PERF_EXIT_CODE=$?
 	< $LOGS_DIR/parallelism_hierarchy.log
 CHECK_EXIT_CODE=$?
 "$DIR_PATH/../common/check_errors_allowlisted.pl" \
-	"stderr-allowlist.txt" < $LOGS_DIR/parallelism_hierarchy.err
+	"$DIR_PATH/stderr-allowlist.txt" < $LOGS_DIR/parallelism_hierarchy.err
 (( CHECK_EXIT_CODE += $? ))
 
 print_results $PERF_EXIT_CODE $CHECK_EXIT_CODE "parallelism histogram"
-- 
2.56.1.915.g69d5ec7298-goog

