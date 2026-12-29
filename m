Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798533746;
	b=ShT3bbBxx9x/tuFnZ6u6orE6hFZp0FzXuZzkowkTpNHcPHTqagBIisPeOmXrn/ZF+vtn
	 jZAPh/jIPY0K1oZoKekRRkNzVn7ZaNf25R2AVavZtV2zQoqmlFaLr6KSryEL+dz8MDuQW
	 IFApfHxb6sebAy7iPK+C4Z++xDeARPGBUPYI+z66BDBkv/wzqZnyl5M+ynnT3t8N+goES
	 MuTy9/PCJzZu3kXGvzz7I5hHC0KSFfptjX9XMuMVRMvz9Oc95U6oVgKpq4K9GWQNmCl6r
	 OwpMhrDFmlrc9zUEtTA00NfVLiOTOd/cwfuj35tG+yDuM5RU/IskcrXK8t+Qpk6zXTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798533746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eZmfTsPmeTLz5rJjKcx6CFW9LQB/2hAqhXA0nQuzLgQ=;
	b=PXj74S6TN1ciCMIreodbStpmjLRWGbjO0lQ5Qp3puRrSLiUGKDnGV+Jqvr0lR2YfAhF3
	 JmS2SfbZEH6oF0rn+96KNWgQdCKQUW7w9T12jgVU+FykYOUBxfeiWUyfDWPLL4QyXSqig
	 N7I82ByHriEM6EAuqEGIK8ZwXOXhM56PFjCEZoyCQ9IwnAUz3LqlcDULMXX9sp133rc8t
	 dDhzR0uhQiL3QH9sb/S1ABLbRmc8jqmQHKfC7LgqfyuiMWPaiCoQqtNxySvSOXhMzl4Qa
	 w4ooB6RzjkyI/QUpk2nJk3egpYFJzcYqeRzLXCr09MwLwxomw7dGdiBS/U2F4fag4eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HEDSAaJZ;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F357B606A683
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 08:42:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F357B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HEDSAaJZ
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f16f23042fso692152f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 00:42:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798533744; x=1799138544; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eZmfTsPmeTLz5rJjKcx6CFW9LQB/2hAqhXA0nQuzLgQ=;
        b=HEDSAaJZBhEY0/AlS3WO9oTwQbg98DKJtZfCUhoHaieAFnWUSz+dd4vv1Q6BKYqWMB
         3otzWEM8XO6YXWQj0/dg45RSIj/QWpYqWEaUFT9Buiq+4rv3T7PcETK8Xyi+GP7m9BuE
         nN/4p2OJyEN91d7ZOZlDI4znRuN5uineWa/7pNxA0HdewluhV/3TCMbANmpmctpoHlTl
         kToOwTo9ioG6KO5aPfo2hs8c5GQOIiUbjn2YdEAXvMJg3H/L1mRguEe0ajxj5Q3o8qLy
         wc+pWGdg6lpxY+Jj1NI2tyNXKijIVtZ9gDtFdqpyl22MiyzgL8hKLyCBWHz8UKUDKs6B
         w/0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798533744; x=1799138544;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eZmfTsPmeTLz5rJjKcx6CFW9LQB/2hAqhXA0nQuzLgQ=;
        b=NfZZmfeYB8B/LoKcGfa6Dv8uKikM34KuB4BdBwICc9BS6APKSU+YL9DgYpzjKu/IjV
         Daa5oZBNU3X6Rs9U9kAyjeUaHWdKYqtjO+QDFR77NMuTdEQKR9oJkVXtSCvsR1mQM2o8
         fMlaBzlwDppvPW4RbNYKOeOLUCTGMcOzoKynDpBKnps6afda65H2onUAR3vwbuJK+H8V
         eXZBenuA4xv1YsxTw1r+WrvscrK+1YdynC2rwcBDozU+BTO38Umzt9nPST5ZkEkyZuq5
         s3ZYjmX4d3UxLAWBaVcMatgGNxmvt1d2gjy2Qm0Cp+COVAROfSdRB4PmRlYWaJLpZFT7
         Xq4g==
X-Forwarded-Encrypted: i=1; AL+hErFVMBVaY18wFqbt1Ey4cyrL7A17i8VrR6PGOSCpHpDKkBUU7vY6BuYPMPQ6SfieVsaEDKiGHXzfnnNODts=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3nEw1oyVtpwb3barANAh3sUVE1TmQuQOtgj1/Il9Ay7cq4iMR
	1HhsvFgWfZUD8gfWYlnM6eVYchnj+CJkz6jCyn8QhEmZC6yE6H2IWbVj1TzkfGX4oPQr77b3Xyw
	AM4C5ifQ=
