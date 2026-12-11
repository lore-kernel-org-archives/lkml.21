Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997442;
	b=j6J7GKW8qLrHayii0XS3TjQycS94JFcp5IJ6F7CaWYeOD8hIdt72T+zcuXY1CoFYIiKX
	 O4g3QSfKVZdNlEGFzIZylT0OKlKfghIhLhX+nHKi/0iVPx64hp6fAgo9S61lDM3E6pVo6
	 cJ6NqHIjVnFAqclcg6Kpiq2z+rK2TKLWFOD2Cm9KyMf/dKHdrum4hmw1BShXSMmnJr95b
	 /D+UUQWKRSn8VD73/ACI46hnmKZXHArmy8Isv7uWgtiLqXT6/DkzdRju6IUguKvkyTMAV
	 iJBkM5136CtDcj84oWuguV6oylhXSolit6hgRcv5800r22RnOwUSAPJ8L3a6SGCQycA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pI0O1mIICrGwtJYtKoqWZPQWvOcaFrNdlox1PIW5StU=;
	b=48VmByjJRBXHDLYPqH1UzPDf4oKn5kU8+SXGA/IRDbuxvK/tCIUNi0bsOP5+6lNj4r9z
	 i542UCc+aTCHRGB2b1NQHNqRo0/ZDT0vARlStzVsfJBbcgXji8NuulCRe/MySAcfHjokw
	 gddpY/reT5oMS7J1zWho56dFPqGm0e/qLy7AYkRIGaorXaBavZKpb4jdXW8NP8ZxdZcEY
	 vrxWhko/p7t6PyqmSig7LimwOe8l6IIJW4UMnjAURN0oLrU0ywC/75DBrd0Ax8C+NHo8L
	 MTwQ+WVElt5/gXDDm8X2S0jgeTuVJU5dbF+D3x1HupjvfYZqu8hrp7OHTQ+RfywXQTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YuvEwb9m;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D9FC606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:57:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D9FC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YuvEwb9m
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38190551625so1371222eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:57:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997442; x=1797602242; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pI0O1mIICrGwtJYtKoqWZPQWvOcaFrNdlox1PIW5StU=;
        b=YuvEwb9mEpITpqBWbLSfL+oHRpIRC9W8fnj4ACqt2Lj8i2KyaqWmT2jd+5fto43ZK4
         h6OCqmjMpU8xIXPh9Q4PemgCVEGoyZLLyIQ1XrC6fKGkHqFnC5WFq3eHs2TP1/NRnL5F
         bCEma39fyzpbirpijye9Rjt3whcv3Az+oMJWbaBqfBql7niPfC3caWxTlyUjqnTzfvqj
         RtKGacTx3z1E5H3GDHdqxCzyQXFupGqtxXlZuIY5ya8Dkv9ain5BChPsgtWDR8s7RzrE
         x0z95msccE0aRZmddkeJoqTtAFjWeDL44zycWk4guHNDFEQrb3SvSW6v2FhCUySo/Etk
         bRxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997442; x=1797602242;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pI0O1mIICrGwtJYtKoqWZPQWvOcaFrNdlox1PIW5StU=;
        b=dXJr8BRS4oXGgpHYVeZtvQNqgbfvF5+npZkgyJaMNnLgP2MM58DE3jHrtFhKrp+Pu0
         6MqCrgfjSUCm/jvTeuTjj0tsTY6HAG14X2jo3AZ04I4v9bfZZC71OnW5UII2B6xogtxH
         uYEsaDrFx6mX9Tamwi1gAq0/c8r0koeuAs1nxh60LYceiS3QQhgthEeH5rXlWyCvhs0u
         ZobPRznYb7Tr13Vh0yCr6mVm5NXvOnJ00ZbgdMi9M2foSb/XAgNsek/AYj//Cd5zqM75
         3DJfuUZbZBeLvtJza9S0Qkji4u5vUZe/m0NAFbSqYo/KmHj4fKjZA+GfrNGGp4sfO8aO
         bKjQ==
X-Forwarded-Encrypted: i=1; AL+hErFhqmUfEObPmPF5dm3Eh46zzizgueRCzTfbw4LVL1S3NQOYgCHMC6xo1tp4LrDON/i7ExAYCAoRJ9CrQ34=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgI4NsOi1fGTQQZ1iknUjPk40uL90b53pxzwB1UHJsQ5FqT8ik
	NHkG0drv87z/ITlXrCALCttlKNjkZiAiMLrmCUIwVQYKB+GkWfbVISP7
X-Gm-Gg: AZFdTZefxjAjiaCfVo6/NYbCjTq+9Ke9Nwm6kpA7j04VdaXd34D8uCp2kzSb9UiFkpo
	v/b7jSD0YXNeZ5LVyyE0vsoa/y2l2sxLcB4lAwgrzznX6MHfsSQ5yecStB4csrDMk1PSUpEQxoP
	hzW8oaNADDbbaZWtJ6DDnAkQsNusEl+ro7pc4/+HzWPFt9ID01UFE2jp8HnFIy5kE5bJhloAE71
	+tJuhAlri+D2+3BjkvZHTS5hOdtTqu8s+Scy0xvthLvhAYPHA3BHdsHwbEiag1UxqCgxDKYTb68
	22Pk3bofSSeUfUyPqKBOggeQhyqkEFdEGwrwXhNYpZmocevtmVmBEqx2eHw+YjZ3yveT8k79emi
	pgm3+qRJoTaO4nFCw76dLkTDFZTTWQ8MB7Yd5a3z9UN43rnSSl/fVYfMQ2ooEMaptCs99LBZhT9
	G4t34XwjlG51nWShfujeFNVZFoNOwvhNqEsacewAXmCVfkC+efDqu8A3ZrQeCFHLguHkvsBMhLr
	NIguz9xjuRIQnAashFIkbtQQgXIyWZZCZjCVSyhWbH5tDvFJ2RPIF0IuG+3IA7lgVQ/oT48kt7U
	DALBcj9gqfqfvHvvSLqDsNag+yLFvnzt1K3QNRqnSmquMKWD0nv6ZiN2mCskhfIaBucLQcYMfco
	HlEd2/41aGrOC9gfWzRjYIzy2gBq6ybpFlc0XZpCvSUI=
