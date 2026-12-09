Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835288;
	b=vC5zXu8E8LqQwYAOZFNGhv3JbC8bCbZdAUYNsHNpwT+MMPLV/hxIfmHgDnjNNdrniNnJ
	 ixEA8f8/PLppE4VqaZCqjh+u5z0T99XDO3PUqW9EFCeV7d7QdAeyMiTtiyW/DhH5C9EFD
	 AzaW4JX3z34O5c/DuZRNfMhN+3NWCjUUpTJd8tzsl7kJvZpXU1+7HwE6zMMFsWOP7lYD5
	 FTVlTHHb9iyUGTMj9RrAHW33VjNjncd9R4vSA1ZEzm7btDzV4JYw7krOYDvBiZyEaP5VY
	 MIaJVZhNwNJBstPPVORhlHJRb/8OO7znn9N0RyV8xHSenGS1Qo9qRfntTwGVCf21fJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sjjC6O11Qh228R8w8qT6w8s3MVTMThoFYwyr92TAaHw=;
	b=BL4nMOHMPR7pp/ZDQehm+pVGCJaXv5zvaI5yNx9pPeeM+gRi5nC9LG8u2LzqLLfpPRRI
	 tqgfDcqFDVHoZ1wQ9iCF4uYUAakQE3qIp+UtL0GrYdvontShRVVmvKQtV8vIMPCEMUi3h
	 Z5+ICPPjji4xcq1ppp2TxHlu5uuXvGQxaTdYypAtWr25VdGJ1dCJXWmol7d4C1WltOFhQ
	 dk7iL5f51vkGzPynSuII65meuvvBuo+BTgHtFEpgywHm2CLHVjBuYqNOQ/HMUE3JUyRvZ
	 cSZ/YxpEKD9SWeZoCXxHYP5EqXTplVZIa6E9eOv5uudtdzi3R7fZAghjiYYvL0pmH7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=TCD4K2ai;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE644606A33C
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:54:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE644606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=TCD4K2ai
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so11144755e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:54:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796835286; x=1797440086; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sjjC6O11Qh228R8w8qT6w8s3MVTMThoFYwyr92TAaHw=;
        b=TCD4K2aisTx9LGHhXnA2PEhrr4P2rCf6E52CxVe9Fb+idKuyziAcYQmSU7EX89h/sN
         j4g3l3uXKRGZ1hrpF1h6t5fgNxRGX7BF0Uf1GlwH//VO+ox2tZhl8gEO7AvUxNwIFp4j
         SOnY12pt8NRhA/LZSdnk6q+iBDdkYuAk4fYCTCOtVeXQBWgA7LiM1RKVFOrEtouQs/3V
         iC64iw4InanmbmGlqe/Z4WC40lC+d7bUMqVCTJrIPJ7gihHT3cwYXSPrJPT8UsHSUwqt
         OHa7iWq3ZGjmwO6GghCxTX/OI9K1obtyf4SPlRDM6xNv011AcUsrFym9uTt8hRXWxE/7
         U3YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835286; x=1797440086;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sjjC6O11Qh228R8w8qT6w8s3MVTMThoFYwyr92TAaHw=;
        b=Cl/GXlQ4LSsqz/VL4dOH9dOt4DHBJttNAl43QD7hUHYke1LuS8p9ZGqjS6MA6qUlHR
         s9oe75ecr01+UAuuukWmy/6nv3lf88TxIWAlAsGAuyfEm7fFdjH3++a1rMygrpILobT0
         mxefsUoVcGELnaXzpoNjzkW0PyJ+cCHXZNbn9kDhLRlzGH8ZKG/+0qXQFmakq9D30Ncw
         Rsml7jfO5dFCRw0kiE+MQSqZbfsRokAcQf5IcgmIFHgweolIlhMlr9lFse3d309dI+u9
         rooU4iAMeHtl+UbWiwToTOnsbrK3Jaj/tVs6EGf/5gieQKbh+B6dxG1P4x8CkWh34OfA
         1oSw==
X-Forwarded-Encrypted: i=1; AL+hErEQ66IZHXnXU9quQZPaIJf8/U7uehSYbyTGaKh68h/VPjYETHUKXPyRyzZG3JfEPRjW85lD589AC2aJlS0=@vger.kernel.org
X-Gm-Message-State: APuU4Z97IdKThWmvNAzBg3u3kvfryiQgJG81EGVMMCP72wSNmY4iYHp4
	Qpe8fFzYbQZvb3M8OzlItqmBm5Afr3Q5JUv3Q0t5xpfF6LYEeZAGECKQIv6MoT2NW5M=
