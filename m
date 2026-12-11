Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997448;
	b=cbqNg9n7focN2wUcIPN+CxnhUZY4OvwAwzLkMQQq4FknMj0TWM1ftKSUV7YK06l8JvNz
	 v/6xhnai8r5oqVXOKH02jWddJcNhltohlO3x1NyvjCr/Bx5iWTu3dI84qr230OVEBh7He
	 yOvHvMV4Ygfq50ly1lbPEpOlMApdtR2E36R8KFDDu/kvrHYF+UL6Y36rW2s4DHr83DVwf
	 G0HMG30YVNlSRD5IaXkC92bLgO1FbZF5A+x0p2Q2XAzhCqcpW1qsTzZF2AJAOeerfAx0P
	 Y599Vok1ZBRdJgpbcaGDPFis4wZMxvT8ZMMQtdQE+j8FKJwjXBu1pPSce4Wh17pBuyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Pmm5yt9Hclp737jCucdX/Td6iLcVTcAjr1GUxrVVPbs=;
	b=kfgyaJpjZXvShj23tmMR5TQUdn3r0lFHgIf8KdMv0fWYk9BsaWAFd+RZSxsi3LMdnvWT
	 0tVK+Yx7rLhOff+bVkCKJTSv3/4JJvlb/2E/mlxHSLRV3AiXyp7CwLDZ8mKdAN2S9vKXe
	 MA5BFCOaNJ31URQlwerB2QuO6wwKIsAmfOn7NzJZWo7ELJAVoew/MijJNSxi6L+N/zrZ/
	 Wfgd3nllU11qWSdEZwbT/XQyfrg9/irljr0IaJ+ngQnC7FNfCY78w7zOTne0Fi00cP2or
	 4TJBNep7q9M+kMpAVrZQ41HmiPr+onmT1cnrha/uv8jPfzIOIM4NXRytvZyVLSQCoPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cfPZWaVF;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 154FF606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:57:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 154FF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cfPZWaVF
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3874cf7625cso943910eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:57:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997447; x=1797602247; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pmm5yt9Hclp737jCucdX/Td6iLcVTcAjr1GUxrVVPbs=;
        b=cfPZWaVFzKVTMXRE521hgvWi94X5qlTcALfnip4T2Fs6NebTJFxhudzK4oZDOf6xKr
         Jn7EwVvS4hNGMHM5t7MIaOao/SEKPX4hQVil4xKDtk776YqzhN3BV87y5rma52toA3M6
         6teMXQlfCE7cZpHCR641+ezy7LUIBxjx3PC1BkVbBfDKCM6wASL4diOoP7B2wGVOfV/S
         26S4eJavGLW0XjPQH/k6rJR3iw9V2RnL/AoA5LJ3+EI1bSHwV+T6ttZKsHnyI+rXL87S
         JDdLV6Vubgif8hqW6jWdHfbmx6fqjeCKGb4dr0JOj/J7A3qnMqOA7fZVzLBppQqt296v
         inqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997447; x=1797602247;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pmm5yt9Hclp737jCucdX/Td6iLcVTcAjr1GUxrVVPbs=;
        b=oCeVDgSiexRkQhy8Cz7OBj9P+tCzrjfDzIsGejmnEo2blSvUbDQp40HGZza7V/3IXy
         m88Gf3mZXWc3TBed9Wsbx2h4wjhj+9FoVNyp1yH2LQTE+0BqDIeSWXWfyduCJXNa1TQk
         z36YdmhS5f7ThWZ6g3btTSxSHQkkz2flnqvGSrM92eAQbsg4RlawpjNk/fMhGK91DEDJ
         QBniA6Yz6tPPBZ6rnBj1Ads19V6HhN9aNb0lMftS8l87l9ArKleNeIFRAFoE/S7HEkKc
         RsLsBtdNQQBTWYgYiXn+6VBVgi5swpnLqYkvPdGq3Lp4aF6VKkEGXUiBlmMsfNJDq8GW
         CUQg==
X-Forwarded-Encrypted: i=1; AL+hErEzvnOzeEcMAgbf5DtMdHttt7LqrumRqAYQe0vuTieEccPg/bPpdi/t7IqNrv8xrXzqACFERXQS1sm2cWY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGoj7jx61aorJuaj6Qti56Sb7TwL+6D8J7ufQmt+aU19hn1iVqo
	R5zrMOAYsoNIeF9cLzrt6U+qyUMD60zOdzMEsiTpNq+jTk+sc5yntg+i
