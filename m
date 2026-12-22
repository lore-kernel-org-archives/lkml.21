Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797906497;
	b=lTuFQ6HOoOf3Qh9YHTd5Giwt4q0iQMgZqBHeX7xlGQqs0Ze6KWw2E58YGdoxH5TuqRGG
	 7Y2vOfMQKU8QG1lCkyzXs+q4vBHuKDIUv4/B3b3Sl77SZ4jIesLIyeCP9Vg2sxie/JdSK
	 Ly6gRFx0vr+sciAUjrURy/Kv/1iDxz/Y43jBzrsUXQHCUDKxGe+/8rOzaPalhvB4XqZ1M
	 fNU65bntZB8cEGbFUQ0ycujpclc6FcAR3hpx1210j43a46Z79lFlcKjux7Yn29i9QTIMT
	 J6ecgucmtNLfuq1XlsMfDYfoNTIkLzh9EKDeCdb210NWBFKEy7xhpCocNn/ne3EtXCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797906497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=i8nzmpbxGWf7PZsXBrD46L0nEj3qbxwR/2bwIkrNflE=;
	b=Xe7n4WNZt/sKJVdVq/Dfg37uYH4kpAkovrzrLm6K6oibU8ERnB0dRmDVUkpehOw+T255
	 rbQR/Xv6cB4tbpNZdkWjvwViEWUMm427IQVOVwQxUPiy8ltwxPGZy9dPt64LTvwgFvUcJ
	 S5W5cfK1mJjC35AFftGQcEHg+pdyo/t2CuKypyzuZwDDKqe8HdB6S2pYGADbIhfD24eiD
	 OXX96cay0bOXfwYsEJuRGgrjqdxemyypzFxZLq1+Ty2SlTwBJDO7yiyvBCwk9JyLT8ur8
	 bBG3CHIZc16dUWv7at9l0z9sMafyihaP09CJtA1jzt7YSycWaARyZ66ZlLUw5fd53Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aAVTOmUV;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 066A4606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 066A4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aAVTOmUV
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3282db206d3so718919eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:28:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797906496; x=1798511296; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i8nzmpbxGWf7PZsXBrD46L0nEj3qbxwR/2bwIkrNflE=;
        b=aAVTOmUVQrZ4MqC5A5gRVfMze11IJVNvjOg+SlxzvL5Aqmmxf5gha/eeR2bfflB71C
         yCWHH7GzCt8zX3iveNtfk3YYspv7yfWnfKSdMc6TRWKmkm4706AJypAMV67JP5w0q2zr
         +jgha25FkQpFEfHQAEtLOcUa1oFtSsyxp+N7V6AULkXB06ISSNURET9hZFywTgDRTMHd
         0Q1cxqbPvAXPcY5+WBOXSIxS0Qae8vUI9EA8oSWqEVoVT1Flejuy3Gbyn+BeQJz+31IZ
         WaDo2XiBeHVuDy1YVw1poAmlzT2xkLcYiHPP4oTESLrLxkgLjSEtklmZmMhGtqFBWkvN
         mQdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797906496; x=1798511296;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i8nzmpbxGWf7PZsXBrD46L0nEj3qbxwR/2bwIkrNflE=;
        b=K08iXaHH6fVM1dyXOboGN1vd7+9oLNQNJ6RcGEpnqQ2GumkcrWztDTFUAWHMSYLCOk
         A9+h2/Dw9EQ9Y3k35Qcush/By8V2P814j0A4Pl9Ch3x9ipD94ZoqgSrJOknb7ScHp5fS
         UyZTPhuX799D5lWjypaXGk2aAXrY72IPqXFGm6QcvUjdoHYF1MeJWsHDsi6drWkkKCsq
         abwKhWvvjyL1GUj4sMztqA8yMcGdM1ELVJCmZtpOyzgXAeualu27XvzuXBnPhH7jnjdP
         lyMi5uA3bnynUe2/R7CQGKZfGpmo8Y1AfevgfeHfDg2FsFyn9ZtXkGqhBXkag2vL3u8i
         xI0g==
X-Forwarded-Encrypted: i=1; AL+hErEkDcMIb7R4TXerlezusZ/3Hqq955yWKcwbqm/wWejOtUIBifsDirl6znCdarYz+vV+zU3x71eWxahHGMg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyfDsUtzDN/J4txLDNysEe4wnKAdLz+pF98QZva8Cw2AQvDa3l
	89Vmy2uJSQMeoRF7PZt38Ca4+saAaOrCDamCYn+lplRDePQoJgXMm2yl
