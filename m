Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796411171;
	b=jlTPlITm4Fz9JGpaX/RaRdub8pp7415CnugxiQaQZK/o/HNA7v0y8jQPhGBngDp1z6nb
	 gYeLpdMwvWYD6UgIi0PQhfmBfqKIHqimRz1H+x/q++qpBjYuiLIoe3S8/dFDw8wziNGFQ
	 uO5QlSAKg8c2fhrrLRLK325xfHUR3PulN487HoxOmAa0TjWdBt7QJo1JQUUTFALqYXZ4o
	 FMinnpvchPHvE1wYz0YlP4gz7ZOrO2MWwD9gdRuROjnfxl+zjqCn4FuX3+Ai72fUI1kOC
	 pQr7fhBJ/47KKg0lvsWJz5KsxVWSzX3SAJCF6s46cJVg8oWqRM92pdeBCIKlnBNA9wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nKobARkBm3jckAeWzRLINPL374n1cjc6XoeTqsHKNiU=;
	b=nOOa2FY2VfsXtWB23tzskPySkHyiBsGpct8f+Dac1a4bVbSN8nZmLsEuTzD5Dia5TrL9
	 zd5jYdcoHl6/Yf1qvL2CC+Q1W13g2nNuENi1tfh1Mz9oaEsKG+KtApSVmsSLAc2kiLqir
	 12Ws5TCWfu3zlk2S/oPrcJ8B6o6TNzrHvola+UvZf6xJghSpW150rL7LZeBY8AaFbTEMq
	 9++jHlHj7qNJezVcraUMe4USPOx5NjYIzH+mIACmaDMT0B079zJ9swemtfC83BZP3keFJ
	 CCvLTQLNhLvNNcDglz/KOCaGVtfHPDYNcE7wcJGRKAy8HqB4mLGddMxzmKIRPeSLYyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rugRPAph;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2724606A681
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 19:06:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2724606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rugRPAph
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33fb4680717so414502eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 11:06:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796411168; x=1797015968; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nKobARkBm3jckAeWzRLINPL374n1cjc6XoeTqsHKNiU=;
        b=rugRPAphCFSWBkP7+F8/mvBsRBk5nN4P378p1KrWw+QvKLGyS8dVrohA8fJ1RtE5ch
         6ysfchuuH71P3Rz1Tky6sbyNcQNY0bOpsTlqu/dDIRhhYArvQeEZFsFnWaNqrBTx3kML
         u955ddWXCKIXC3IQ73ug9ONzLnua0eFwC76bhVvbCoFddP8nXVY666P1ASf3aeksoryR
         dLGQdekW2DwJyfdGHOLIKVmAtWuKvnOGrrWG/oC9AvVjFlDzc6bFpElRkOV//14GKpxK
         ABU4/EVEngk7w3FBaEFuxSCAAnhkl3cHhtucZSRBOVgCkg8fS5yq1+EReCX7JtqK0TlN
         gRMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796411168; x=1797015968;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nKobARkBm3jckAeWzRLINPL374n1cjc6XoeTqsHKNiU=;
        b=hEXpNZ/gYkx1Z8ubaWmh4pnGKCqN+W74mywWrvt0g8VmopwbaXym5nVCn3qLFXkjw0
         l/PMqCdfKkeckt3r/i7LcdtEeJFB0exeZ12HTuuZxo2oNJqV6edLTA9JV8OOLae0rNJD
         0JPq32tJKpPkP+8JXoQLMIou0xQe8cjJlC2HgrJqjFgI0d/k33C7YgEBkLtaADp+0z8q
         fQ8aBjUp/KxNmuy1xfgiZuX0Kr2Z2ZZ04KMGfIitPVLtB0J9tdppI4/z67DIaj3ivtd9
         EvAEpDehjDi4opIE5UIumk9zNfqHkWRumwPgwML1QGIjhy0t+whnxRmk2KVme6eJg8oj
         wVrg==
X-Forwarded-Encrypted: i=1; AL+hErFz7ngOi83bZMJAtjFL+9bL2pFAhO5gPdYEpwkrMddSGPxnKlUIaajEXvL4lneHkqi5Q6cQum0ASPTMhU4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYodNKF0q7TztY357a1yehQ7p7Ft2KTSrZoL/BkZ34syZLGwX8
	ZOWOlUKX7UBBZurdKMZ2rKJP9DOaoS+WiRb3s8zBPiRWkYqzI34Ga9cy
X-Gm-Gg: AZFdTZe5BuQPMTy+LgRrBcsDIz3JoxZ4oXscQgmA4b78fr1ji5Dl2VtCgQ0zemLlDHd
	DYFCwQcelSTigXJLHCdpiKYYpHOEX8ZWImomAGTd/apfudG0Zr1Ic+GxwMxSfdseUsK+wlw+xQU
	7oGWKrUiXK2UWAGo2yRtz4i1J2UWKILur5UOvU0sHJ9RrSBf9cCqU8orXZ3UkKaPcRVHuxfYnnU
	vf7/4oBO9fcg00KN9a25sKrnELPlaKWNuNq2enLzNN2sthrGXoF+Ow8Qky46caYm4wQdvkFtwvA
	wMhoR1H1embsE1+TxOfbBsvjCSHOt8i44ayXLbWV1hrCpOj5H8aeTFE6hCFRM9mbFlb3lK2RB4v
	IDfZMNMQ39WxT1DROlj1weuklaQvxXzM4eAO1Csc/jQoKhGgR9I/GKz9W0BVf6QoF3dn0E3UpfN
	tyhJedonLSGi1auui+4Wqzl/fmZuc2EDubp/B3RHUjX+igfPjcMoeENdHmZequuMQ7IzMfmXDJs
	kNBkvbW4r/k7de0B5sChDinPSyL6uP7qiBrtMZVXeSngKOJxhlKoluQB/qmCCJbwS1Huy4XwBRE
	NlfArpZnRf5B1l869hYRmaFnrQZI+Z+N4Au32DJ6VhIiE1NU4j0JM4ocZ0q7tdAEOBgE+3pTXuT
	/9qUFkohDVV4wrngiDauh9WMxY6aH
X-Received: by 2002:a05:693c:41cf:10b0:386:3817:354e with SMTP id 5a478bee46e88-387520dbee5mr2636176eec.9.1796411167887;
        Fri, 04 Dec 2026 11:06:07 -0800 (PST)
Received: from Inspiron-14-5420.. ([2402:e280:21c6:671:ac2:3b38:fcf4:51a7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c6a6sm10400518eec.5.2026.12.04.11.06.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:06:07 -0800 (PST)
From: "Hemendra M. Naik" <hemendranaik@gmail.com>
To: netdev@vger.kernel.org
Cc: jiri@resnulli.us,
	jhs@mojatatu.com,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	vishy0777@gmail.com,
	tahiliani@nitk.edu.in,
	"Hemendra M. Naik" <hemendranaik@gmail.com>
Subject: [PATCH iproute2-next v10 1/2] tc: fq_pie: add support for printing per-flow PIE statistics
Date: Sat,  5 Dec 2026 00:35:37 +0530
Message-Id: <20261204190538.642275-2-hemendranaik@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204190538.642275-1-hemendranaik@gmail.com>
References: <20261204190538.642275-1-hemendranaik@gmail.com>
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

