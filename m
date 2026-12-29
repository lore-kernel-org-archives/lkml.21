Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798574679;
	b=xlx6NMKFyFgOk58dqAiS2s/jeG+5cos4Wl/upPvoNme2AAq7RoNebXX3iVeSlgq0zfOl
	 rWYHUkvdn7DnZOTcdi8ecZb5w1jC1oeC/qWC9UtHDxaTEixMuvaivsahJ9Y7DUi6HBupy
	 JgKBwMTgTJ5HqTAicPPRfZ0P1R/fNhn3hNknhkvUoGWMg3XaOUXRRQajTvOupNm5dQ9uZ
	 5wr8oUepnx4+k82liEYggNi8TewckW9OyOml5LQJ4W2Yuj8CAEA/fjnuCowhrd6aJ4jkZ
	 veIHlUUUJEVWCUxRU7QmxclqBiCv84E7Ie903N+Nv5aFZDyA3xt/alnS2Pjy4sRH05A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798574679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QkYLb4ViOmYL7CTMc4VJL0bc8+KOY8C4jLLvCfrdBME=;
	b=mz2E62tVTY9uVJuo20hpwKT5/m68U2Bzup/mDTllZ4CgYJ+cMacN6wB/vLD7lznhtPFk
	 3aj+0KA+KNO0Z/x88xYeui+FjQx3jN0B2OFxB6hmWBl+mHZ6SKkU8g0bIBub7Q8ZB8K4t
	 EeWJmGz+LoGFBaA9X4DF1uoFbDco19kYqCfxYCl/KZQ8f8+dzS5JuPaSPd+QiVjgQmYtb
	 3ndWBxf00tM2qCcWt9afa6K8sbWMMTK7pY1wT7mrWMV0ejZ0C3ovQ7zThSk2JTPfIOg1Q
	 +EV3CYE2q1sEfV2b2z1bIFBZChPOjede4ZxlYpotgjxJ3sC1CkUVtTybiHdMkmCdsng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ovifpMVR;
	arc=none smtp.remote-ip=209.85.217.47