X-Gm-Gg: AZFdTZc8duqYXWSi4s6OOFYtUjFvLA/vdAXSo11g5eeXUeoJbV9ZMRBz6CyFB2qSORh
	HQBl99c8FpVBVCJHjQeCC0cX6HDCd93d+fDz2zfl4YBiZ2XFP6GtUAiSYIwei/q+dq3SIODjBFM
	kaF/GKXbrC67DLJQ9Cj31Fch8Im3eMreUkymfz+z4PeYtJAmjETSNdJrK2WSJSXhi0hQI5sZtot
	CG1OfdI0YWKR7IYjCYwZHpyUVBYis/Udyi1dRT+Duzh8kS+E7s8JoebyO03t7kxBF16LaqofZs0
	yuDPu/MOoV1Ei+vm0usnys1I+sTVoWLV6W+XsxQC5997vm68jLsAlzAuborx7J2w7vyF5CNg81T
	QwMu5zLpcM50PMc7QQmmsjhU2YQOq/66a1mHlNU89RPljPkF2F7pn8B9uu2um0yaOJ4RSPkN3Av
	zvInXLJjHABZ+1QzEn1wXoPssF/z7MHa9c1ON6GsxY2TvjnYbUnb518sbzTSR6WFffs/jka6JeL
	a4gtLUiSMzYEKO2ypsalsMjrKtoVSc5+OEtbDUDS3kwr17EBrrRWe17tVElIVgnbyq0IColIFve
	iSY3WRctsGOW4BtDx747sgbvZ/MP2SK2jxPPM2neRHIRrGE=
X-Received: by 2002:a05:600c:670e:b0:4bb:d8fc:22f9 with SMTP id 5b1f17b1804b1-4bc0ed3a659mr58939755e9.8.1796835286364;
        Wed, 09 Dec 2026 08:54:46 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:1264:e140:4d18:9bd3:e16:ab6f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca73ffsm7326509f8f.7.2026.12.09.08.54.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:54:46 -0800 (PST)
From: Jean-Michel Hautbois <jmhautbois@baylibre.com>
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	Iuliana Prodan <iuliana.prodan@nxp.com>,
	Chenghai Huang <huangchenghai2@huawei.com>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jean-Michel Hautbois <jmhautbois@baylibre.com>
Subject: [PATCH 2/2] crypto: engine - do not wake the pump only to go idle
Date: Wed,  9 Dec 2026 17:54:47 +0100
Message-ID: <20261209165444.627291-6-jmhautbois@baylibre.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209165444.627291-4-jmhautbois@baylibre.com>
References: <20261209165444.627291-4-jmhautbois@baylibre.com>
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

Without retry support, crypto_finalize_request() always queues the pump
work. With nothing queued, the pump then wakes up only to find the
queue empty and clear busy, a teardown with no other purpose since
commit 5eb32430df78 ("crypto: engine - remove
{prepare,unprepare}_crypt_hardware callbacks").

Clear busy in finalize instead, after the completion, when no request
is queued or in flight. A request submitted from the completion
callback still gets the pump, and crypto_engine_stop() still waits for
the completion to return.

Only an engine without retry support knows that nothing is in flight,
through cur_req. With retry support several requests may be in the
hardware, so finalize keeps waking the pump there, as before.

On an Amlogic S905X with amlogic-gxl finalizing from BH work, 512-byte
cbc(aes) requests take 20.8 us of CPU each instead of 27.5 us, at the
same latency.

Signed-off-by: Jean-Michel Hautbois <jmhautbois@baylibre.com>
---
 crypto/crypto_engine.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/crypto/crypto_engine.c b/crypto/crypto_engine.c
index c644e20ef04c..6b439c3e7c91 100644
--- a/crypto/crypto_engine.c
+++ b/crypto/crypto_engine.c
@@ -38,6 +38,7 @@ static void crypto_finalize_request(struct crypto_engine *engine,
 				    struct crypto_async_request *req, int err)
 {
 	unsigned long flags;
+	bool idle = false;
 
 	/*
 	 * If hardware cannot enqueue more requests
@@ -55,7 +56,17 @@ static void crypto_finalize_request(struct crypto_engine *engine,
 	lockdep_assert_in_softirq();
 	crypto_request_complete(req, err);
 
-	kthread_queue_work(engine->kworker, &engine->pump_requests);
+	if (!engine->retry_support) {
+		spin_lock_irqsave(&engine->queue_lock, flags);
+		/* Nothing to start: go idle here instead of waking the pump for it */
+		idle = !engine->cur_req && !crypto_queue_len(&engine->queue);
+		if (idle)
+			engine->busy = false;
+		spin_unlock_irqrestore(&engine->queue_lock, flags);
+	}
+
+	if (!idle)
+		kthread_queue_work(engine->kworker, &engine->pump_requests);
 }
 
 /**
-- 
2.47.3

