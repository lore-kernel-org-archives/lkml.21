Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115272;
	b=Fd5CLBpm7PqekEN6uC5nmUsUv4dOqqVKno8EYX7i5sP1s3cxZPf0Ix0j6SvZ77b5zgKR
	 ru/RfMWONzKCRE8w+TVbNDpnNjdcUBa0UEmnIuhKU9riYqbl9FOw3Mjx3JmwUYC1q1S8H
	 Ud1/VkZtaACoO6NmKl58ubIwh9Swczq/u2q0lNJIe3dmoohCpCXDJx3zfx1RC17kcPo8s
	 +NBv3CBUBNnX9CalMAz4JAYqY24H2wI7voVpIfg5yt8LpcJLAMzqGItfqD0lD5S383+S+
	 JB+TGrWfADzkOU3gn3JTFrwDQ+3bVTCqaooEEDuF0uwe2dadW4esV5tB4W4lGYZuSBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p44jz7gSrp2GhUT2ivP6rJlG8PDZyATSp5FtDY2n6pQ=;
	b=0yUV6zSPwJkmDdIYK8WZxumpMseoZkslKy9XUCVuXfkQLAZqsRLPqXtdboBENgBtHfRu
	 L6l6XCqsn7aQF837LBplhsKcWpNSKZ2sY2xzMDJ4nRsaoDizU0x3pcGNMCAA0Dy22YT5u
	 Q8MnDpK/Kaea+ROAIMurdyCd1ORTLdZtCQ2Lspnqs+30ymXLb3IHI6g3bEhBwStImC7e/
	 djSk3OkbfdM7cbEUD12zepO5kFxCXq8KBBRydUWF65N6xhjIQVXmhLiK3eiW8okDPnhLQ
	 rkBpyOB/GNKUEeD6g+pd43UP7zaqOW4ArRnCjRgIlt6gqaHtbNrsRIEVvFsCKqrWNRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GBdtH1IJ;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2086606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:54:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2086606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GBdtH1IJ
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cc758830601so8288165a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 00:54:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796115271; x=1796720071; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p44jz7gSrp2GhUT2ivP6rJlG8PDZyATSp5FtDY2n6pQ=;
        b=GBdtH1IJL398eMvce1mtbSHm1fnSzrU+rrqVvJ0xoRAiSDzRH4aUqWGXnGu0yRo7mQ
         ZRQ7+2JbTr0LU6j0LKnmcDs2QIs9iSIXr3yYkLHDXxyc4gvSWpJLvh7T8zSLNNt+ztCc
         UbrDdaLZJ3lkZsF2mUYwcWDFcV+rIzIiCpGWVvZjD3X+8HdzP/qSCpIapDR03ODMl+ix
         BFfVcbCgegsLoptclpaEXnrNTjyRu1kxbLHsPMHEzxSTHV2dyfq0Z//dBfO5nSCc2xcc
         05R7je467Xf3cEOVA0kIMovhTnvI7tbsDQ5xBZ1gotiP4mp77u3ixe+zbS6Wys40TdtX
         ef2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796115271; x=1796720071;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p44jz7gSrp2GhUT2ivP6rJlG8PDZyATSp5FtDY2n6pQ=;
        b=YkxFEo5wJR7nHxQP0Ot6uWUghPKAk0L+KTF+uiJpMwMrVozv+UNjSvr5vhqEe2f0D1
         O6F0U32QaicLyyiFtJfGlQXqKVu7DD2Y3RXAe2Om751C6kLvUOmvje2kzWhAuR0q4OaL
         7EYO/ckg/4uQ/LVnMU+yKaXdyqDbJq4S8tUaiipY/89vYZD5PCPTTHIA39qmj36JdGJq
         76jdfnNAUd92jN6YTsJFsM+y4HJNGzub/5qddmCvVb5rxS8KZDZV44XUydQhhGRH2TeI
         IM6a476p2bqVWcazKwfkanOA/WXs2kUbqYQxS/P++G/hXpQQia1G8Fek1s53/ohk27ay
         eIsg==
X-Forwarded-Encrypted: i=1; AL+hErH8N2iKsOoTbDAgVRXHjme+jsYTX3jomBTV6oxpR6cdLFOtoVebJDQpKeeHLpP/t/BnWPenjNiLq2FwKKM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9IC0ty3yCKHHTHURLtiKuN2ZKKd4LqAedCDV5tjmh8Y0lEoj0O
	WrRWmnYL660d6HGLoComE8VJbZ0YjpxP91MdORGX0nwsqynibtRmWunp