Received: from mail-vs1-f47.google.com (mail-vs1-f47.google.com [209.85.217.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61E06606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 20:04:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61E06606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ovifpMVR
Received: by mail-vs1-f47.google.com with SMTP id ada2fe7eead31-7db2037c561so3236468137.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:04:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798574678; x=1799179478; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QkYLb4ViOmYL7CTMc4VJL0bc8+KOY8C4jLLvCfrdBME=;
        b=ovifpMVRkqMvKqaUZXkl2oPUm3QYMVxF9WrwddKvAPare/H3OwHn2XJif6CMDHlfkr
         GmYaxDnSyUoVrlmoM34f/UP+8FC23CBG23nTPEhDP+/CfxhWXYKzOncUOMWa5d29DHml
         Q+hYVJGPqhO35knlZpJm0dFBaQ/epbbNsDixW27cTJCxZaAUCx7pews8/FPV61KrnmWz
         aE02oNH0ymNRKbvamYZ5L/5nITkk/LRM5VM/06SPcWun3IMhguG0BaK8BpaeG8MFcob0
         mfVMgLDUggNQ2RPHrzAhBbV5icpzt2qFF+nQttZUzoFxoTjaM+fx/pXErlDudIVnQkwn
         UP9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798574678; x=1799179478;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QkYLb4ViOmYL7CTMc4VJL0bc8+KOY8C4jLLvCfrdBME=;
        b=eD9zh66bzzIYWEhSfl5reiy5X1uifXuqxcOwR8ESAI0wZ4iVbr+oRLov5te0AsWUPo
         TMVKrLgPytN2knD1mnp/ahIRAMlOa5aKRgIijuy858pKlry9KdndLaGEEOxR57QAoS3I
         0V/0hY+z3lg/3mPbjizXdtQS+cQrDf3s922kLQX3vcMSEEUO8zTyyYEDLkOPquR+3rq8
         68i4iyBtUI7lOpX7FyQQvqcAG2irvGyliWkhaAfgLddBOjh53wwdZcgKF9WKGeA9VTkT
         /IFDUCQ8kbeG6es7XxC3E7ZzAXcCYXHXcxUPZ5bc/+Q72VOZfSgMS6KGaphyRYs+Wxc2
         4jiw==
X-Forwarded-Encrypted: i=1; AL+hErE8/jiXm8NIZZjDxIlV/r4HmPygkhsTQXrPzys+xMAG3LbD5EvULQzJkOfPZ8AR314OQuwigvCw0UDZD3s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHM7BxPVjrOLSnyRLadmQFz+7j6yO5qwdcnhUk75Zvy6fD/FKMG
	CkjhQei95j59cuYdMeCapGBSFuLuzmx1cKz8jce9eLq49owNW6JW9cIp
X-Gm-Gg: AZFdTZfGXOJbJNVNnOpKD3oiDcdOs2FZccqfrWACUtgcsx3d7NADpA9HYTs5Rf7dbuM
	ykrGnALLX/0xTtubA4nj/VpJBg89+9FHc4YtygvIf5HgOKy18ZvR8NuubGS6Xb5WC3fJT3iKhbo
	6kuID1CzOqQFpCO19PgAfi1qsVmjo8AULTZkVKT/dCvALUnvGDP0VEzNh5odu+euD86oYpkPaLn
	Q3/LvUMzQfBhSoWOx0C8fL6+/zBMqsFpzjwL69tIHXe328rMZ/bdKSU5RsXvvH9VB1Z7puEKcFK
	Lom0hq02PLnMKsL/DZk6O08cbcs0sw5rE/Y3K+WJD+37UTvocUGaKbFJMP25ZnX9jz20e7ECHGa
	I89pJDJ/e5GnbD0sia89zRnjtKxO9hd70dUAyhSd15ZZbkCo/5g76/j4IkshcUhyzjJdnutpxYn
	74KzE71gX7uwjbRgvE4qgn6r0s7fl9LyD/KRG69vcu6hTZTptP39Vb8rX9P9YwiamPfOc3jPcth
	7lLWf3TOkafK6OQurDJbs7MOaBaiUc36lNT+4VxDb/asP+Ka7QQ6+TSBgkpM25xmSEJTM787GSA
	gBs7rsifD6xeKSyqKl4Gar8sUlIqKv9w+LKKxTL0pI8Rv4GabNJJaEm4j/7C0SU5733ANzZ+y9W
	kYO6W1DIsO+2y/Wa7Tp7JKIrHvmhVaUdFviJiuC7HC0NMxZmEm0YB2X61xv/1DJMJ1HTM4/9qH4
	CT8C75GESrHUPmcSs=
X-Received: by 2002:a05:6102:578e:b0:7ce:62a0:6a14 with SMTP id ada2fe7eead31-7ddbffe04c4mr8220464137.9.1798574678229;
        Tue, 29 Dec 2026 12:04:38 -0800 (PST)
Received: from instance-20261215-222200.us-east1-c.c.amd-fftz-genesis.internal (106.30.196.104.bc.googleusercontent.com. [104.196.30.106])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd908f8bd3sm9515952137.9.2026.12.29.12.04.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:04:37 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Hang Suan Wang <hang.suan.wang@altera.com>,
	Genevieve Chan <genevieve.chan@altera.com>
Cc: Dinh Nguyen <dinguyen@kernel.org>,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH] firmware: socfpga-fcs: zeroize SDOS crypto buffers before freeing
Date: Tue, 29 Dec 2026 20:04:20 +0000
Message-ID: <20261229200420.18868-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.55.0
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

In fcs_sdos(), the temporary kernel staging buffers s_buf and d_buf hold
user-supplied plaintext and decrypted SDOS output (such as operational
keys) and are released with kvfree(), leaving sensitive data in kernel
memory. Use kvfree_sensitive() instead.

Similarly, in fcs_engine_step_locked(), the service-layer pool buffers
s_buf and d_buf are released via stratix10_svc_free_memory(), which does
not clear the buffer before returning it to the DMA/genpool allocator.
Wipe both buffers with memzero_explicit() before freeing them, and avoid
passing an ERR_PTR to stratix10_svc_free_memory() if allocation fails.

Fixes: 582960514c4d ("firmware: socfpga-fcs: add Altera SoCFPGA FCS driver with SDOS feature")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 drivers/firmware/socfpga-fcs-core.c | 16 ++++++++++------
 drivers/firmware/socfpga-fcs.c      |  4 ++--
 2 files changed, 12 insertions(+), 8 deletions(-)

diff --git a/drivers/firmware/socfpga-fcs-core.c b/drivers/firmware/socfpga-fcs-core.c
index 365cafb46..c9c83d8e8 100644
--- a/drivers/firmware/socfpga-fcs-core.c
+++ b/drivers/firmware/socfpga-fcs-core.c
@@ -8,6 +8,7 @@
 #include <linux/lockdep.h>
 #include <linux/random.h>
 #include <linux/slab.h>
+#include <linux/string.h>
 #include <linux/unaligned.h>
 #include <linux/firmware/intel/socfpga-fcs.h>
 #include <linux/firmware/intel/stratix10-svc-client.h>
@@ -345,10 +346,8 @@ static int fcs_engine_step_locked(struct socfpga_fcs_priv *priv,
 	if (params->src) {
 		s_buf = stratix10_svc_allocate_memory(priv->chan,
 						      params->src_len);
-		if (IS_ERR(s_buf)) {
-			ret = PTR_ERR(s_buf);
-			goto out;
-		}
+		if (IS_ERR(s_buf))
+			return PTR_ERR(s_buf);
 		memcpy(s_buf, params->src, params->src_len);
 		svc.src = s_buf;
 	}
@@ -357,6 +356,7 @@ static int fcs_engine_step_locked(struct socfpga_fcs_priv *priv,
 		d_buf = stratix10_svc_allocate_memory(priv->chan, out_cap);
 		if (IS_ERR(d_buf)) {
 			ret = PTR_ERR(d_buf);
+			d_buf = NULL;
 			goto out;
 		}
 		svc.dst = d_buf;
@@ -383,10 +383,14 @@ static int fcs_engine_step_locked(struct socfpga_fcs_priv *priv,
 	}
 
 out:
-	if (d_buf)
+	if (d_buf) {
+		memzero_explicit(d_buf, out_cap);
 		stratix10_svc_free_memory(priv->chan, d_buf);
-	if (s_buf)
+	}
+	if (s_buf) {
+		memzero_explicit(s_buf, params->src_len);
 		stratix10_svc_free_memory(priv->chan, s_buf);
+	}
 	return ret;
 }
 
diff --git a/drivers/firmware/socfpga-fcs.c b/drivers/firmware/socfpga-fcs.c
index c4a0c96cc..b96a52e59 100644
--- a/drivers/firmware/socfpga-fcs.c
+++ b/drivers/firmware/socfpga-fcs.c
@@ -120,9 +120,9 @@ static long fcs_sdos(struct socfpga_fcs_priv *priv, struct file *file,
 			ret = -EFAULT;
 	}
 free_dbuf:
-	kvfree(d_buf);
+	kvfree_sensitive(d_buf, output_size);
 free_sbuf:
-	kvfree(s_buf);
+	kvfree_sensitive(s_buf, u.src_size);
 
 	return ret;
 }
-- 
2.55.0

