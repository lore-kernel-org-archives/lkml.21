Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818407;
	b=lUms0Qgqc/jSRsm0rM20qIWuOunE3AiTrLGsVdQ8JeVDSODU9Kl59l6n7znSvpgRxisM
	 vClrY71Lo4d6xH4G1Ngt6/8byi99D481jXNdfwYyITE45zC9Vs1LOCsvM30JIjvP7ltO+
	 RzR6LZICqZmVPJlF9SuUCGtWQU5XES8q5t3liCh+P5VEMBbGmnMuph3pCjcC1nQU1y5GO
	 GTFisKI7BKO00qcu6dJsthCcNi5595ycSmV0zYAWxo7JnvU9J/IFEWDYdpS12FNnjGsYy
	 phpuT5OEZXcKtCnCpbUQz/FkHMPzFuu6SFNMhhwYDU2HFxk2RUcVY1MFdc8LqH0mlSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6Nnzu8Z36Rd1APaFClp7m/LPhEjs+HQjxakI3lLwIw8=;
	b=j+Cy82bYA2oXPpsAZcxvm9z50C0OGQk72HbphRDFVbakxydn5KjhizkiCA7bxwFt5k9+
	 0l34M8y04k8oxjTn9Z3ekAjbu6dCnpELc/jzrB5peqmc9yGBI0D98cRUEt2PxoGckqMJ/
	 T5Akien74A9fmwNKLc705yrYCy5KicBYfW15X5Gu2J8Wj9yY4vlPJ0eoB9SQ5VbvjyVd0
	 MmnVrtSxdEgDnveZ2Z1R4wlaGoUR6D/Pck7Ff3oyFcgINEF403pIxm/dAqM2JK/W4OJDJ
	 74qdD7SgtLXjYW6kEK6oHKDu3CioLKZ7CkuY+hDqNhHK/9mVHaIs7SzD2Nlx+xAziaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YwKJse3+;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 195CC606A680
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:13:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 195CC606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YwKJse3+
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e0fb8ca55aso565626b3a.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:13:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796818406; x=1797423206; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6Nnzu8Z36Rd1APaFClp7m/LPhEjs+HQjxakI3lLwIw8=;
        b=YwKJse3+c96xclan0r1TCUwWapP1SuYLIWE7ZDayrsJLPuRbPzO8EmzQvYisvYdGRv
         Jtts+ImtpS+Fpq+Pt1SLPsPMZN3CRmZ1ZGMGTWHHGkcBdXFPV4lfKvcxTviUQRmYS9uE
         3ZmE6AV/e/4xrMJphfWtKUnYawtRvQKm4BXi+UiuLMdXnKnImP0U05kAsVeiiy1UMHEu
         rrp3E9xj81osEkHxhCwuIz2ONKYsZEWuE9jyzsF1oYu3mIIHaH95ZJ+tY/wAhhrGTixz
         hbhncrCxYMWzofxl8jATW5e3Uy/ZZoEXJOIIFwkzsM0F6jKp80hQfW5Q/9t06mlq0Ms8
         1MVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818406; x=1797423206;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6Nnzu8Z36Rd1APaFClp7m/LPhEjs+HQjxakI3lLwIw8=;
        b=K5XT/N0+qe185W7aN7hTgJr/QPa6kyGeSYpxPShLje5qByMBcg85Smx28geCBotKm3
         0f8LYPp8E9Zf/RTG45FHWVrHffEjGTWqkIiYSb7G0fCEATJMu5ZkjT06leZxVfY1NHaG
         hCoYDJqB/9MmzEaiCA9VLjhtIGOGvcEzWcYzg//dNOa/sawj4sHDUcNorlKduo1p9YLt
         PeIheK5cmtRYo1/lIIrBxtVBHVcHQ9Uwp5ueO8mW77Sv2t/2BQmH99Q/NL1eicNb1ZT4
         yc0pTd+NuBxuhrEfzKrBfYdBVYtIiEZK+PmBKLPZ+YR25HwoGwxikEe4Ed1EewvOdK74
         IXyw==
X-Forwarded-Encrypted: i=1; AL+hErHODoelp2oUYpvQIw5bhU0KxPHMSW2nxbJHCI+Oyk0gjEefJO8GzJEQ/Pea49RqizoIxtq1a2W/A65qFuQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGx+TanYwJcNac4IbylKTz6I8th2CXMgbYqMK7YcRRB/bvyNXiT
	6xAs88Z9KDHVRPVHipYpxOScsXr+AbMlNeCuM4Izfn8sYEiLr36voOhN
X-Gm-Gg: AZFdTZeAtc7sNaA0k8hbZPO8tFblccD4cwF+qcgHqowOrrxpfbfYQWt+m9CW0lkWPLS
	fWZt2wq+7i4G9w2DAsIu7K1WeAyy+VIxlXLUjAIF03xp8gdoEFxrTo2fw/HsSyEjosr/5hKMt7U
	8qx5aBbcu5DqqaPKORgGuTGjB3zvobkgltRkxq9ABAghSTkpm6zgKRFYyMiTffbwh8MC9whFIBH
	OG4Nl3mDFC30okUgwfHq9AuTSu/hB6dU+1vHk7Im8oU3+wh2GIxTDeCEVeVyKD/Bi0voEBHSnWh
	essWrj2m6g/IazwX9jvwPHR9q4yNQ9bcc7At/UfJA9A3NVxhNhhEBatLZgxv2kwCDHSIIfzIkhI
	8/E1IReTuwBmvke1Om5l4eIPBCNk/4Vp7BJvfPNUOG+KCTtpubXMPub/j2BpszciiCYcAM+Hiek
	cVs1Lu7olrZMxnXQra8BewXyriOVOKZFIa5JV1zI+aI9S455PPtjDeuLUFNx0E0ur1yuYCMDSIk
	tQ+bV3NceVBJiUYtLI+j2ksKkRg9LPnWEE1XT7hagzusfDub8IvlzHFW+ujggroylknzFfz6ueZ
	QGIHlEyJsIUX/+NL9YH0pNqT9EqEnBItzPjhs17x0rRk16frbrsFht9Vr6iLsQ==