X-Gm-Gg: AZFdTZfbYnEb0ZsEKQ5hATFHOgB0zD9tSvZbs7iy6CW1OW0ge3wnPrTk4S8HuiY24U5
	323a3M7GQ4x0dxWcBMw1nCVmh7jP4O525ox9TrP7KJK14vDkGhFguk/pGIoPF1WKg+faDQsfjMI
	IYnOrc0qPV9kvcxgFc4nARTP/BI4roVAlN08dAGwX2Ezz3pRIblBd6ona4y9uT3zYikqK7gh9zp
	onbv5LFJWXSEbtR3G8+z7A5sndPk2V6TyubuJfmDQL0c0z3U2nS66xQ2StHRmrnfXxYv6PnotDB
	oYE2HAAEqMxLH9IO8wFWlO+2JrM8BA3Yp8aT6iuVt2jvbG3mvUayXxB7d9yMT90dwvCmhrHNBoi
	XJ9yeuSs5qJ5CKtQsPv+rRSnNFur65c3nh3JKO9GAT1K+1gELoC7hTC3hM/M48t1QHFKDSQcv0f
	3pkQd5dmBZ5BSdgVaPcrfCiWp10YR9iXym5Xe46TMYzQMc/5lNAjNHKnbLvd4DLqTXPYcHwC5h7
	MPRpzZM1x+RqldzIVUifRQaKL5z2rDgonj8b4u27vD9c3s44nM0alL0MYO7FFDJwVBkAo0UJzKV
	deYuaHPBQHxiJ7hHq/DBvwv57hvxVJm7fO+GcstYVnDhoKKgEnMKfcNpVCND
X-Received: by 2002:a17:90b:3b52:b0:3b3:b9e4:e3f5 with SMTP id 98e67ed59e1d1-3b41c92a524mr35707626a91.30.1796115270924;
        Tue, 01 Dec 2026 00:54:30 -0800 (PST)