X-Gm-Gg: AZFdTZfPhCqfFvV9knJtVv8aG8VaEnnZaPQ4XyHHPXXAIfRxLNmfHR1+qrpv4NXuzRJ
	L4orh///KqdYXkLJ7Us6dK0cr0+x1epEd8tayu5jmA3y2clei6M04xgiIDlDJRYSNqDgjTxmJs6
	OxZvbLPDr4572nmm48JcvoQFnXPO2jI+paUYZiZYkdoz1gmeyQjcr8UcgYCYKqvhyQGTxy0KLyB
	2SqiKQ7ApwRqAFU5lTWynNqVz3fvwLBv922xjcS4icUgjHAKRi21Mb2k3GDLmbJM3UAkHlnl4H8
	yemztdOlK4nnnExmNTtxJ+a4WrdtR5hTYCCz1VfRIMAJHEsW3VNFr62ERD94Y2eAvrbfqq/NNQ2
	CmxqP59PZ5HORlYMM32dRu6mqp3XRBW+QMtBjc82uEsTZR/rr0qi+3XHIH3deZP7g8QkrdL1PSz
	CQaiN0aOReyYDc/mU+1DHOHN207Aib+KcPsNbc13SgFzOInu4uffzQzUnRgdAnwP/frIKUWvmlx
	IE3ZkzTwSYgu0UkxJsnDH8CBTF5djeL1k8TeupCRXXnLRfUZjoevBikGCR9KU7ANJkEWe/AsCYU
	nF1y/FvWOTx6P0adPJIbmwNk/+GQxrkhen0lsmJeOLHKKwPAG1VQ+VdS4nVNfZ0Srq/e38dHFGN
	FyIsvXdDFYMEs4rp5Mu6w3cNI3j6h4hnXcx0ozfp5m68P
X-Received: by 2002:a05:7300:fb85:b0:38a:c08d:78ea with SMTP id 5a478bee46e88-38b27b00436mr816635eec.32.1797906495986;
        Mon, 21 Dec 2026 18:28:15 -0800 (PST)
Received: from [10.171.23.253] (172-235-44-97.ip.linodeusercontent.com. [172.235.44.97])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm28867992eec.20.2026.12.21.18.28.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 18:28:15 -0800 (PST)
From: Taiqi Ding <yinshibai114@gmail.com>
To: Shuah Khan <shuah@kernel.org>
Cc: Hangbin Liu <hangbin.liu@linux.dev>, Brendan Jackman <brendan.jackman@linux.dev>, linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] selftests/run_kselftest.sh: Report failures for missing
 collections
Date: Tue, 22 Dec 2026 10:27:55 +0800
Message-ID: <179790647555.33736.13837188157915614869@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If cd fails, run_kselftest.sh skips run_many() for the collection.
None of its tests record a failure, so the runner can return success
without running a single test.

For example, run ./run_kselftest.sh -c size as an unprivileged user
in a readable installation owned by root. With mode 0755 on the size
directory, get_size passes. Change just that directory to 0700 and
repeat the command. Without removing any files, cd now fails but the
runner prints a plan of 1..1, reports no results and exits with status 0.

Report a failure for each selected test, as runner.sh does for a
missing test file. Distinguish a missing directory from one that cannot
be entered and continue with the next collection. This keeps the KTAP
results in sync with the plan and honors --no-error-on-fail.

Tested with dash and bash, including dry runs, filters, mixed
collections and the installed kselftest_harness and size tests.

OpenAI Codex helped investigate this runner failure, implement the
fix, draft the changelog and verify the revision against review feedback.

Fixes: d9e6269e3303 ("selftests/run_kselftest.sh: exit with error if tests fail")
Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
---
Changes in v2:
- Distinguish missing and inaccessible directories in the KTAP warning
  and give the reason on each failed result.
- Point Fixes at the commit that changed the exit status on cd failure.
- Describe the unprivileged reproducer and the missing-file precedent.

 tools/testing/selftests/run_kselftest.sh | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/run_kselftest.sh b/tools/testing/selftests/run_kselftest.sh
index e11b0e93ba4..a971e0d8023 100755
--- a/tools/testing/selftests/run_kselftest.sh
+++ b/tools/testing/selftests/run_kselftest.sh
@@ -151,7 +151,19 @@ ktap_set_plan "$total"
 for collection in $collections ; do
 	[ -w /dev/kmsg ] && echo "kselftest: Running tests in $collection" >> /dev/kmsg
 	tests=$(echo "$available" | grep "^$collection:" | cut -d: -f2)
-	$dryrun cd "$collection" && $dryrun run_many $tests
+	if ! $dryrun cd "$collection" ; then
+		if [ ! -d "$collection" ] ; then
+			reason="collection directory is missing"
+		else
+			reason="cannot enter collection directory"
+		fi
+		ktap_print_msg "Warning: $collection: $reason"
+		for test in $tests ; do
+			ktap_test_fail "selftests: $collection: $test # $reason"
+		done
+		continue
+	fi
+	$dryrun run_many $tests
 	$dryrun cd "$curdir"
 done
 

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.47.3

