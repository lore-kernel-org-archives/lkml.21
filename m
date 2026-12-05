Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796456084;
	b=CdZ2yWXX6LMtaQruxZjuAhejZlahA8lEancZQvUaR2qrUrTjRIzqoR3HhTS72Huqfmwc
	 RpTyj7iNM8bAYEax2WAr6uBAzaSZY4VIn69s1UKN9MwjsMHPcr027raWzzQHS7NzFSbni
	 3oN9NUcoc1kPWDQpZYIZP3Od/a/qJZMZDqFL9HaEaZwPZNC5siLrYuSV3iY+D3bHskJHf
	 Svui9jpePO0Qb5QFaVKJ7KY4BlG3OgEYqJBJ9IYtSykqy4Dk/OOrfIVyIWG8BgTM+PsFL
	 6UoOJDK/HB+XZPMLmPALrc8N28E/ukuFjv9KuoYypLGZoAmP1hqCXuHwziWaljI4pxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796456084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VQJmxEsBZWhEJA9/XxL+VmnS7Ukr8DB7KV7UyihykII=;
	b=AS61lfusBeNpzjppPDVStdSUFb4ngYCBgawswLy7R7ygX7XAtpT84UYxfsuwjaGNT4OZ
	 LIxkpmm4Tq7Q1UymmrA0G8AFDpRJ59r49GXjzqNYdCkzQuqnui/sCWJf7FE2F40VTinN6
	 nGX1+eMHpEnZY4T0K3RAmLWqr1WjZNn8Ow9RtUyX+3D2UfszKzzkaZiiUqidS7oGuEWsw
	 +AKS0vdZ9fDCzfLamtU+LfYx2x/zm1qN79XgWF+SRMJL9LQsEAlBVSx9LIJowdps1Mc1U
	 hH1YCPK1bsqXnbB+8weaTOEZfV+LScr2mllwoSt3xVaJy5ZRraiCKH35VEiSqdNnnVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jsI2iqbG;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 906AD606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 07:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 906AD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jsI2iqbG
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f05bc71e01so11557885ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 23:34:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796456084; x=1797060884; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VQJmxEsBZWhEJA9/XxL+VmnS7Ukr8DB7KV7UyihykII=;
        b=jsI2iqbG4IOU3c895kRDZIYR6vMV8NI2cIlIEc/iHVhdkG5cWjKrcNc7fC4PVNok1h
         qO9aWjR9HG3mc6E9r/dEBNavxq6UPBhQUIPUDMYC4jRR8ugVp9+it9wUa7zp6PPhnFw4
         oqnNG9N1+KlidUsk9sUaRdWbi2iNkYErxg+WiGpcitC+aNwGgqNJN1WkBokZcHcen6NU
         ZXodbit2pjvBLTxCG4RUKPX4Lii+tbRjXeevsDU2+R5Zd4v+iFEMP3L5vhEqX4/aQazr
         x66kGIHZri5I3EgGxRuvU07KfgYPGjs4f/EFMx308X5fvBYlCF++0bpQsKKwoi1qiWAz
         +baA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796456084; x=1797060884;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VQJmxEsBZWhEJA9/XxL+VmnS7Ukr8DB7KV7UyihykII=;
        b=FG/ndSMyj1uJvftKKZGDRY+MJ/YbJIPnW2VM6GzOx3k8FU8XJ4QdxtmLvStOiIfI3x
         prE4ePX3m5KxVnhxFPLFuJBATfCqPMutZ+8WWzWrmTYBWXo3ZQ7kNlXhcI/hFMq/ACDc
         JUSY6DmzbFlBJClYXgH5/yKC7t71ScjA3uhSJDrnmSWfnFiptAqhcFKVF9AX6DzkmsGt
         2zXqwY2CjFoNcEg0Qn203piT6S7gYkxunoEYhyQ/UMovrUgS96RRoCy05KlSRHce153Q
         un3IddoZBuWf1UNyzBG80miXsBV2qGcQeE2hriFY8v4xxzOV0MCXL/EcjHSsfqCmeTf4
         mRTA==
X-Forwarded-Encrypted: i=1; AL+hErH+38DASdZ6/ptlmzxOBF42vaqjAX3h4L990bLJcQYAylfsOtvYBfw8EsAFbWWeOoZ0IE3paCQi1VWQ5Xc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJLstkC5aAvxSjHt14hxg1c6oQQQH6MAF10jmeOoXNoGNYjYGt
	yItS0q2m6Ik/MSasHoMdbSdNQ4GXadAf9aLKaljXY/uuXdECr3+fUpv7
