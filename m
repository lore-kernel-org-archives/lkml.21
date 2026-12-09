Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818400;
	b=hawYtpm2+z+h8sKVYELiDJlK3jHC9SNTwCgCMzM/OnLcnNEWOO2YJYsCTV/fvwlEBKWW
	 1rMe0Nd68VyfVBp6vVKV1cP/yx+Bko0lzyqYUelQxuBawi2WLkjlBX/TiwGkwyoCJg/ZO
	 oQh4vqs7BbF6CVms8zej3tSB6X6BNQGVg3+PqcN8p1nD05UdI5DBoNvzZVCrf0KzPNXX4
	 AOOtVokyLM88w4vus4gkqoa6B/veF3CO/FG36Xce3ytMSX5EtGPpkrC2JkF0W6iO7cvxs
	 eUL3bX0iAaL197VMFqShm03NYa7D1644i3FwbsaUAEVbIQ0SO9b6XGfqyHEx0XjNW9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NuaHj0Sj2a4u3vr4XpmLk5xAuQU4TrHOEZJYZp1cHLY=;
	b=R2YvIc15YbpnvGhEF8gJd/ydfI1Q6pt2FayOWDcrLdoLmQMwBrIe2hy+cIeEKVQTXaqe
	 LrUzYFG1KGZ/rWkg3JTTIlcrIwtjXZvUXHaONS3FouOwej9Loy8n9QTvU/vh7YrdV3HQL
	 nsTT7J6AccfT/LfZu1qVQ1+qGbSB3y5n8kxIi8d3JSNPISIbMZQBQJjL/rndlifPUCUbZ
	 d+ARy9dXHrgWQ/S3XE/n0WewpehRSDp8OBt2AcBA9I/uS7ZAggQmer9v5yjW9ls1YREdY
	 rKpXJsrt4BvRP6AMTkG1FD1+1+ueLFiucAhfkiVotD8ST/BsGQwuGHO31HdqGS+RMaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bnbt2bAj;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0922606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:13:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0922606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bnbt2bAj
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f0414c1062so5875465ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:13:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796818399; x=1797423199; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NuaHj0Sj2a4u3vr4XpmLk5xAuQU4TrHOEZJYZp1cHLY=;
        b=Bnbt2bAjPPtfz5NxcUbxZFeKKBxyxu+6mnrARX3Ao4S5gx+chFiftYy1KSnkcrjaxM
         sOrbtuJ3+r6c8ae05ILY2XZPtWiLeCO8Q5aHsQCb2Z/SVoCjQc2RMTbYdVo0H2BZPaeN
         kVFqn9wMlqhVCH1V7K399iRdLv3vbvm5puZ2/ftS7t0ITLX0gE7UkiAR7hCvQJMa2H0a
         R2cZPVSwFUIQPDs9EMjEqt9z9qcxAiO2ys+P+w3im7WllEJqzqJeU9X0nEtnvNTH+wzX
         KeMzWb6SAgOg6WbW0k7RgMyhJE6lmIllL0Up/hQ7vflUdSyPMPNK01lRMzYhs9rMMHpV
         D4BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818399; x=1797423199;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NuaHj0Sj2a4u3vr4XpmLk5xAuQU4TrHOEZJYZp1cHLY=;
        b=TawMTrMgXYD4uknKzWX8mAmmus174yKupIUR4VGVGJauIA7Y9ogVbwu96EKi7m0FOn
         cdprwW9FR8O1Hv1N4Oqz8ZpAcApLONFJUspGiRxJmeUVl5KadpecjwtsKt4ulft8COgO
         2ikHsqOaqdWXzw/tfMJjy3eg+z6lQGLwiZNMY4J+7gHbiyGKnlr5zg5i7tO5QQngjOUI
         c5OXJs7ojWxP0l2iYu0kPShJw9BswrTHvo1rvf5hZeqO2b3bVa1uIK6fUV7Rk7OT7VR1
         /Cm9Iq/XsxDhIjuoSvsK5y9Hrjj6PhSvMpm3l1DVmWXN0nfazUSenRiXUiJb81ZmUSqQ
         0yQg==
X-Forwarded-Encrypted: i=1; AL+hErG3b+RR0PvnNX7SFSyzoIEKzUDPSIKGVXwWIKjvqiOFN+O+Cr2kSwLoBMlOsOXX5FTAkKRMTX3YwBeAotw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXkKGyXfn15o2vTrHpqKHJ3WQ3J2CSQv/P9TsjRFN68f7vxi92
	5jamzuSZrZ7fowcwYEGMdd92s7ve8wRDkczqHhXVqgwwSK1KQDI4Mt6m
