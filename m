Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796456080;
	b=smUpI103QTt5fhMAEA1U7TpVI552l4RHi0OE8UKm2tuwlh3FcaeP9aorFJ5NV+OBDhc7
	 Htto0G3z8DQy4ri5OiGE3C+WbO2KuNDTnnspFqXYNHOskhCqPRzob/h4BDUZs4GTm4Uvv
	 Dq6O61gX3WZ0V9p4kS+NZN8ZvIVr/nt3z2xiiBzvTBS8vwu4JsXx0UFMhKaCDxA2SF8BZ
	 SYZ2t/GJSSlFfvlPXzk/1lV9nDXD6HNaFV5pwyrTIujh7zZ7JHKMewvNNcUAqV2qaXL2C
	 3tOXZj+MfbKevtXkCS7yDizPzwH7yUSxc+n+ljx/NaOYR6Gf/NXkF/M63SISCIX15Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796456080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7zN8BzmVgsYqYweuj/x2epguopQN7ZfueDIjV0IG+ZA=;
	b=zKGV15zUdAGygYs+THrTDkxkDssGMaWJhx6fb5o3O3oKjypBBMUjUl19/WYv6fmR5DO1
	 S9+hnID8JolmFrbVxyQOx7ivchVDOTu/91itmJ/jlK5wHubODU/lOUZq5gZ3f3MD5mVdV
	 cCOm3XTs9gzHUC30E4K2KLma7eqOurP+nTx7+2XEFrs8G4flz+A5nlVrOHYOUGMhMiLfp
	 wnhytDCvJAKdjLGGbXRLiMU5F5Pglmk8JGoDrrEuqplzyTXqDsWuXfnw8HNbOvuFDEzgw
	 6Wkv5RQBlwP3IaWfA9ePhVfyiGcjfqJ5eZUug//oX9aOWRGCeMKFiFzfkZ2SjLDJVCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ptV+6RqB;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2CD9606A330
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 07:34:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2CD9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ptV+6RqB
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce1339cfa3dso93328a12.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 23:34:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796456079; x=1797060879; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7zN8BzmVgsYqYweuj/x2epguopQN7ZfueDIjV0IG+ZA=;
        b=ptV+6RqBr+mDjJUsYzUqkndDPhM/Swiy13cq80wKgyQp93Kk0DfUecXTe6VFVPPXQL
         IWcArE2VzcJ4oIHRbZPicQAlpKbbmeIX+Nf0ANEPs7qVoxYDH5z7GnzgqBilC3udBNMw
         pOxswM9fIZRSrkQhb0QGGCAQm0DtLaStrr7W72quk9MZbgtVRmls/Bu+RyXTbXlYVRDC
         RtOPbOxYM4pAHI1M7l2GS7J76a/cGsnM+yg4QP23hgXDYjtRnQiFAZrJ0LBcbMPIOx49
         0Ld787fyi1TAwZNoQYWCppRR3qLnk8OGzc2qGTfs76NcJGtZjhTKBufhrPKhPfNPF2AD
         Kwkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796456079; x=1797060879;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7zN8BzmVgsYqYweuj/x2epguopQN7ZfueDIjV0IG+ZA=;
        b=wyrJ6VFDZEn02oRDsKN3Qk5/lyTDmiqkds4sIpUZi8SjNH9gFyfO80qjdE55ONxZNF
         4MZfSf6r+O4vDiXjj0dqv/swII1xE6S+N4cHkXD0vG9ZjzmdPt5QkP5QzsmD7uaMzU5P
         unWGPE4Dea+Kg0q7FysOBoqm00NOdULZHiBBD5KoJBLrXmph8A99yrZP/Ypdu2g0TJRw
         AIIddDFQuKDvOydeUd+Ws/pxlwpOv298LnzxZ17NW9kGXzcPFnmRlDbDNOFTp9xmh/2+
         9qbOBMKhsfyPQr2BIx8v+0vnTaKGT348HFi8nSwSYHJEyboq77KPFAols3wOMtDjx6CH
         KDbQ==
X-Forwarded-Encrypted: i=1; AL+hErFYjyfhq06kIZEnJNNqQ+kM290nyK7Jg3k7mdHuAAh9kYL4aH6CKJhr924LX4xtOfQ78ecku3/0E0PB4Yc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPsgQA7LZnIuF15QjOYtlJ0dlQuKAWB/LqQeFbvTF0D7bP9Ake
	W+P94tautkhj2rE6HGmcn20bz71vdJ3KkrF7lmXekxeCU8Z9aSuwaAI0zolNUTK+sfs=
