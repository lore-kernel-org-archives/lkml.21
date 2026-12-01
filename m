Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141967;
	b=Pquif1uUlTcAFO9evlRXVCztfxx9npMpYSXtCnBEbueYk4FlXykRgOMfrXEaLFg2k1w3
	 T61Xfh/GtTw5AimUatlT10b3RRndz81LpVjAwI2k+iJ1HSdlT/AKwUo8qTRwjwPJIEMjG
	 PhQ1L+gmfRSii+mJPIdLk1acboaz28Q2bFBe/JRlrwd0s5kmsJXUCb10ZhxZH0NKI5bXf
	 PsJE74FYy4AZrazbBVUqEAJ2pkB/v2mXEaFD0TlwG3Sa6vS9/dI3m/UAihuh1LE4RtvOL
	 F+l4AyB2AkYUv6OQPXd44Y9UWYvr/8oU+25LLObc0vrTQ/Ns7nvyvxqh9kEPulJx7Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OzIpUZn4cyLlFSKnX4ccJHsDerwMA+iGH6e8GIKjVDU=;
	b=CMHhzRyVWWYtiEQPwyGpdqYHR0yCGS2qDWzgPRmn0j3ppdrm6X/HVc1DMVFXWYjfx0U8
	 eeBJ1FgAEdJfd1x05P2WF8w16IabYy7kVl6G+lJzbSeOgUFaI8y1AqhKqoU7FZRzsrxz8
	 4oEa1jd6ECWDxUl32udsHcqAQNbNPryBmRO4bbrk+/IovhPCpA64YNFgJDlcXU6dkUXaR
	 0x7Y/2uXYA167ac+3yNw71YBmSBksrijzT3DjdFVCRXmFc400MaLcddPTD6Z9sPdY+8UU
	 wGytYpUT7JkEFscWynFLo3P/f9TTnqTazoruWXWzhoEgwXgN6SFO2gydJwl1XNL3L8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FRf0dbrf;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C94F606B970
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:19:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C94F606B970
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FRf0dbrf
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-385c497bf94so1023409eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:19:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141967; x=1796746767; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OzIpUZn4cyLlFSKnX4ccJHsDerwMA+iGH6e8GIKjVDU=;
        b=FRf0dbrfFQtN8Ln6m5zrUGQTSv6JwSqXRiQIGXopfFyoybd9/lFKxIVdMbZ5QIyGtn
         8o4ki1y/FEmghI9U+OhRoiPjGSIb7cDuwOYJeAsy417a+tBfRVNbVqLaLHxXss8ajBpJ
         f4isHX8iwxwEXFMg0Zsu4f1XPouHkaByx5UxZvYeSt36nXZFnEPpi7TKlneb1OO524Bz
         2ved1lH0SimE9TRCK7JXoPV4dZ2SiWsUeKGiWj2rqZqHoUtnIQJRjviqfaJD3wGbrx30
         U7V8eyOCz91WafanGYPvRatLKBLMPLXCMbi6L1DYjIVX1elUYUWzkM2sf8MyHGJTolNl
         5axg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141967; x=1796746767;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OzIpUZn4cyLlFSKnX4ccJHsDerwMA+iGH6e8GIKjVDU=;
        b=f1ohaNwMm/ck6SIBXFeKfCoSDG+OXlsXPgdH8/pf/9tzIDPzguuoWH9t+8ZKTWtkZO
         2AYab4Odt/vuuS3B7xiJuo+Npuhdi0+xgseOy+njK0NQ/7HZJZADJvehXjiDD9Yaa60w
         S1Mmqk5oCWAPFnlwWs1857zgVKYXxgLo1bhNGW4E18hV2gIJE/lNUNdYz0xqBfwj/BUc
         JDf+TvpnD7hmK0KEzUf/RqKaqm1rNtZJVCrxpZUpFGbmWOBUb49AUzu9MWgnxh2PBOsd
         R3hTCehkicZPdMTyMWdx6vbtxj3xbXfXtiUUgEhCN1i2vRXgoQJ16dShDJOLcnLShQVj
         EadA==
X-Forwarded-Encrypted: i=1; AL+hErEaKsBTt4xLuvD2Xtxd9ZFk1MB0eHEloC23MuJrX6ftuEQcbx/LdGE0KFXXnS7RWLYsIw89sM0Mctx40wU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+VssykIM3ytfAUKJAK2vCkWhc9nnpsNO14HLvdEUkrCdxv7Y9p
	HdF6J/cotak3O993Mn9YiQ5S25W1zvJ/TsFrk7miJS5VrddQrQSNgmI/
