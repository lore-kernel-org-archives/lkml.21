Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798533747;
	b=TjG7RcAnMl/vk1krL66nDuQRR9iDz6yCx3ROU9zCudPfISRWyGaBYXiDnSdAEbzsRHfJ
	 ZGQCQaGbn3KViGK0ajuBOrjPRDx64Se/0PWDSc/3KoFkChNieHapPmAyRantty5MimkYx
	 D/Alzt37DI3OizZFrXYH9UQtUeW6hpz5wpXJ7FlDyA8vh8XEEKv61WX0hUjZ6UVU10IRJ
	 jDCOtVz/yZ1J99uJt524e5OQFYVbt/D2D5dG45IB808Hczu62vL2bW4XndVcR0qRvGfzp
	 aqFvC2oDMMTXKgSnG9EALMpObSFGTvSZwIjQiuh8/8rKEMnng2aMNK9uKxKbHsgJ5CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798533747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ds4sKgmepsOZWazll90zAMigmkxzMl5fjksXbpN6xOY=;
	b=eOw92grQv2wCWagaRB7dIENO1MIDvdpikDl74BWfvT9FspB4VE1D+2aER55DSjHmuMX0
	 2xLbiX3l4llT6DqKPuAvVqhbllVC/R8efc/afi/WQSLz9J+9e3enDuzxUr3WRyDQFkpM1
	 NGg+YopMyquJcUK8zcJ9q6q0UWgVxv/GeJmg8KqfUFuFXjZH/ImgFgYs5krwBvo5pdfRw
	 9q1c4ccCTeK3UO6TkCTXJ1AyLD7sdUmDJ2FAeKHDMoST+WjCzC9sh3w2OfAzZyZPh5G19
	 sVRRpRmYoTnLqW//xJKnaeEDQDV+bqTaelnQ3xucOp0y5m056HbZAdmC2pEVBeHV0BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jTCYOadI;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D71B4606A697
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 08:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D71B4606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jTCYOadI
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so3780411f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 00:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798533745; x=1799138545; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ds4sKgmepsOZWazll90zAMigmkxzMl5fjksXbpN6xOY=;
        b=jTCYOadIZgyYW4GJ5WlTPu1HS8uRyCgf8fCzr1vgvFtW+f3/YI4C7S1vGSS80GpQdx
         dc//ujd6bjIFJx3ARXnjHX/3oPHUb3phfaEUwlzYz9hGYg3vvzHOeYYfMA5vBYQTLSZ9
         P6orTAJFFKkALHX6gnjVId8MaR1xs5Nb2HWjN2w3vOGcyhDJgFVjuzESYWwlkHFyH3sK
         1F950WMK+dpUS8tUF2r1Ei+wZZmmndtmwBd1LAeAeksQuYFBWCkOVVeScM3cdRDx9ImJ
         u8VqlX/B46z3BnG8zZJ60QP8qJFoOEbpA8hKHD0WlL1rawsFxi6mtmJ0aBXics06JQaV
         08kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798533745; x=1799138545;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ds4sKgmepsOZWazll90zAMigmkxzMl5fjksXbpN6xOY=;
        b=qDavxYIk5X2iezL/ht75qFHZNKA+RcKKRwAs31Sql8I1VzJRxknhfJsfCTBEX7HZJ0
         eK0y8tuycGBnE1yCIVThKfD3DMkSb8J5HuyDf1IN70NfEV2Cg2SRJAGiSMTgeusq3TpL
         GVKasnkVwi8wEfNWN6gCfAyy7f9ZtZhaxWRZPW3camA4DqMlnpZ+kUZtm09W8IJ8Ble8
         0quugO1tbBpG/WL8HpWnpPZ53008ReNsPt7Op5QlosxPBDlXAye2eoOotTiw6UM5qdgE
         bjm/RLND5ac9V4a0dg5nCNKKxzBpk1S8gz/uFR9lexLUQRVc6vmkYgjm1HLpY/w2fzaZ
         y9og==
X-Forwarded-Encrypted: i=1; AL+hErFSPzELUuHzBz2DZtq9a9VvzzCVFLPikIB3c/bJvICQSZnA6wxoxpdPmpyWNKiTH6npbGIxzSEGuMA0Bvw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHg8FNXY2JMWZPfdL5GFMIB3HEbDJZ+2dstfvy97GM3AWZlCc4E
	o48it+Tuh7Hks8+5vTBp2kljzd/1pIdehFHJJXa6kDcuRTeOS+fEnpxpVHL79X2pEN8=