Received: from localhost.localdomain ([106.88.210.34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4dfbe54a2sm37773973a91.17.2026.12.01.00.54.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 00:54:30 -0800 (PST)
From: Jack Wang <163wangjack@gmail.com>
To: vinicius.gomes@intel.com,
	jhs@mojatatu.com,
	xiyou.wangcong@gmail.com,
	jiri@resnulli.us,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: horms@kernel.org,
	victor@mojatatu.com,
	mhm.dawod@gmail.com,
	esalomatkina@ispras.ru,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v4] net/sched: cbs: perform rate conversions in signed 64-bit arithmetic
Date: Tue,  1 Dec 2026 16:54:06 +0800
Message-ID: <20261201085406.228-1-163wangjack@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Cast BYTES_PER_KBIT to s64 so conversions use signed 64-bit arithmetic
on all architecture. Convert q->idleslope and q->sendslope to atomic64_t
to avoid 64-bit tearing on 32-bit kernels.

Fixes: 000db9e9ad42 ("net/sched: cbs: Use units.h instead of the copy of a definition")
Fixes: 397006ba5d91 ("net/sched: cbs: Fix integer overflow in cbs_set_port_rate()")
Signed-off-by: Jack Wang <163wangjack@gmail.com>
---
v4:
- Drop the partial idleslope < 0 check (watchdog busy-loop will be
  fixed separately).
- Cast BYTES_PER_KBIT to s64 for signed 64-bit math on ILP32 and LP64.
- Convert idleslope/sendslope to atomic64_t to prevent 32-bit tearing.
- Update Fixes: tags, remove the blank line in the tag block, and drop
  v1 Acked-by due to the atomic64_t change.

v3: https://lore.kernel.org/netdev/20260813060256.28748-1-163wangjack@gmail.com/
- Reject only negative idleslope (keep 0 for tdc test 1820).
- Defer timediff_to_credits() overflow to a separate follow-up.

v2:
- Reject non-positive idleslope values.

v1: https://lore.kernel.org/netdev/20260806155253.50252-1-163wangjack@gmail.com/

 net/sched/sch_cbs.c | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/net/sched/sch_cbs.c b/net/sched/sch_cbs.c
index 1c93469c56e3..27d08ce07ecf 100644
--- a/net/sched/sch_cbs.c
+++ b/net/sched/sch_cbs.c
@@ -75,8 +75,8 @@ struct cbs_sched_data {
 	s64 credits; /* in bytes */
 	s32 locredit; /* in bytes */
 	s32 hicredit; /* in bytes */
-	s64 sendslope; /* in bytes/s */
-	s64 idleslope; /* in bytes/s */
+	atomic64_t sendslope; /* in bytes/s */
+	atomic64_t idleslope; /* in bytes/s */
 	struct qdisc_watchdog watchdog;
 	int (*enqueue)(struct sk_buff *skb, struct Qdisc *sch,
 		       struct sk_buff **to_free);
@@ -188,7 +188,9 @@ static struct sk_buff *cbs_dequeue_soft(struct Qdisc *sch)
 		return NULL;
 	}
 	if (q->credits < 0) {
-		credits = timediff_to_credits(now - q->last, q->idleslope);
+		s64 idleslope = atomic64_read(&q->idleslope);
+
+		credits = timediff_to_credits(now - q->last, idleslope);
 
 		credits = q->credits + credits;
 		q->credits = min_t(s64, credits, q->hicredit);
@@ -196,7 +198,7 @@ static struct sk_buff *cbs_dequeue_soft(struct Qdisc *sch)
 		if (q->credits < 0) {
 			s64 delay;
 
-			delay = delay_from_credits(q->credits, q->idleslope);
+			delay = delay_from_credits(q->credits, idleslope);
 			qdisc_watchdog_schedule_ns(&q->watchdog, now + delay);
 
 			q->last = now;
@@ -213,7 +215,7 @@ static struct sk_buff *cbs_dequeue_soft(struct Qdisc *sch)
 	/* As sendslope is a negative number, this will decrease the
 	 * amount of q->credits.
 	 */
-	credits = credits_from_len(len, q->sendslope,
+	credits = credits_from_len(len, atomic64_read(&q->sendslope),
 				   atomic64_read(&q->port_rate));
 	credits += q->credits;
 
@@ -335,7 +337,7 @@ static void cbs_set_port_rate(struct net_device *dev, struct cbs_sched_data *q)
 		speed = ecmd.base.speed;
 
 skip:
-	port_rate = speed * 1000 * BYTES_PER_KBIT;
+	port_rate = (s64)speed * 1000 * (s64)BYTES_PER_KBIT;
 
 	atomic64_set(&q->port_rate, port_rate);
 	netdev_dbg(dev, "cbs: set %s's port_rate to: %lld, linkspeed: %d\n",
@@ -405,8 +407,8 @@ static int cbs_change(struct Qdisc *sch, struct nlattr *opt,
 	/* Everything went OK, save the parameters used. */
 	WRITE_ONCE(q->hicredit, qopt->hicredit);
 	WRITE_ONCE(q->locredit, qopt->locredit);
-	WRITE_ONCE(q->idleslope, qopt->idleslope * BYTES_PER_KBIT);
-	WRITE_ONCE(q->sendslope, qopt->sendslope * BYTES_PER_KBIT);
+	atomic64_set(&q->idleslope, qopt->idleslope * (s64)BYTES_PER_KBIT);
+	atomic64_set(&q->sendslope, qopt->sendslope * (s64)BYTES_PER_KBIT);
 	WRITE_ONCE(q->offload, qopt->offload);
 
 	return 0;
@@ -475,8 +477,8 @@ static int cbs_dump(struct Qdisc *sch, struct sk_buff *skb)
 
 	opt.hicredit = READ_ONCE(q->hicredit);
 	opt.locredit = READ_ONCE(q->locredit);
-	opt.sendslope = div64_s64(READ_ONCE(q->sendslope), BYTES_PER_KBIT);
-	opt.idleslope = div64_s64(READ_ONCE(q->idleslope), BYTES_PER_KBIT);
+	opt.sendslope = div64_s64(atomic64_read(&q->sendslope), (s64)BYTES_PER_KBIT);
+	opt.idleslope = div64_s64(atomic64_read(&q->idleslope), (s64)BYTES_PER_KBIT);
 	opt.offload = READ_ONCE(q->offload);
 
 	if (nla_put(skb, TCA_CBS_PARMS, sizeof(opt), &opt))
-- 
2.53.0

