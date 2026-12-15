Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361383;
	b=4lEkA5pBDHTrDd227nv8HfsMHj8dMTt+5RyZlCj2RtpGdFtkws2NcwQZdcM0r4yOaTTY
	 3PYtKeP/6cqm0sB5JsEgPiAdV8sIs5eqMDROuFVWJ20Un4cGdzLBtb9vHIAjQmT8kxwuy
	 vjg4c60QeAEtsWvIO1bFsioIJieW6MA7JBpTonGmlJ0YbO9tR3M7baIs+OoiPVbb+Xmbx
	 /m31S1Mj1W6ZRrMJ9Z5ssv54Hz7pj2b3nI7hkO5xlyZkwX52JsIxoTMQmsLRn74nEFPEc
	 ULFar1Tp9D0fRJ3KoK9RA50pVBeY12TBQqMHXl6OdAmwgweeJNf9W+xyUpKmGbCVRVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nKobARkBm3jckAeWzRLINPL374n1cjc6XoeTqsHKNiU=;
	b=Son3RuQTKMNJiBwapYX7YqaMZxcu6ZyFnX0QgKJxlqv+WKIPPQpF8YjEpK2yF2aIpng7
	 yfFNU3y5wecl15IJWNXnlaPtTjigeCeIBE3RNheWMJeDxdf5yL3zS6tCOUfx2knc0E5VX
	 x6VTDHGfO6EJCEtamDQDDn1kfa12IgnJXYvQSe3Do+stTk0XzW0+N13i1ugqPVskjIYhu
	 2hEAZnBb2VVDFcTg8Uz9ALCgD8vtF8kyxBS+byVZGM1p5gSOIqoS8XFy7GAVfb1Y00sIK
	 ikkTrJkfdSBnrxKTC1SDdSlfWWPR5RweBhsPcHZ4vsjTpAuyzv8w89f8k4CKUstyz6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xx3XOrHT;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DBFA606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DBFA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xx3XOrHT
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b92bf1fcc6so572310a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:03:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797361382; x=1797966182; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nKobARkBm3jckAeWzRLINPL374n1cjc6XoeTqsHKNiU=;
        b=xx3XOrHTKeX/+Hi23Gt/DxX699whVp4HlA3iIgLsNDEHok8oBenN2ax2pc9Iqo4Ff5
         sWXDCQ77tAVxq2E3VpK9qlTjnpIL8m2Egpt2oLUINwdHaTenhlFPC3EgHpG40Jk8ljia
         mOoyxq61Q0KtiAtJwoeZpgSM86nRdzsRPZGxGxA7Skp7Ff/9035jXD1rveBwG0vnTvr0
         CHaeaN0wo2Zhh7GRP0VYjnIkXLEDVDJ+PdjnqRuKFqP8+wWdyWH6gdgHku2yP2nSZnUu
         DZ5/eLTSuZAOfCId3vJQ+ziQXxTbDO3JV0lkUGobeayu3Nh6JevtZ8qhdLIALXUxJM2h
         /FHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361382; x=1797966182;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nKobARkBm3jckAeWzRLINPL374n1cjc6XoeTqsHKNiU=;
        b=luxbVx3xk8It032hSKzzYBp1Fj3Pet9x1/6orCBsZJ88Kkr3yRkPvzz1lDjwmkyJw8
         sGCcnB4ds/5ht5zn898/lhjiBRK4K7XStD9yS0np1EYVRFTsoayXFK1cb5efMaBH56pS
         NKHT5w280A1Y4Fb/LArn5TI26HqzuGqNDreKjBNQkjcsGtopdhgL7qJLuSimGavVZFHv
         7FusP15nRHPs2pxzE/0Q68qFIaUjIKWu3RdfpCbscmairq/EqyLGkh/L4BSOvmsndbEO
         EQvs9cjIdsJPM5gcvKd0+FJgiEvSTtKMo00dM7LM/d7fYlKYkhPAV3Y2DyndyXWfVLlr
         jSAQ==
X-Forwarded-Encrypted: i=1; AL+hErGvM9In+rGmrgxxHGw4fUMmOjaOnvEqpUs+OgtDkljS+lXEo7idkh238JSsyQO3Idw304cXpumLpjaOb8E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGVRkqx4bXC+nPRbbp+BZkJ7KtRjuWRHyGgoioc2WxYSR9UhDU
	eLnuDhUvemMuXOHioqcl8A0XZEN4EA8CtluNpBECsp5Kd1y5swamhdxD