X-Gm-Gg: AZFdTZfMDl37g4NTqtvqB3pyZn5eUTdDq+IAwUS8I11YWQuIV7SkwbDUyioCnNg1Om2
	jr0GyTRuuPK253ID5LuS5kUkWRkEVqBW/bQdT3i3Z+02ES2m8dmsbxR0pbqyHI/RPsmXbu+I/CT
	lce3wb/Ujq2N/wH1SyqmgDnqKRVYAOMLG1CQcOMXhq50c51SYnDrI0lES0quUaeibDNWA64R/ql
	5gDl1E6XnTJj84cLNzWZIHHxEzjPI1Skvt7J+L+S3NtCzXshet/HsEd++7mvxErzPmquyQGLoNr
	GcBdPGEm4uc0dqzDPhoNuxeaFfhN8BH2+gmz7oXEnGm0KyLVI4cOdrm8fJBzJ0ASFEmaJGVri5Z
	D1gzar0BTvYt7g7GZN3rBjLgPb/C+7hd/ukGus47E5a8HRYafpVo0+o1smUxp7IDsb1QQOc7ltT
	9tBtjmWxQAPviu5Yn6mTo/Fh3XHhnlmRFqxOwayjxZCoJ+H/CPg78c/Ym7j5jXUMyoIsBtWVg0z
	OWN9CltFt17or16XFlLdNtbQ5f2D9dmyxcDVCiGaPMbsvkP0/scJMrlD7KeYEd/HpP9QDmQ7an5
	H7r2EFCAMpwg2O9H+KN4LsAHCyQyE9Ik0xBEL/68b14RZD/Kue+R6rVuv59FO7JCIh+an5L9MEK
	ZNeThGpV79cZSMQ==
X-Received: by 2002:a05:6000:240c:b0:4ef:fae8:75cb with SMTP id ffacd0b85a97d-4f00e0e0c6bmr35157387f8f.47.1798533745278;
        Tue, 29 Dec 2026 00:42:25 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:1264:e140:4d18:9bd3:e16:ab6f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e47cc58sm39350605f8f.36.2026.12.29.00.42.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 00:42:25 -0800 (PST)
From: Jean-Michel Hautbois <jmhautbois@baylibre.com>
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	Iuliana Prodan <iuliana.prodan@nxp.com>,
	Chenghai Huang <huangchenghai2@huawei.com>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jean-Michel Hautbois <jmhautbois@baylibre.com>
Subject: [PATCH v2 3/3] crypto: engine - do not wake the pump only to go idle
Date: Tue, 29 Dec 2026 09:42:26 +0100
Message-ID: <20261229084222.252318-8-jmhautbois@baylibre.com>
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

Without retry support, crypto_finalize_request() always wakes the pump,
even when the queue is empty and all it has to do is clear busy.

Release cur_req and clear busy after the completion, and wake the pump
only if a request is waiting.

On an Amlogic S905X with amlogic-gxl finalizing from BH work, 512-byte
cbc(aes) requests take 20.9 us of CPU instead of 27.3 us.

Signed-off-by: Jean-Michel Hautbois <jmhautbois@baylibre.com>
---
 crypto/crypto_engine.c | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/crypto/crypto_engine.c b/crypto/crypto_engine.c
index c644e20ef04c..706eb884e8b9 100644
--- a/crypto/crypto_engine.c
+++ b/crypto/crypto_engine.c
@@ -37,25 +37,27 @@ struct crypto_engine_alg {
 static void crypto_finalize_request(struct crypto_engine *engine,
 				    struct crypto_async_request *req, int err)
 {
+	bool wake = engine->retry_support;
 	unsigned long flags;
 
-	/*
-	 * If hardware cannot enqueue more requests
-	 * and retry mechanism is not supported
-	 * make sure we are completing the current request
-	 */
+	lockdep_assert_in_softirq();
+	crypto_request_complete(req, err);
+
 	if (!engine->retry_support) {
 		spin_lock_irqsave(&engine->queue_lock, flags);
+		/* The completion may have freed req, only compare the pointer */
 		if (engine->cur_req == req) {
 			engine->cur_req = NULL;
+			/* Nothing queued: go idle here, do not wake the pump for it */
+			wake = crypto_queue_len(&engine->queue);
+			if (!wake)
+				engine->busy = false;
 		}
 		spin_unlock_irqrestore(&engine->queue_lock, flags);
 	}
 
-	lockdep_assert_in_softirq();
-	crypto_request_complete(req, err);
-
-	kthread_queue_work(engine->kworker, &engine->pump_requests);
+	if (wake)
+		kthread_queue_work(engine->kworker, &engine->pump_requests);
 }
 
 /**
-- 
2.47.3