X-Gm-Gg: AZFdTZd/kgOdvXSzJmjcCdMdhIjr87Q3N03nOrgeQbqpyxdVi8YC3IbQFRzuTrXiAdn
	lkrsWtdt5LESOrA/Tw7mbX1Gl4g+8qO6MWDZ3PKFot5ZAoYazM2ex85RHhiqF37RejclTQs7Oit
	oShhsmFMyLmnYdvhsNe3CDNHlre63NP0Bb1BlUDeYCfJ7S0xaJ2xIsJdFcgg7A1wmO881uUhszO
	QnQC6m+9PUbjrJFsC67Hh0UegTbDrODKjYLbb/5LUxTInsXOnhBUd6itDowdKhXngsDQYqAZt8M
	evjMvUG7LITvWJ/bmFLla2XeZD44qGMyB3k+OIe/gHIRtBrrtq7iuVzUkZN5zdLARqb7M2RIR+e
	hwWby7i9DTYQhZry87CBpoI8YvIpJIYdKVAjFFvOBrmiQHwblsw0ypwlxSVw5oVtRXzwxbZ2SKI
	V4rBDEFCvrbC1mb2kbXnspm+szcT7V/pkFwuINkdcQCDHQjn92SOUGpd5AYthGoQbR9MQ6WSfyA
	5uuIYvYCwzFA39o64HePD6WH+lyZYg+WL+4UBwlRO9gUvciY8o4ml/Mxmcc3NkXQXmvsa/lwJ3q
	MD6Xo/SoVepT7Sy1KghM8yRL96699XNQebNWTcX+bbcPwY8J4n2sOTY0RQwgcQ9QyXIlAdthHHY
	9gQcSUBY=
X-Received: by 2002:a05:7300:d0af:b0:386:a3fe:4503 with SMTP id 5a478bee46e88-386a3fe46b5mr29147200eec.41.1796141965956;
        Tue, 01 Dec 2026 08:19:25 -0800 (PST)
Received: from kernel.. ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm71632752eec.17.2026.12.01.08.19.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:25 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: paulmck@kernel.org,
	rcu@vger.kernel.org
Cc: dwmw2@infradead.org,
	jiangshanlai@gmail.com,
	josh@joshtriplett.org,
	work@onurozkan.dev,
	rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	dave@stgolabs.net,
	jfern@kernel.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	boqun@kernel.org,
	urezki@gmail.com,
	qiang.zhang@linux.dev,
	puranjay@kernel.org,
	shuah@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH 07/17] rcutorture: Recognize completed writer waits in console logs
Date: Wed,  2 Dec 2026 00:18:05 +0800
Message-ID: <20261201161815.1637481-8-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201161815.1637481-1-kunwu.chan@gmail.com>
References: <20261201161815.1637481-1-kunwu.chan@gmail.com>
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

A slow expedited wait can span multiple statistics intervals
without advancing ver. Treat changes in wgps as writer progress
when ver stays constant.

Keep support for ver-only logs and test malformed wgps fields and
counter wrap.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../bin/parse-console-progress-test.sh        | 40 +++++++++++++++++++
 .../selftests/rcutorture/bin/parse-console.sh | 29 ++++++++++++--
 2 files changed, 66 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh b/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
index b9603ce04fce..a01d9e6ad94b 100755
--- a/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
+++ b/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
@@ -68,6 +68,29 @@ check legacy-regression fail 'BAD SEQ' < <(stats 107 ''; stats 106 '')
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
+check burst-initial-stall fail 'BAD SEQ|GP HANG' < <(stats 0 'wgps: 0'; stats 1 'wgps: 1')
+check burst-regression fail 'BAD SEQ' < <(stats 107 'wgps: 840'; stats 106 'wgps: 845')
+check burst-nonnumeric-version fail 'BAD SEQ' < <(stats 106 'wgps: 840'; stats broken 'wgps: 845')
+check other-flavor-progress pass < <(stats 106 'wgps: 0'; stats 107 'wgps: 0')
+check unsigned-wrap pass < <(stats 106 'wgps: 18446744073709551615'; stats 106 'wgps: 0')
+check unsigned-adjacent pass < <(
+	stats 106 'wgps: 18446744073709551614'
+	stats 106 'wgps: 18446744073709551615'
+)
+check counter-decrease pass < <(stats 106 'wgps: 845'; stats 106 'wgps: 5')
 check double-adjacent-progress pass < <(stats 9007199254740992 ''; stats 9007199254740993 '')
 check double-adjacent-regression fail 'BAD SEQ' < <(
 	stats 9007199254740993 ''
@@ -78,6 +101,23 @@ check large-version-regression fail 'BAD SEQ' < <(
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
index d63fa43864ad..9b08a56a4977 100755
--- a/tools/testing/selftests/rcutorture/bin/parse-console.sh
+++ b/tools/testing/selftests/rcutorture/bin/parse-console.sh
@@ -82,26 +82,49 @@ then
 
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
+		# A change in wgps also counts, even on wrap.
 		vcmp = countcmp($1, ver);
-		if (!badseq && ($1 !~ /^[0-9]+$/ || vcmp <= 0)) {
+		if (!badseq && ($1 !~ /^[0-9]+$/ || vcmp < 0 ||
+		    (vcmp == 0 && (!has_wgps || countcmp(newwgps, wgps) == 0)))) {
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