X-Received: by 2002:a05:6a00:4f88:b0:886:77eb:38fb with SMTP id d2e1a72fcca58-8e4ff5de473mr2987559b3a.25.1796818406341;
        Wed, 09 Dec 2026 04:13:26 -0800 (PST)
Received: from localhost.localdomain ([125.81.164.105])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fbf8cf25sm1646249b3a.33.2026.12.09.04.13.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 04:13:25 -0800 (PST)
From: Jack Wang <163wangjack@gmail.com>
To: netdev@vger.kernel.org
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	"David S. Miller" <davem@davemloft.net>,
	David Laight <david.laight.linux@gmail.com>,
	Eric Dumazet <edumazet@google.com>,
	Elena Salomatkina <esalomatkina@ispras.ru>,
	Simon Horman <horms@kernel.org>,
	Jesus Sanchez-Palencia <jesus.sanchez-palencia@intel.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Jakub Kicinski <kuba@kernel.org>,
	linux-kernel@vger.kernel.org,
	Paolo Abeni <pabeni@redhat.com>,
	Victor Nogueira <victor@mojatatu.com>,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>
Subject: [PATCH net v6 2/2] net/sched: cbs: use atomic64_t for idleslope and sendslope
Date: Wed,  9 Dec 2026 20:13:01 +0800
Message-ID: <20261209121301.66308-3-163wangjack@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209121301.66308-1-163wangjack@gmail.com>
References: <20261209121301.66308-1-163wangjack@gmail.com>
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

q->idleslope and q->sendslope are written in cbs_change() under
rtnl_lock() without holding qdisc_lock, while cbs_dequeue_soft() reads
them concurrently on the TX path under qdisc_lock. On 32-bit SMP
kernels, non-atomic 64-bit accesses split into two 32-bit accesses and
can tear.

Convert both fields to atomic64_t. cbs_dump() is also updated to use
atomic64_read() for type consistency and future lockless dumps.

Found by manual code inspection and verified on a 32-bit SMP kernel
(ARCH=i386) under qemu-system-i386 -smp 2.

Fixes: 585d763af09c ("net/sched: Introduce Credit Based Shaper (CBS) qdisc")
Signed-off-by: Jack Wang <163wangjack@gmail.com>
---
 net/sched/sch_cbs.c | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/net/sched/sch_cbs.c b/net/sched/sch_cbs.c
index 9ef31ecdaa05..0638d58a8e87 100644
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
@@ -188,15 +188,16 @@ static struct sk_buff *cbs_dequeue_soft(struct Qdisc *sch)
 		return NULL;
 	}
 	if (q->credits < 0) {
-		credits = timediff_to_credits(now - q->last, q->idleslope);
+		s64 idleslope = atomic64_read(&q->idleslope);
 
-		credits = q->credits + credits;
+		credits = q->credits +
+				timediff_to_credits(now - q->last, idleslope);
 		q->credits = min_t(s64, credits, q->hicredit);
 
 		if (q->credits < 0) {
 			s64 delay;
 
-			delay = delay_from_credits(q->credits, q->idleslope);
+			delay = delay_from_credits(q->credits, idleslope);
 			qdisc_watchdog_schedule_ns(&q->watchdog, now + delay);
 
 			q->last = now;
@@ -213,7 +214,7 @@ static struct sk_buff *cbs_dequeue_soft(struct Qdisc *sch)
 	/* As sendslope is a negative number, this will decrease the
 	 * amount of q->credits.
 	 */
-	credits = credits_from_len(len, q->sendslope,
+	credits = credits_from_len(len, atomic64_read(&q->sendslope),
 				   atomic64_read(&q->port_rate));
 	credits += q->credits;
 
@@ -405,8 +406,8 @@ static int cbs_change(struct Qdisc *sch, struct nlattr *opt,
 	/* Everything went OK, save the parameters used. */
 	WRITE_ONCE(q->hicredit, qopt->hicredit);
 	WRITE_ONCE(q->locredit, qopt->locredit);
-	WRITE_ONCE(q->idleslope, (s64)qopt->idleslope * BYTES_PER_KBIT);
-	WRITE_ONCE(q->sendslope, (s64)qopt->sendslope * BYTES_PER_KBIT);
+	atomic64_set(&q->idleslope, (s64)qopt->idleslope * BYTES_PER_KBIT);
+	atomic64_set(&q->sendslope, (s64)qopt->sendslope * BYTES_PER_KBIT);
 	WRITE_ONCE(q->offload, qopt->offload);
 
 	return 0;
@@ -475,8 +476,8 @@ static int cbs_dump(struct Qdisc *sch, struct sk_buff *skb)
 
 	opt.hicredit = READ_ONCE(q->hicredit);
 	opt.locredit = READ_ONCE(q->locredit);
-	opt.sendslope = div64_s64(READ_ONCE(q->sendslope), BYTES_PER_KBIT);
-	opt.idleslope = div64_s64(READ_ONCE(q->idleslope), BYTES_PER_KBIT);
+	opt.sendslope = div64_s64(atomic64_read(&q->sendslope), BYTES_PER_KBIT);
+	opt.idleslope = div64_s64(atomic64_read(&q->idleslope), BYTES_PER_KBIT);
 	opt.offload = READ_ONCE(q->offload);
 
 	if (nla_put(skb, TCA_CBS_PARMS, sizeof(opt), &opt))
-- 
2.53.0