X-Received: by 2002:a05:7300:54d:b0:387:2fe5:907b with SMTP id 5a478bee46e88-389e365cc43mr3186898eec.21.1796997441525;
        Fri, 11 Dec 2026 05:57:21 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77970a9sm5841665eec.18.2026.12.11.05.57.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:57:21 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: dave@stgolabs.net,
	paulmck@kernel.org,
	josh@joshtriplett.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	joelagnelf@nvidia.com,
	boqun@kernel.org,
	urezki@gmail.com
Cc: rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	jiangshanlai@gmail.com,
	qiang.zhang@linux.dev,
	linux-kernel@vger.kernel.org,
	rcu@vger.kernel.org,
	dwmw2@infradead.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH v2 06/17] rcutorture: Compare console version counters exactly
Date: Fri, 11 Dec 2026 21:56:19 +0800
Message-ID: <20261211135630.1294602-7-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211135630.1294602-1-kunwu.chan@gmail.com>
References: <20261211135630.1294602-1-kunwu.chan@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Compare unsigned decimal counters as strings so awk can distinguish
adjacent 64-bit version numbers. Test progress and regression at the
double-precision boundary, digit-count growth and a decreasing
counter.

Tested-by: Paul E. McKenney <paulmck@kernel.org>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../bin/parse-console-progress-test.sh        | 12 +++++++++++
 .../selftests/rcutorture/bin/parse-console.sh | 21 ++++++++++++++++---
 2 files changed, 30 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh b/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
index b91299b55455b..cd429bb47b5b4 100755
--- a/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
+++ b/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
@@ -78,5 +78,17 @@ check legacy-regression fail 'BAD SEQ' < <(stats 107 ''; stats 106 '')
 check legacy-nonnumeric fail 'BAD SEQ' < <(stats 106 ''; stats broken '')
 check legacy-initial-zero fail 'BAD SEQ|GP HANG' < <(stats 0 ''; stats 1 '')
 
+# Adjacent integers across awk's double-precision boundary.
+check double-adjacent-progress pass < <(stats 9007199254740992 ''; stats 9007199254740993 '')
+check double-adjacent-regression fail 'BAD SEQ' < <(
+	stats 9007199254740993 ''
+	stats 9007199254740992 ''
+)
+check digit-growth-progress pass < <(stats 9 ''; stats 10 '')
+check large-version-regression fail 'BAD SEQ' < <(
+	stats 18446744073709551615 'wgps: 1'
+	stats 18446744073709551614 'wgps: 2'
+)
+
 echo "1..$nchecks"
 test "$nfailed" -eq 0
diff --git a/tools/testing/selftests/rcutorture/bin/parse-console.sh b/tools/testing/selftests/rcutorture/bin/parse-console.sh
index be1e943ca4d51..d63fa43864ad4 100755
--- a/tools/testing/selftests/rcutorture/bin/parse-console.sh
+++ b/tools/testing/selftests/rcutorture/bin/parse-console.sh
@@ -69,24 +69,39 @@ then
 	sed -e 's/^(initramfs)[^]]*] //' -e 's/^\[[^]]*] //' |
 	sed -e 's/^.*ver: //' |
 	awk '
+	# Compare decimal counters exactly.
+	function countcmp(a, b) {
+		sub(/^0+/, "", a);
+		sub(/^0+/, "", b);
+		if (length(a) != length(b))
+			return length(a) > length(b) ? 1 : -1;
+		if ("x" a == "x" b)
+			return 0;
+		return "x" a > "x" b ? 1 : -1;
+	}
+
 	BEGIN	{
 		ver = 0;
 		badseq = 0;
 		}
 
 		{
-		if (!badseq && ($1 + 0 != $1 || $1 <= ver)) {
+		sub(/\r$/, "");
+		vcmp = countcmp($1, ver);
+		if (!badseq && ($1 !~ /^[0-9]+$/ || vcmp <= 0)) {
 			badseqno1 = ver;
 			badseqno2 = $1;
 			badseqnr = NR;
+			badseq_invalid = $1 !~ /^[0-9]+$/;
 			badseq = 1;
 		}
-		ver = $1
+		ver = $1;
 		}
 
 	END	{
 		if (badseq) {
-			if (badseqno1 == badseqno2 && badseqno2 == ver)
+			if (!badseq_invalid && countcmp(badseqno1, badseqno2) == 0 &&
+			    countcmp(badseqno2, ver) == 0)
 				print "GP HANG at " ver " torture stat " badseqnr;
 			else
 				print "BAD SEQ " badseqno1 ":" badseqno2 " last:" ver " version " badseqnr;
-- 
2.43.0