X-Gm-Gg: AZFdTZfhKSRLUxaA6w7+GhDcwkLCt8gEQ9NtcoDsZtSKPRtsrANGAinKvm94muUhRKG
	oidPF2xJxyGYKJY8yedF9Jm+I3WhgMNNpw55drduCmSv/5Qz1JPAGM6uzh41TMEVcDziH5FMySr
	tM3v7gpDpAxwrQTPRMhG8AiWAhO0NSaqZKsmSZwoUX45gFkVHs2XR4YZi1DCtVbnGk0Tf0LdOEp
	kA3QLoUjW9wcZC1pKU0Ck9aqiw/hv6AybSnUCnJQZwVYuKj1LDesk7NhnfoWLK00pWUJ2/4RfiT
	2yG/zqqbLvV9yLA3B4q38HgEXq3BVasFSe9jVyWZmnphf6Wsc8c8XMSsHHdWNRiXrg3iSb0YClS
	IuQ0vNHefhTMo5R4GyBGh4CvESfeenSSSXz0RPKr0RxlK2CUjAageQo2c2/c4THMmIXRHSO2IS4
	DyHqSMTUb+BMNbqFVjVA7cims5TQO1h4881ocL+PyEEjKqxGedgwLBHDc/vBxQrskGF5DAc5Exp
	E5BGLNt3XA5IWQflfEMbCmFa3Qayv3ewhhC11hRXrCf7w5oO8hoh/atv8DzqBgKFHuVSuzsk1b2
	x5oFWSUZ5Ex+3FUV105wcemcsbObOzdwb4kbYhV9iyFyDJUOpwBCNibVJlfyLGuN+N3xlAHhMVX
	ICgSVBwmR8ELxEX9tdx1qT3EkVD4=
X-Received: by 2002:a17:90b:2704:b0:3b4:916d:a141 with SMTP id 98e67ed59e1d1-3b9461e6f76mr317133a91.67.1797361382211;
        Tue, 15 Dec 2026 11:03:02 -0800 (PST)
