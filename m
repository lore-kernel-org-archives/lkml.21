Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584904;
	b=eeqWMPT8OPmHBC16Ijv0rgERMJ/3B8ULXm92fnFzve72Qiy4WtdPjNUoqND0vgaeAVxb
	 0Bhclel/CDXBVPbp3qZqIGVV71dNSliTWgTeeJPZ4t/d92thXf/NL3Nv3OpRMcQAOgD9b
	 dSQlw3smc1LNOveL1BJcViayMswbUoAhQwrFWmf89ZslCjL7jhnJJygegmGaZfcT7vI37
	 oETAq30SMiFzy6gUZJfL0JJoWAUI8Q1214P18h1noYmoj3HdUxQUmIh4BTtwQ62Fsix5V
	 YOam+UrAlP0yuILUm1/3SnhbShPuXToqXV4i3El61X1HgV6G423fc5ot4OKDCEd95PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Dko/BaCf8AOypN6Y3IiP2ovl4TgULM/WoBCW34RW/lw=;
	b=T6ee5e1RvpCPqPOKVRNSeGp3XUwMieEiD07dp04fzT/dNweVZrpOD0Q4XCr9OtkksxcL
	 wQKwUpjICkF/rSR3YJMvX1MW+Dx/pXr/EWOjpNImhtq+s49UtpNcmo363pO/MEFiEe3Ak
	 AyXPaFk3uw6nCGKWd4K5W7wmpaSHSyAxGiKrPTfoHju5e/pqsj1d1ipEE9+Of/pIjgnod
	 3ISeu3fVCd5+PeFHxp+sBgDHFnB1+Tf+e8IDzpgeyspcACksdv5TAwU6puYmj0AxHHie/
	 86FTQReBQJ3wE7WshSFBclul5QEWOC5miXeqvlX+r+nbcq/iuqIec63zI3cPv/dRPGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FPnasakn;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BF86606A322
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 19:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BF86606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FPnasakn
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso3944573eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 11:21:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796584903; x=1797189703; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dko/BaCf8AOypN6Y3IiP2ovl4TgULM/WoBCW34RW/lw=;
        b=FPnasaknJH8AQIIF61DU+ZqT2AGGcL7zVj07QFwD5dUZ+XFm73udCqp9fLpVc5I4O9
         YP4VbdxLRNpXJMb7W6IOqspeD1uWcFIRpw1fHMHdKjKa8c511qqPJd+H+YW+NmRHTplv
         Wsp2gAQQ0r/SvG9VGlGyqXDlDdnYIT5VSjJXFYv8DYEzPf4iWI1RPkdhZEGVM8wT30+U
         eBt+VDj0FUP6bQC0K8SQzJcJQB9vQpXmQ/gv6m9NYPM2xoCo1Klw1rX4zraDJKHgBOFT
         rMWVRf2QiPfMkkCtHDOREIpsND8qRe71KMhsCOJED8Hab92ngVkzxMdKbC2qwp3pMiu7
         walw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796584903; x=1797189703;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dko/BaCf8AOypN6Y3IiP2ovl4TgULM/WoBCW34RW/lw=;
        b=JVKl3IexA8ldWXYe4wvIBxX0hgnbDZM0MJfzZBLV9yopgC+By6HxlHtrDPR4yf+TXk
         dsm9ix4w2ATjrWPO8N/5Rx5X0jeB4YsodPWFXu/aSpx1SMjQZhE7Ncn/xdREfAVk8R0K
         ngGUyvyNqDYmg68eJ+VkBdsc8WLcT6xcTqsdb0sRnk5Kr6954Kd7YYU403y8cAgq7O9Z
         ORL+7fls/7CFXMh0Yq5w9LpZruC+vAD2AAcIXvmH/RZWQk7Udphql+wce3/nDs92hfAE
         NXidZ7/3yvxK4hZnD/xqhNZfnXZfTfJhk8ko+kfuNnvZm816SiGGic6dCHpYyvNo1pUZ
         khEQ==
X-Forwarded-Encrypted: i=1; AL+hErEfmpGEC6rgUgvLfqTQTnRmihWfD+aXMfyUxe99wFJ6KeKZEFCGZhYs289bvrAUsqQTmyUcsnGlE+XeXkQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uETw5AIw2BKe0RrQKOmhWIML47iCCbh6jsb4WoeULdLA1jYWHnA
	dNZczuV+OkRF0W/9ray4Pa72KBe/oIigGtwSTTYW1oohIB60H8v3RyLovVPs+RtMyRvQSCvcl4i
	I5XviwxNaoQ==
X-Received: from dybvu13.prod.google.com ([2002:a05:7300:f80d:b0:387:48a0:a074])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:1827:b0:387:235e:da0a
 with SMTP id 5a478bee46e88-387521b827amr8099004eec.22.1796584903014; Sun, 06
 Dec 2026 11:21:43 -0800 (PST)
Date: Sun,  6 Dec 2026 11:21:07 -0800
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
Message-ID: <20261206192116.139444-6-irogers@google.com>
Subject: [PATCH 05/13] perf test: Narrow test filter in test_test_junit_output.sh
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jakub Brnak <jbrnak@redhat.com>, 
	Veronika Molnarova <vmolnaro@redhat.com>, Michael Petlan <mpetlan@redhat.com>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

test_test_junit_output.sh is marked (no_mlock) because its nested
"perf test -v -j$result util" run is intended to select only fast
in-process unit tests ("time utils" and "util": "String replacement"
and "BLAKE2s hash") that do not map perf ring buffers.

Because perf test matches arguments with case-insensitive substring
search across both suite and subtest descriptions, the bare "util"
filter accidentally matches any test whose description contains "util"
(such as "Show CPU utilization" in base_report). Matching a recording
test violates the (no_mlock) contract and runs perf record in parallel
with the rest of the test suite.

Specify the intended unit test names ("time utils", "String replacement",
and "BLAKE2s hash") explicitly so test_test_junit_output.sh continues to
exercise both single-case and multi-case suites in JUnit XML without
picking up unrelated tests.

Fixes: 1938d59c05e1 ("perf tests: Mark the shell tests not mapping perf ring buffers")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/shell/test_test_junit_output.sh | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tools/perf/tests/shell/test_test_junit_output.sh b/tools/perf/tests/shell/test_test_junit_output.sh
index 8fc92e083c34..ea888a91586d 100755
--- a/tools/perf/tests/shell/test_test_junit_output.sh
+++ b/tools/perf/tests/shell/test_test_junit_output.sh
@@ -31,7 +31,8 @@ trap trap_cleanup exit term int
 test_junit_output()
 {
 	echo "Testing perf test JUnit XML output command"
-	perf test -v -j"$result" util || true
+	perf test -v -j"$result" \
+		"time utils" "String replacement" "BLAKE2s hash" || true
 	if [ -s "$result" ] ; then
 		echo "perf test JUnit XML output command [SUCCESS]"
 	else
-- 
2.56.1.915.g69d5ec7298-goog