X-Gm-Gg: AZFdTZfPgHNtYWdJ0ZNETZYz+uZmP9xo2fBZIf1AVWu2nYffZcZgaRB9T5oNlMvM+Ze
	5kq0UI1+QZ3sUNZ4LW7tztqV6Qk5GraUDxOokao1Qg/ttxH3njQSYG797NgrQ+wCoY7V3/BANtJ
	GtFjlJMd4Vdl1KRUKMo4hyVtunzWrgcvDai0mzOdRgh+IlTH8p56xPg9XN/aoHWGV3eTM4aDRyO
	Ne+GI+DmnvFRWDJkTCbzsN9M8ZSzzpTsoz/XWCiJDsuZfa5mvjAgYL6mbOSZvWe2Sltsyygnz4V
	+B/2c68MdUJomnZdJ/VViRn0SAfiPRedJn3ivXMR/ALBIJa0hkftzR4Ekq22YKm68YfeZ0YI/AP
	0D9S2V71UCBJ/x4O2uGqhEg53vfq6YfBK7RIoIp4POffYMkdNEAmIV3IoxnIv4iIJdhSUrqO6kE
	OtW0RGg7Veg14p5e1VjKvVUMnsB4rez7peSdYL72hRxzTlkqwasAoiEb7bY+8xLs5fRGdcx3+4/
	byDEvTYFijUTmmDVPQOIgZy3pOMW9ITloSAMY8twKG2LQFGoR6Fb0bI5wpwaLFHjIOMRBrAJoJi
	ra83fGHf2/gZLiyEMRqDMr5n6rDlBw0r0y3VE4TH9Ndrt2qlgzGaLsC8GsqOls1OaytmPA==
X-Received: by 2002:a05:6000:26c6:b0:4f1:5b2b:5a33 with SMTP id ffacd0b85a97d-4f15b2b5e73mr17879798f8f.6.1798533744426;
        Tue, 29 Dec 2026 00:42:24 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:1264:e140:4d18:9bd3:e16:ab6f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e47cc58sm39350605f8f.36.2026.12.29.00.42.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 00:42:24 -0800 (PST)
From: Jean-Michel Hautbois <jmhautbois@baylibre.com>
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	Iuliana Prodan <iuliana.prodan@nxp.com>,
	Chenghai Huang <huangchenghai2@huawei.com>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jean-Michel Hautbois <jmhautbois@baylibre.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/3] crypto: omap-sham - resume the device before preparing the request
Date: Tue, 29 Dec 2026 09:42:24 +0100
Message-ID: <20261229084222.252318-6-jmhautbois@baylibre.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261229084222.252318-5-jmhautbois@baylibre.com>
References: <20261229084222.252318-5-jmhautbois@baylibre.com>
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

If the runtime resume fails, the request never goes through
omap_sham_finish_req(): what omap_sham_prepare_request() allocated is
leaked, and the flags left in dd->flags can make a later request free
memory it does not own.

Resume the device first, so that nothing is allocated if it fails.

crypto_engine stops after such a failure today, which hides the bug.
Reproduced on a BeagleBoard-X15 with crypto_engine fixed.

Fixes: 133c3d434d91 ("crypto: omap-sham - convert to use crypto engine")
Cc: stable@vger.kernel.org
Signed-off-by: Jean-Michel Hautbois <jmhautbois@baylibre.com>
---
 drivers/crypto/omap-sham.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/crypto/omap-sham.c b/drivers/crypto/omap-sham.c
index ef9fd1fcef22..235ad40aaac8 100644
--- a/drivers/crypto/omap-sham.c
+++ b/drivers/crypto/omap-sham.c
@@ -1066,16 +1066,18 @@ static int omap_sham_hash_one_req(struct crypto_engine *engine, void *areq)
 	dev_dbg(dd->dev, "hash-one: op: %u, total: %u, digcnt: %zd, final: %d",
 		ctx->op, ctx->total, ctx->digcnt, final);
 
-	err = omap_sham_prepare_request(engine, areq);
-	if (err)
-		return err;
-
 	err = pm_runtime_resume_and_get(dd->dev);
 	if (err < 0) {
 		dev_err(dd->dev, "failed to get sync: %d\n", err);
 		return err;
 	}
 
+	err = omap_sham_prepare_request(engine, areq);
+	if (err) {
+		pm_runtime_put_autosuspend(dd->dev);
+		return err;
+	}
+
 	dd->err = 0;
 	dd->req = req;
 
-- 
2.47.3

