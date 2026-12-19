Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797675603;
	b=FeRhLvI0RsXCHykTtyF52rBekmSzJLP7gPwgxTHOr3zZ2p0NKxGvPFfwbNiXVaJUUHX7
	 t2y2FgSMtzOQMR3LAptXYcmEDsX07xzZbne3Ygv8BtNGoty/7l++a9C4W0cdtDraPchKn
	 ttyQFjgzr/ZFhBUnf3EAuT/wWbz83Segxh5A0ueZKxxm++Z7iSkIZe/4XAIBeyIS7b4cE
	 P2//rkjV4KkL+AwKUzIPZyK+93PIUboeqgX6dEkyc2h14+kJMLWCTLCuRn+KrrFtFWSz7
	 yMF3rPsIvieTT1HikheEGrPyJ205bBYp8rtzlPzAPcpkicGMAqfkU8y4RDLMsBchRFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797675603;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kP9Im9rKfgScukQ2P/YOhUXAFBFyYGxkLjYCn9x97vU=;
	b=MWXFTYmPR/UxeqoxILhkdLl7xXD+UhSaE5Mh9BpKncOAics81hkRRsGHt+K2drsK6JeC
	 bzDAgu2ZO+8e3s2yNxTX6+FjQsZY9XToKJfuDawUctTOwEGSx1T7X3VP02Nc0RMCMqCrH
	 NyV6BcDbJQ9yRfjcmUXU8NLB2xHMtQzoxeaQzFxkzM4HQ0P3bsX0I0F8qxmeDGDDZl4KN
	 VZsdtZ7gQmIMyxcwhC4JSlK8I5gV8xywUCDMncfhUwyRV6yOsPNRM7PKj/4rjFddT+2B5
	 MuO+dncaF8gHsEvK/qukWVNijEct/uZf6Xq3hU1d2sQZL90GXDL7sCG4lcoUR3v4WaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jjfvIso+;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6715606A334
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 10:20:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6715606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jjfvIso+
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso30854f8f.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:20:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797675601; x=1798280401; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kP9Im9rKfgScukQ2P/YOhUXAFBFyYGxkLjYCn9x97vU=;
        b=jjfvIso+igvgJdhFcHGs8Fvzn7ZMfMzCAI4SfFlYxwElumjf4kjb2V8N446BlqocG+
         nwPbcbAZhCzVltQ0RLeI1RES9RZH96luMKO/zMAcSFPunX08Zc6eNhvLPHctq6iAOht3
         YmVkc/61eEEi5Xd7gIM4tQavzR9ASzDsGYWIZusIdf/nexri/f6JyuoUw1S2txLr3Utj
         DVJNqoO06G7I58IxP8jGvHISRj9R5d3t+2058D71oubfLAx4+QPyq0cot30X5dzsBD9F
         yo/RLKpTd8WghxIdGPd16XifSjKbqMGJZ6iEFKd41NFqBfL61HTFGiHV4OXAx2xKHPLd
         D86Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797675601; x=1798280401;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kP9Im9rKfgScukQ2P/YOhUXAFBFyYGxkLjYCn9x97vU=;
        b=UMitJAWF36RSICqRWkoYINdBsMpZKfY0kdv+6ObSZWZx8SwNB/nQqilJM4IqszCft6
         2o8+/m0UaSarMv/uaalOY5NMpTFcV539D3q1rigzayZtte7F6XOBwL8RYuuuefizNCq9
         nHSqK+QLqQwDcLTT/xkKQwLJzmlE581fkj8j2aoRy6NSQNQZsPgg7j88FF/KuwROozmL
         Yy3TZd5B1exPtOknjkc8vIb7QUoMws5MPfTlRPwAmE7Dgn2fG0ya6K9jzKxT4mZxgSKW
         0ibTfxguMrqPqTfgdutsYzhAoHmzBLNOjxp1PZKymH5VQcQa+2mcP0XEYogULh0AMk/B
         9JtA==
X-Forwarded-Encrypted: i=1; AL+hErEqvfRy/j+T4ozanjt9pluOzyN3izOOMa7/jGNZ22uDxppriMCo9vxldoY8ZoQqPmdiHPGhGD/IvjSt548=@vger.kernel.org
X-Gm-Message-State: AB4q+uETAoPTZBbElcokwZoRShV/fmlL2kbNps4Y8/yqiMgBq6laskBi
	0RlZpRsbAj2QmejAKXrPOrPyq3PXJBzv6H1uIBrwbxohlKpVOnNdoL/N