X-Gm-Gg: AZFdTZd5fslyibNJn8rPMgq1ySdUvlSbgxxis1scIIrVAQQZpYB9ktyICt3nzWFGlHA
	Hv0l72tx0N2xMogjq5lurp4fHyTJ58B+akKZ7Gk5AKCwGEJb1rdzBEHD8uaPVbv+dyeHOQcaKOG
	5NggQdNH/d4ZS+gY1ih3B47ZPQ3u8/EIMozcEF3EAivLKJ23mIRXq+pMiqmHKO5+W8h557HDgkC
	PrZr+Cu72H2xQC2fvANARxzlqw68w6SOa3/+DAV52z0KTykaahf/R7AjtwPfnso+E/63Yuzyu7o
	s85m1NlZD/PbUwVf7cYRIVjfoiXnHtMUA202wogau8Bv8pgghiqSs94O4jS5Y3tRS+g/TaUYEoO
	1jBcdBzINbj0K/LMx96cWh/ePpO4Kt9N+mV7oYdqJvZfYejaMoIve1Hvpw+QVlvmHbApNNtHnvi
	4gKXwjcUNCW4TQul8hKzCavzSoT77ItLXlIdGDaRXA4lACR1ZyZkWpAjlKLS97lAPFMFozZwTip
	qWVZJlpg+uQTUmLdGYL082jPXalR8QI2DjQ8aBBx4GFEXUAkQad3pG9eOFoSQbuh+lEH98qvGfb
	qphl7kkqtsV5x63tJjw9y9WUEs3n/LCasJJK/N2JIrXu+ixxJLYjcmQOttLhpX0N+o2cFT8Baz0
	uvstEmg7JsRA0lbB53rvIDmQtCljxY/Dp9fNlPqFn31A=
X-Received: by 2002:a05:7300:6c2b:b0:387:4c40:b799 with SMTP id 5a478bee46e88-389e369a156mr2416092eec.39.1796997447127;
        Fri, 11 Dec 2026 05:57:27 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77970a9sm5841665eec.18.2026.12.11.05.57.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:57:26 -0800 (PST)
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
Subject: [PATCH v2 07/17] rcutorture: Recognize completed writer waits in console logs
Date: Fri, 11 Dec 2026 21:56:20 +0800
Message-ID: <20261211135630.1294602-8-kunwu.chan@gmail.com>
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

A burst of expedited waits can span multiple statistics intervals.
The writer increments ver at the end of the iteration, while wgps
can advance as individual waits finish. Count a change in wgps as
progress when ver stays constant.

Use the first wgps sample as a baseline. The writer can publish its
first object while both counters are still zero, which must not be
compared with a synthetic zero sample. Keep the ver-only checks and
test startup progress, stalls, malformed fields and counter wrap.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
Changes in v2:
  - Use the first wgps sample as the baseline. Add startup progress and
    stall tests.
  - Drop Paul's v1 Tested-by and Reviewed-by tags because the startup
    progress check changed

 .../bin/parse-console-progress-test.sh        | 46 +++++++++++++++++++
 .../selftests/rcutorture/bin/parse-console.sh | 31 +++++++++++--
 2 files changed, 74 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh b/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
index cd429bb47b5b4..a776c826ec5aa 100755
--- a/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
+++ b/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
@@ -78,6 +78,35 @@ check legacy-regression fail 'BAD SEQ' < <(stats 107 ''; stats 106 '')
 check legacy-nonnumeric fail 'BAD SEQ' < <(stats 106 ''; stats broken '')
 check legacy-initial-zero fail 'BAD SEQ|GP HANG' < <(stats 0 ''; stats 1 '')
 