Received: from Inspiron-14-5420.. ([2402:e280:21c6:671:d2:60ce:e9d8:8ac8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc45csm5599847a91.13.2026.12.15.11.02.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:03:01 -0800 (PST)
From: "Hemendra M. Naik" <hemendranaik@gmail.com>
To: netdev@vger.kernel.org
Cc: jiri@resnulli.us,
	jhs@mojatatu.com,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	vishy0777@gmail.com,
	tahiliani@nitk.edu.in,
	"Hemendra M. Naik" <hemendranaik@gmail.com>
Subject: [PATCH iproute2-next v11 1/2] tc: fq_pie: add support for printing per-flow PIE statistics
Date: Wed, 16 Dec 2026 00:32:42 +0530
Message-Id: <20261215190243.408192-2-hemendranaik@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215190243.408192-1-hemendranaik@gmail.com>
References: <20261215190243.408192-1-hemendranaik@gmail.com>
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

`tc -s class show` for an fq_pie qdisc now prints the following
per-flow PIE statistics:

 prob           drop probability for the flow
 delay          per-flow queue sojourn time (microseconds)
 deficit        remaining DRR byte credits (signed integer)
 avg_dq_rate    dequeue rate estimate in bytes/second
                (dq_rate_estimator mode only)

avg_dq_rate is formatted using tc_print_rate(), which converts the
kernel's bytes/second value to a human-readable bits/second string
(e.g. 3906Kbit), consistent with how other tc schedulers display
rate fields.

Add `tc -s class show` examples to tc-fq_pie(8) demonstrating the new
per-flow statistics with and without dq_rate_estimator enabled.

Signed-off-by: Hemendra M. Naik <hemendranaik@gmail.com>
Signed-off-by: Vishal Kamath <vishy0777@gmail.com>
Signed-off-by: Mohit P. Tahiliani <tahiliani@nitk.edu.in>
---
 man/man8/tc-fq_pie.8 | 18 ++++++++++++++
 tc/q_fq_pie.c        | 59 ++++++++++++++++++++++++++++++--------------
 2 files changed, 58 insertions(+), 19 deletions(-)

diff --git a/man/man8/tc-fq_pie.8 b/man/man8/tc-fq_pie.8
index 457a56bb..8027783c 100644
--- a/man/man8/tc-fq_pie.8
+++ b/man/man8/tc-fq_pie.8
@@ -153,6 +153,24 @@ dq_rate_estimator
   pkts_in 6082 overlimit 0 overmemory 0 dropped 4 ecn_mark 0
   new_flow_count 94 new_flows_len 0 old_flows_len 8 memory_used 1157632
 
+# tc qdisc add dev eth0 parent 100:1 handle 200: fq_pie target 2ms flows 3
+.br
+# tc -s class show dev eth0
+.br
+class fq_pie 200:2 parent 200:
+ Sent 0 bytes 0 pkt (dropped 0, overlimits 0 requeues 0)
+ backlog 22800b 2p requeues 0
+  prob 0.57679 delay 2.38ms deficit -52
+
+# tc qdisc add dev eth0 parent 100:1 handle 200: fq_pie target 2ms flows 3 dq_rate_estimator
+.br
+# tc -s class show dev eth0
+.br
+class fq_pie 200:2 parent 200:
+ Sent 0 bytes 0 pkt (dropped 0, overlimits 0 requeues 0)
+ backlog 22800b 2p requeues 0
+  prob 0.57679 delay 2.38ms deficit -52 avg_dq_rate 10742Kbit
+
 .SH SEE ALSO
 .BR tc (8),
 .BR tc-pie (8),
diff --git a/tc/q_fq_pie.c b/tc/q_fq_pie.c
index dc2710cd..0c85e17f 100644
--- a/tc/q_fq_pie.c
+++ b/tc/q_fq_pie.c
@@ -274,6 +274,8 @@ static int fq_pie_print_xstats(const struct qdisc_util *qu, FILE *f,
 {
 	struct tc_fq_pie_xstats _st = {}, *st;
 
+	SPRINT_BUF(b1);
+
 	if (xstats == NULL)
 		return 0;
 
@@ -283,25 +285,44 @@ static int fq_pie_print_xstats(const struct qdisc_util *qu, FILE *f,
 		st = &_st;
 	}
 
-	print_uint(PRINT_ANY, "pkts_in", "  pkts_in %u",
-		   st->packets_in);
-	print_uint(PRINT_ANY, "overlimit", " overlimit %u",
-		   st->overlimit);
-	print_uint(PRINT_ANY, "overmemory", " overmemory %u",
-		   st->overmemory);
-	print_uint(PRINT_ANY, "dropped", " dropped %u",
-		   st->dropped);
-	print_uint(PRINT_ANY, "ecn_mark", " ecn_mark %u",
-		   st->ecn_mark);
-	print_nl();
-	print_uint(PRINT_ANY, "new_flow_count", "  new_flow_count %u",
-		   st->new_flow_count);
-	print_uint(PRINT_ANY, "new_flows_len", " new_flows_len %u",
-		   st->new_flows_len);
-	print_uint(PRINT_ANY, "old_flows_len", " old_flows_len %u",
-		   st->old_flows_len);
-	print_uint(PRINT_ANY, "memory_used", " memory_used %u",
-		   st->memory_usage);
+	if (!st->type || st->type == TCA_FQ_PIE_XSTATS_QDISC) {
+		print_uint(PRINT_ANY, "pkts_in", "  pkts_in %u",
+			   st->packets_in);
+		print_uint(PRINT_ANY, "overlimit", " overlimit %u",
+			   st->overlimit);
+		print_uint(PRINT_ANY, "overmemory", " overmemory %u",
+			   st->overmemory);
+		print_uint(PRINT_ANY, "dropped", " dropped %u",
+			   st->dropped);
+		print_uint(PRINT_ANY, "ecn_mark", " ecn_mark %u",
+			   st->ecn_mark);
+		print_nl();
+		print_uint(PRINT_ANY, "new_flow_count", "  new_flow_count %u",
+			   st->new_flow_count);
+		print_uint(PRINT_ANY, "new_flows_len", " new_flows_len %u",
+			   st->new_flows_len);
+		print_uint(PRINT_ANY, "old_flows_len", " old_flows_len %u",
+			   st->old_flows_len);
+		print_uint(PRINT_ANY, "memory_used", " memory_used %u",
+			   st->memory_usage);
+		print_nl();
+	}
+
+	if (st->type == TCA_FQ_PIE_XSTATS_CLASS) {
+		print_float(PRINT_ANY, "prob", " prob %lg",
+			    (double)st->class_stats.prob / (double)UINT64_MAX);
+		print_uint(PRINT_JSON, "delay", NULL, st->class_stats.delay);
+		print_string(PRINT_FP, NULL, " delay %s",
+			     sprint_time(st->class_stats.delay, b1));
+		print_int(PRINT_ANY, "deficit", " deficit %d",
+			  st->class_stats.deficit);
+
+		if (st->class_stats.dq_rate_estimating) {
+			tc_print_rate(PRINT_ANY, "avg_dq_rate", " avg_dq_rate %s",
+				      st->class_stats.avg_dq_rate);
+		}
+		print_nl();
+	}
 
 	return 0;
 
-- 
2.34.1