X-Gm-Gg: AZFdTZdQW9NZ9Hao7gQCIPKDpwtaKyOfhl8LCPSjC440Prc0CDPJPB1evABUnuA5qEA
	h5xd2+Z3+PlAMNhj91YZSL+osdf5lvY7b0a/96b5jtJgOCCcFFVU8/Oqx0ou3m008K/ds0yKPrE
	ybNMmvvoN01c2Jpt1lOG6Gs6w0kobCTuhWiVBfbYjOn+SWV5mTDaSXSrOSyRDCoZaoX35V2sufX
	IoGUrlRQUhSTqnGzxF2cxmIE1EqstqpFchJAZCp7U9YD4VtVpKGzta98xvNnu39wiIyqX1XijUI
	zMJmjzKFP29QYALE9DXsMylrWkU4oL3iNC5Awgk4BvSHUi25qaa0+zbpeJnpCRoEty5pMJdT4PZ
	V+RxtR8RQeMQePJTE/oRfLgB6T6vukU3YVCfJSeaxhwhP2XPs/qlxxpidf4XIvtStKOF0wI/y+V
	0QHOicDBDICQUIZqTfJlRQyWBEqTV5HjIbKxniwik/Utmpo8XMHDJWz51mhtBp0KKTCmUnt+Fbl
	T+iYAp3t3ExJXsoaKFEMcLIDkod0yfJWhwPij5Jbr3PWZ8BFqj5jAqS68i81TDGchUBLMNiPYR7
	4mN4/Q==
X-Received: by 2002:a17:90b:3c86:b0:3b3:fc1f:a5c4 with SMTP id 98e67ed59e1d1-3b5e06924d6mr3670408a91.20.1796456079059;
        Fri, 04 Dec 2026 23:34:39 -0800 (PST)
Received: from localhost.localdomain ([125.81.164.105])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc37998sm7774054a91.10.2026.12.04.23.34.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 23:34:38 -0800 (PST)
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
Subject: [PATCH net v5 1/2] net/sched: cbs: use signed 64-bit math for BYTES_PER_KBIT conversions
Date: Sat,  5 Dec 2026 15:33:03 +0800
Message-ID: <20261205073304.86227-2-163wangjack@gmail.com>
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

BYTES_PER_KBIT is unsigned long, so ILP32 uses 32-bit unsigned math.
Since v6.8, negative sendslope turns positive, breaking software CBS
and cbs_dump() while high idleslope/port_rate overflow.

Cast BYTES_PER_KBIT and speed in cbs_set_port_rate() to s64 to ensure
signed 64-bit arithmetic on all architectures.

Fixes: 000db9e9ad42 ("net/sched: cbs: Use units.h instead of the copy of a definition")
Fixes: 397006ba5d91 ("net/sched: cbs: Fix integer overflow in cbs_set_port_rate()")
Signed-off-by: Jack Wang <163wangjack@gmail.com>
---
 net/sched/sch_cbs.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/net/sched/sch_cbs.c b/net/sched/sch_cbs.c
index 1c93469c56e3..cb14500a1f7c 100644
--- a/net/sched/sch_cbs.c
+++ b/net/sched/sch_cbs.c
@@ -335,7 +335,7 @@ static void cbs_set_port_rate(struct net_device *dev, struct cbs_sched_data *q)
 		speed = ecmd.base.speed;
 
 skip:
-	port_rate = speed * 1000 * BYTES_PER_KBIT;
+	port_rate = (s64)speed * 1000 * (s64)BYTES_PER_KBIT;
 
 	atomic64_set(&q->port_rate, port_rate);
 	netdev_dbg(dev, "cbs: set %s's port_rate to: %lld, linkspeed: %d\n",
@@ -405,8 +405,8 @@ static int cbs_change(struct Qdisc *sch, struct nlattr *opt,
 	/* Everything went OK, save the parameters used. */
 	WRITE_ONCE(q->hicredit, qopt->hicredit);
 	WRITE_ONCE(q->locredit, qopt->locredit);
-	WRITE_ONCE(q->idleslope, qopt->idleslope * BYTES_PER_KBIT);
-	WRITE_ONCE(q->sendslope, qopt->sendslope * BYTES_PER_KBIT);
+	WRITE_ONCE(q->idleslope, qopt->idleslope * (s64)BYTES_PER_KBIT);
+	WRITE_ONCE(q->sendslope, qopt->sendslope * (s64)BYTES_PER_KBIT);
 	WRITE_ONCE(q->offload, qopt->offload);
 
 	return 0;
@@ -475,8 +475,8 @@ static int cbs_dump(struct Qdisc *sch, struct sk_buff *skb)
 
 	opt.hicredit = READ_ONCE(q->hicredit);
 	opt.locredit = READ_ONCE(q->locredit);
-	opt.sendslope = div64_s64(READ_ONCE(q->sendslope), BYTES_PER_KBIT);
-	opt.idleslope = div64_s64(READ_ONCE(q->idleslope), BYTES_PER_KBIT);
+	opt.sendslope = div64_s64(READ_ONCE(q->sendslope), (s64)BYTES_PER_KBIT);
+	opt.idleslope = div64_s64(READ_ONCE(q->idleslope), (s64)BYTES_PER_KBIT);
 	opt.offload = READ_ONCE(q->offload);
 
 	if (nla_put(skb, TCA_CBS_PARMS, sizeof(opt), &opt))
-- 
2.53.0