X-Gm-Gg: AZFdTZcapS+S90iNboMVbBqgJMX/l3vevx2qimp8C5BRGMCfdh/lHPfFJZ97KR9fX1E
	THVGGGqyBfymnp4IcMWPVG2N09JmWnezaE1vzN4+li74XxruoF8mRuDmU5Y9W0pvcCbsrqfMeKj
	X0lmJphkwTjXHcSE5mB6UMpODuPDbir3EBI9M/Z/GTN4XNSpYxdN8hL9b/SDnb4kGtgfS3YZt+A
	dXTCkjhfdzMnZvEXG2FVv8sSqfUhvIjY703gfmW/uNTFikJ1bvbT6o2ykykO8Y+AlSepi3RH1VP
	J3/EmnQ2WJY8y5furucx8WqtqxNUWnSgy8E9xd1PBw5SOm3tRcYAfSm/GMdYi4tvqNQ+b2v2QXC
	eEL82f6YO/iJXdO+ugOAGpxLGmLvRiVTJ/c1IG6u9cAL36marguuspR7fwwRgF/Tp6oh5oVgKiz
	+WlNIWykdCnIUhZa6DOv/aIpldIvI2AYjtfb6zE0qTaduzAk07wf6VEXBc7wt4Dh25MGGUweCya
	9AsFBOwZnSqH7WPvHgURsX87GnIg89H5s1fwYs7IUHBEGHw07I67umAxPaWIlijIuqQXvgixdw+
	fJdtYce4Y/zkCIDTAXYkAcASuqprYzjR7FGDoNma4X7ADRNt6Ef/sPaYAfS6
X-Received: by 2002:a17:90b:42:b0:3b1:b66a:c05 with SMTP id 98e67ed59e1d1-3b86f370fd4mr2484884a91.14.1796818399094;
        Wed, 09 Dec 2026 04:13:19 -0800 (PST)
Received: from localhost.localdomain ([125.81.164.105])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fbf8cf25sm1646249b3a.33.2026.12.09.04.13.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 04:13:18 -0800 (PST)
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
Subject: [PATCH net v6 1/2] net/sched: cbs: use signed 64-bit math for BYTES_PER_KBIT conversions
Date: Wed,  9 Dec 2026 20:13:00 +0800
Message-ID: <20261209121301.66308-2-163wangjack@gmail.com>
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

BYTES_PER_KBIT is unsigned long, so ILP32 uses 32-bit unsigned math.
Since v6.8, negative sendslope turns positive, breaking software CBS
and cbs_dump(), while high idleslope and port_rate overflow.

Cast speed in cbs_set_port_rate(), and qopt->idleslope and
qopt->sendslope in cbs_change(), to s64 so the multiplications use
64-bit arithmetic on all architectures.

Found by manual code inspection and verified on an ARCH=i386 kernel
build under QEMU.

Fixes: 000db9e9ad42 ("net/sched: cbs: Use units.h instead of the copy of a definition")
Fixes: 397006ba5d91 ("net/sched: cbs: Fix integer overflow in cbs_set_port_rate()")
Signed-off-by: Jack Wang <163wangjack@gmail.com>
---
 net/sched/sch_cbs.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/net/sched/sch_cbs.c b/net/sched/sch_cbs.c
index 1c93469c56e3..9ef31ecdaa05 100644
--- a/net/sched/sch_cbs.c
+++ b/net/sched/sch_cbs.c
@@ -335,7 +335,7 @@ static void cbs_set_port_rate(struct net_device *dev, struct cbs_sched_data *q)
 		speed = ecmd.base.speed;
 
 skip:
-	port_rate = speed * 1000 * BYTES_PER_KBIT;
+	port_rate = (s64)speed * 1000 * BYTES_PER_KBIT;
 
 	atomic64_set(&q->port_rate, port_rate);
 	netdev_dbg(dev, "cbs: set %s's port_rate to: %lld, linkspeed: %d\n",
@@ -405,8 +405,8 @@ static int cbs_change(struct Qdisc *sch, struct nlattr *opt,
 	/* Everything went OK, save the parameters used. */
 	WRITE_ONCE(q->hicredit, qopt->hicredit);
 	WRITE_ONCE(q->locredit, qopt->locredit);
-	WRITE_ONCE(q->idleslope, qopt->idleslope * BYTES_PER_KBIT);
-	WRITE_ONCE(q->sendslope, qopt->sendslope * BYTES_PER_KBIT);
+	WRITE_ONCE(q->idleslope, (s64)qopt->idleslope * BYTES_PER_KBIT);
+	WRITE_ONCE(q->sendslope, (s64)qopt->sendslope * BYTES_PER_KBIT);
 	WRITE_ONCE(q->offload, qopt->offload);
 
 	return 0;
-- 
2.53.0