+# Constant version with wait progress.
+check burst-progress pass < <(stats 106 'wgps: 840' 73.381162; stats 106 'wgps: 845' 78.506285)
+check first-burst-progress pass < <(stats 0 'wgps: 1'; stats 0 'wgps: 2')
+check serial-crlf pass < <(
+	stats 106 'wgps: 840' | sed 's/$/\r/'
+	stats 106 'wgps: 845' | sed 's/$/\r/'
+)
+check burst-stall fail 'GP HANG' < <(stats 106 'wgps: 840'; stats 106 'wgps: 840')
+check burst-stall-then-recovery fail 'BAD SEQ' < <(
+	stats 106 'wgps: 840'
+	stats 106 'wgps: 840'
+	stats 106 'wgps: 845'
+)
+check burst-initial-progress pass < <(stats 0 'wgps: 0'; stats 1 'wgps: 0')
+check burst-initial-wait-progress pass < <(stats 0 'wgps: 0'; stats 0 'wgps: 1')
+check burst-initial-stall fail 'GP HANG at 0 torture stat 2' < <(
+	stats 0 'wgps: 0'
+	stats 0 'wgps: 0'
+)
+check burst-malformed-initial-version fail 'BAD SEQ' < <(stats broken 'wgps: 0'; stats 1 'wgps: 0')
+check burst-regression fail 'BAD SEQ' < <(stats 107 'wgps: 840'; stats 106 'wgps: 845')
+check burst-nonnumeric-version fail 'BAD SEQ' < <(stats 106 'wgps: 840'; stats broken 'wgps: 845')
+check other-flavor-progress pass < <(stats 106 'wgps: 0'; stats 107 'wgps: 0')
+check unsigned-wrap pass < <(stats 106 'wgps: 18446744073709551615'; stats 106 'wgps: 0')
+check unsigned-adjacent pass < <(
+	stats 106 'wgps: 18446744073709551614'
+	stats 106 'wgps: 18446744073709551615'
+)
+check counter-decrease pass < <(stats 106 'wgps: 845'; stats 106 'wgps: 5')
 # Adjacent integers across awk's double-precision boundary.
 check double-adjacent-progress pass < <(stats 9007199254740992 ''; stats 9007199254740993 '')
 check double-adjacent-regression fail 'BAD SEQ' < <(
@@ -89,6 +118,23 @@ check large-version-regression fail 'BAD SEQ' < <(
 	stats 18446744073709551615 'wgps: 1'
 	stats 18446744073709551614 'wgps: 2'
 )
+check padded-stall fail 'GP HANG' < <(stats 106 'wgps: 007'; stats 106 'wgps: 7')
+
+check missing-first-field fail 'BAD WGPS' < <(stats 106 ''; stats 107 'wgps: 845')
+check missing-later-field fail 'BAD WGPS' < <(stats 106 'wgps: 840'; stats 107 '')
+check missing-first-value fail 'BAD WGPS' < <(stats 106 'wgps:'; stats 107 'wgps: 845')
+check missing-later-value fail 'BAD WGPS' < <(stats 106 'wgps: 840'; stats 107 'wgps:')
+check malformed-first-value fail 'BAD WGPS' < <(stats 106 'wgps: broken'; stats 107 'wgps: 845')
+check malformed-later-value fail 'BAD WGPS' < <(stats 106 'wgps: 840'; stats 107 'wgps: broken')
+check negative-value fail 'BAD WGPS' < <(stats 106 'wgps: 840'; stats 107 'wgps: -1')
+check decimal-value fail 'BAD WGPS' < <(stats 106 'wgps: 840'; stats 107 'wgps: 845.5')
+check compact-field fail 'BAD WGPS' < <(stats 106 'wgps: 840'; stats 107 'wgps:845')
+check duplicate-field fail 'BAD WGPS' < <(stats 106 'wgps: 840'; stats 107 'wgps: 845 wgps: 846')
+check writer-stall-diagnostic fail 'Writer stall state' < <(
+	stats 106 'wgps: 840'
+	stats 106 'wgps: 845'
+	printf '??? Writer stall state RTWS_EXP_SYNC(4)\n'
+)
 
 echo "1..$nchecks"
 test "$nfailed" -eq 0
diff --git a/tools/testing/selftests/rcutorture/bin/parse-console.sh b/tools/testing/selftests/rcutorture/bin/parse-console.sh
index d63fa43864ad4..a6f1625a59961 100755
--- a/tools/testing/selftests/rcutorture/bin/parse-console.sh
+++ b/tools/testing/selftests/rcutorture/bin/parse-console.sh
@@ -82,26 +82,51 @@ then
 
 	BEGIN	{
 		ver = 0;
+		wgps = 0;
 		badseq = 0;
 		}
 
 		{
 		sub(/\r$/, "");
+		nwgps = 0;
+		wgps_bad = 0;
+		for (i = 2; i <= NF; i++) {
+			if ($i ~ /^wgps:/) {
+				nwgps++;
+				newwgps = $(i + 1);
+				if ($i != "wgps:" || newwgps !~ /^[0-9]+$/)
+					wgps_bad = 1;
+			}
+		}
+		if (NR == 1)
+			has_wgps = nwgps != 0;
+		if (!badwgps && (wgps_bad || nwgps > 1 || has_wgps != (nwgps != 0)))
+			badwgps = NR;
+		# The first wgps sample establishes a baseline.
+		# A change in wgps also counts, even on wrap.
 		vcmp = countcmp($1, ver);
-		if (!badseq && ($1 !~ /^[0-9]+$/ || vcmp <= 0)) {
+		if (!badseq && ($1 !~ /^[0-9]+$/ || vcmp < 0 ||
+		    (vcmp == 0 && (!has_wgps ||
+		     (NR > 1 && countcmp(newwgps, wgps) == 0))))) {
 			badseqno1 = ver;
 			badseqno2 = $1;
 			badseqnr = NR;
+			badseq_wgps = newwgps;
+			badseq_has_wgps = has_wgps;
 			badseq_invalid = $1 !~ /^[0-9]+$/;
 			badseq = 1;
 		}
 		ver = $1;
+		wgps = newwgps;
 		}
 
 	END	{
-		if (badseq) {
+		if (badwgps) {
+			print "BAD WGPS torture stat " badwgps;
+		} else if (badseq) {
 			if (!badseq_invalid && countcmp(badseqno1, badseqno2) == 0 &&
-			    countcmp(badseqno2, ver) == 0)
+			    countcmp(badseqno2, ver) == 0 &&
+			    (!badseq_has_wgps || countcmp(badseq_wgps, wgps) == 0))
 				print "GP HANG at " ver " torture stat " badseqnr;
 			else
 				print "BAD SEQ " badseqno1 ":" badseqno2 " last:" ver " version " badseqnr;
-- 
2.43.0