X-Gm-Gg: AZFdTZfc8zq06pH+ans7cEKYIPqBbnat30khtX0RUSk/3QCIVMDJaGJ8Usx8OIvdw+C
	O+bUSt38UW1VECML9hiaWWKT65w9bedj4bnszgAniQdX951ebFveCk6onMcxG6f+ZBkocugD6FE
	wwgoifzCp79q6lEaDJY+3gbPEIGSfTDwkdusEXc3pTiIQIQbZ9DMiK1MgLLnKXFXZvZUXfIW1sW
	a50Mky764BGm+O3JnfISH0VgB0S8KOhOAXcP2FD/30C/fBP6VCniXH5xu6RW3pB45rZ4FpubqAM
	Sv9DNgFoBnfjAloqEbjHHAlcARcNT5YMCqT9m6M++R8ah6c6QCQgMsiY1KYkbR5PEMEZGy99+8c
	IWDjINg97OwlZCWJ/3pXQhsHBki/iCn1cde6pJTgAxVjKht3eS/ZiF1jsu+NXmQJnLfBR2jemmE
	9DnKeGJmMeowRoV+HYAaFRkj/owcFoUJ1tt5X901clEhNVdrxfsVZmhiTH7+HTjeNl9bpCU8vav
	kuAk5T4wHdxZIDMsB+1ZTQYrjMxcGTnPj5l8tSvGxIaqN5zBggEnn91oiVcnY9bZWlkw2SnFKIn
	P9KgIjKRhBLjjTjkv6x077CkbRnOI5VVPHovCt8vxQrIVRhEn/HcAQbCIdgz4I3MbzA=
X-Received: by 2002:a5d:59c3:0:b0:4ee:4d5b:94b with SMTP id ffacd0b85a97d-4eef68e282emr1761869f8f.29.1797675601054;
        Sat, 19 Dec 2026 02:20:01 -0800 (PST)
Received: from DESKTOP-7KDDCQ4 ([46.2.218.134])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cce828sm3232608f8f.45.2026.12.19.02.19.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 02:20:00 -0800 (PST)
From: Kerem KIRMACI <kerem300yt@gmail.com>
To: Richard Cochran <richardcochran@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Vadim Fedorenko <vadim.fedorenko@linux.dev>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v2] ptp: Annotate lockless max_vclocks reads and updates with READ_ONCE()/WRITE_ONCE()
Date: Sat, 19 Dec 2026 13:19:54 +0300
Message-ID: <20261219101955.1945-1-kerem300yt@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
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

ptp->max_vclocks is updated under ptp->n_vclocks_mux in
max_vclocks_store(), while max_vclocks_show() and the early check in
max_vclocks_store() read ptp->max_vclocks locklessly.

Annotate the lockless reads with READ_ONCE() and the update in
max_vclocks_store() with WRITE_ONCE() so concurrent sysfs accesses do
not cause KCSAN data races or load/store tearing, without taking a
sleeping mutex in max_vclocks_show().

Found via code inspection while reviewing drivers/ptp/ sysfs locking.

Fixes: 73f37068d540 ("ptp: support ptp physical/virtual clocks conversion")
Signed-off-by: Kerem KIRMACI <kerem300yt@gmail.com>
---
Changes in v2:
- Drop the sleeping mutex_lock_interruptible() in max_vclocks_show() and
  keep the lockless early sanity check in max_vclocks_store(), using
  READ_ONCE()/WRITE_ONCE() instead, as suggested by Willem de Bruijn.
- Drop Vadim Fedorenko's Reviewed-by from v1 since the implementation
  changed from mutex locking to READ_ONCE()/WRITE_ONCE().
v1: https://lore.kernel.org/all/20261213150739.916-1-kerem300yt@gmail.com/

 drivers/ptp/ptp_sysfs.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/ptp/ptp_sysfs.c b/drivers/ptp/ptp_sysfs.c
index 8e0e0aa09..ce0a96315 100644
--- a/drivers/ptp/ptp_sysfs.c
+++ b/drivers/ptp/ptp_sysfs.c
@@ -287,7 +287,7 @@ static ssize_t max_vclocks_show(struct device *dev,
 	struct ptp_clock *ptp = dev_get_drvdata(dev);
 	ssize_t size;
 
-	size = sysfs_emit(page, "%u\n", ptp->max_vclocks);
+	size = sysfs_emit(page, "%u\n", READ_ONCE(ptp->max_vclocks));
 
 	return size;
 }
@@ -305,7 +305,7 @@ static ssize_t max_vclocks_store(struct device *dev,
 	if (kstrtou32(buf, 0, &max) || max == 0 || max > PTP_MAX_VCLOCKS_LIMIT)
 		return -EINVAL;
 
-	if (max == ptp->max_vclocks)
+	if (max == READ_ONCE(ptp->max_vclocks))
 		return count;
 
 	if (mutex_lock_interruptible(&ptp->n_vclocks_mux))
@@ -325,7 +325,7 @@ static ssize_t max_vclocks_store(struct device *dev,
 
 	kfree(ptp->vclock_index);
 	ptp->vclock_index = vclock_index;
-	ptp->max_vclocks = max;
+	WRITE_ONCE(ptp->max_vclocks, max);
 
 	mutex_unlock(&ptp->n_vclocks_mux);
 
-- 
2.53.0.windows.1