X-Gm-Gg: AZFdTZcqxtTkqQADRVLAFa6WAW5f8k3Rn3+YnbIEt4jrYkSu7WUOM+6KgY+g8zJc6xm
	kosQBpoQstaIa+tetCDLwzNvT62vpO1NdJQ2dVclbRcZEJKlxvmh5IqgCtYUyOvR9gCdrUVTEJ0
	JP72rONSUdWVfJu09mb1VLyh4Wtor5m+aM2q65cIaRPIkj5NsOhF/BJUoUE/z5wwtYEo1cZLETs
	NJ/LVW07cHfJC5jEK9ZSYJDD/RLROuZpUtCZ6n6j5Ll8LgB/FfqAYJrOhCedsfjq99GelUsG0ql
	tnqADGO+8Xnm69h0kBvXu5dBbCD9tKUFm790xAI6g2BQZUMxkizEIbXvpEWYxEy7u6WSJnRO08t
	xkRGw5IReXDBvu4MSxvvKKdrTH3X2m0ZtMFxMfd+Xu/5p+xKnnKRmADN8shpndpLs25RlWJvM7E
	Gtn9NPnnYK5Kf88Q4zzx2jHa9Ryxs7XjL+kLhMOM1LHytXwMBL/qBNs6NJYTzFYtBOxbuvlxms0
	IDEBGk06T5QB2VmPnYJ/1LlkbofXq+SIn4aCoWl3MXVLT++45jALjaDAYAo6Tgmc4GTDpWVleuR
	Er+CecY=
X-Received: by 2002:a17:90b:55c8:b0:3b0:92b2:2e74 with SMTP id 98e67ed59e1d1-3b5e064d8b5mr3517314a91.62.1796456083943;
        Fri, 04 Dec 2026 23:34:43 -0800 (PST)
Received: from localhost.localdomain ([125.81.164.105])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc37998sm7774054a91.10.2026.12.04.23.34.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 23:34:43 -0800 (PST)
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
	andriy.shevchenko@linux.intel.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v5 2/2] net/sched: cbs: use atomic64_t for idleslope and sendslope
Date: Sat,  5 Dec 2026 15:33:04 +0800
Message-ID: <20261205073304.86227-3-163wangjack@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205073304.86227-1-163wangjack@gmail.com>
References: <20261205073304.86227-1-163wangjack@gmail.com>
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

q->idleslope and q->sendslope are s64 written locklessly in
cbs_change() and read concurrently in cbs_dequeue_soft() and cbs_dump().
On 32-bit kernels, plain 64-bit accesses can tear, especially for
negative sendslope values.

Convert both fields to atomic64_t, matching q->port_rate.

Fixes: 8eb54a421a62 ("net_sched: sch_cbs: implement lockless cbs_dump()")
Signed-off-by: Jack Wang <163wangjack@gmail.com>
---
 net/sched/sch_cbs.c | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/net/sched/sch_cbs.c b/net/sched/sch_cbs.c
index cb14500a1f7c..27d08ce07ecf 100644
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
 
@@ -405,8 +407,8 @@ static int cbs_change(struct Qdisc *sch, struct nlattr *opt,
 	/* Everything went OK, save the parameters used. */
 	WRITE_ONCE(q->hicredit, qopt->hicredit);
 	WRITE_ONCE(q->locredit, qopt->locredit);
-	WRITE_ONCE(q->idleslope, qopt->idleslope * (s64)BYTES_PER_KBIT);
-	WRITE_ONCE(q->sendslope, qopt->sendslope * (s64)BYTES_PER_KBIT);
+	atomic64_set(&q->idleslope, qopt->idleslope * (s64)BYTES_PER_KBIT);
+	atomic64_set(&q->sendslope, qopt->sendslope * (s64)BYTES_PER_KBIT);
 	WRITE_ONCE(q->offload, qopt->offload);
 
 	return 0;
@@ -475,8 +477,8 @@ static int cbs_dump(struct Qdisc *sch, struct sk_buff *skb)
 
 	opt.hicredit = READ_ONCE(q->hicredit);
 	opt.locredit = READ_ONCE(q->locredit);
-	opt.sendslope = div64_s64(READ_ONCE(q->sendslope), (s64)BYTES_PER_KBIT);
-	opt.idleslope = div64_s64(READ_ONCE(q->idleslope), (s64)BYTES_PER_KBIT);
+	opt.sendslope = div64_s64(atomic64_read(&q->sendslope), (s64)BYTES_PER_KBIT);
+	opt.idleslope = div64_s64(atomic64_read(&q->idleslope), (s64)BYTES_PER_KBIT);
 	opt.offload = READ_ONCE(q->offload);
 
 	if (nla_put(skb, TCA_CBS_PARMS, sizeof(opt), &opt))
-- 
2.53.0

