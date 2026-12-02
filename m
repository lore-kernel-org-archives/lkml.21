Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206059;
	b=RrlUnGVsKBZslyhHlTnLznWT3aQG34DadqJyGU97VhTjDQO0I8OVcuNOUsbie8YfsxNf
	 QSVtMC8BdyzpZY3ov5Vy7K3Ns50zmwKevB8f4wGfs0+chTuTkuTeS/zwzT7rPr36Kemv5
	 fTsewcOjooCsU3DCO6T8LKy409zwwvXGfBeJlFwt9P2sKYpnKLu0SkgRKUgCVT09tH+z8
	 uv6xJEqRYNyhiL6HWP1Jki2u+qGWxXvBXkupGfXZaVZngT5Vk3JvxJgp+Yt9NeH5IsWIk
	 JYKLHr4r59cn1rl7K0C2w6ToS+crPT+zgy3MxzAJgKRC+aGsxkP0K68L1hPSi1evNtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h1zk98mqcUoAw2+sqvpYDcg3iCyW4wuZtoKEL3CGKC8=;
	b=2cZx+T+ebIZC+Xd4FBRFfLrDuXVSvMEPJlGysp8IBzctJrK9yL47asNF3XUSHLmEnpHK
	 x8eigHN0mqlktv8Rv0C6+SvpFKrFU/hA4tmiPbl04IqteKtl3b6jF0bqZwqPZFb8UYC31
	 qf+ayVIH23sV60++12NplGYHR48ZkAmBeAR1CLDC7au3V13PThHRBzclfNOtyqMDCWcBl
	 cpk4XoWjSfcRWBJesk6sMJqCiE9dc1Fel5SUegUBqN1O+odZKxmrPSJV+U8kc/HfBzHqS
	 H6byNSbwpu6FzpDDh5DAmyzjbuq0QtArb/ZORWtBtty3dx/Bi8HBDeBq/Z5ED0CenwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V2MeN3SE;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7961606A6A2
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:07:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7961606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V2MeN3SE
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a357b1c649so7244858f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:07:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206057; x=1796810857; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h1zk98mqcUoAw2+sqvpYDcg3iCyW4wuZtoKEL3CGKC8=;
        b=V2MeN3SEDtJPOP5LoTRuvJmW7oCMI1HMoObY8F6qXUUgxZ9c5mmG3svcYDfzrRhcv+
         ZhWNHMR09aNYZlyBc5I1RsV7EkpW133o+S9b74lwtQhCtTNbfxwhPOmWdmsNmqOSrJAP
         SjUDoL0ho13hHijSuHlqgg58JdblM2Bo08zBSS0NePGJ0WJ49kLLP5KKleSR/fcKp+cE
         O8LbD1XvYW9Ng/xxDMVJFjF/IjWn7mUtrN4WxzPcdxjR6vgaGbWalvwJmnEJ2FV6xiBc
         P1t5HWnrkV9D4Ir11gahdAE/89B5HSOmm97myX1POJqhhw+kFJw8/2bwJ/ShPAKiyW+w
         CwPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206057; x=1796810857;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h1zk98mqcUoAw2+sqvpYDcg3iCyW4wuZtoKEL3CGKC8=;
        b=IoNESafGI1LWuReQgNlwU1wI7Hvpto4+wrymGeqe3Q2oNJU6+PctRk9TUILievEda5
         8+3kD3PQMLN90uNl7ZIo51OrOdn9RHgmpKc5K4rtcjXqLslRCsm5If2vQA7iL8QDmbmq
         E6dBG31FrJzYRFH3ZiHJ5h4LPe/OZi02AE+szX0/FBOUUMY7g6v+Snu4vlVZpwj201R9
         5B0HOfrs3PrEoqH+zCyzX0MyyI1uXXRyuuQP9pgOCE7EGRSrHBDxh+A206mmY1EMSTrk
         3ymnI5OMTPSqeIj6EDrivTxO+jKnP7JpXn82xk7Fvvi6+vn9k5Imqyx8AEfqPdmSqznX
         qtWw==
X-Forwarded-Encrypted: i=1; AL+hErHq6Vi2WPqTa1f4oTooqBpTGtnZOfn24XNd3G+MbXqP1TjnxGj1piASVmXY8h9O1ZVUVYH89tYkpCXMwlY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8hI5DQXWnOG0Hmqg+dO5LRJUiX9hIRMNPt6lOfOQ/S/mlreFYi
	bM5SWz26F6V2PW6EqU2fnmwRB8VxxJMtzgrNfk1ddWQYkMZK9NSyK4Wl
X-Gm-Gg: AZFdTZeJXU/1kuGsS/MZhRhDExqTvDJ3G60Ne9qnNq9MW7rq4MHigbrtGRamEzb1tz3
	Wd3T/eH9I8Ot8kSiOL3WEuZLUrbl3RIa55mqkAZYtX118HYONIDQMu4KpuP+98uqiJH1N+TsSGC
	tRR184nxtHmfd3hcgwRDoUNKV2aqQleFL7GMvL9O7onxRxQfSTfNuaSTYagxr0v7/JNcHzbpPno
	IfBJvveV7b8fOMTT9NGAaC9MDED1LGbeng7/1spry4OVyCqqJ+wBx34djqGtWvfew9go1lKuOQg
	wM8YccPJ/HSFD96Moj5QFqcGOCMyW/QGANbmRDqsznpOWzwkRRqLvZjQNIQXgBHSwizqAQumQOm
	F7Ayzd3tEXpS+zTAN/jNT2n36GKrhMvFVNz7a4LdrbX2PXaLgHuCzRVWDliuqvDjlG7Hbb/tKf0
	KgG2RVcJtFamKeUeIK3Rus9yFVnA2ZYwkLA94e/WEboLwARD6eKRuO5llZuvTWlQsY9V7HEAeZD
	kZW5NAAVyIexj9uZFJGrd8UrsI8ZEK3LT9/uycmSNs02GlyTrDQbKe0wvpDujKFCg/zL3cWxvzf
	BcbV/Hlk/AwjgKCpX1A/k3swDUHxpNZUgOmWGnxPVKKeyg==
X-Received: by 2002:a05:6000:2dc5:b0:4b3:71c7:42bb with SMTP id ffacd0b85a97d-4b371c74483mr61839647f8f.19.1796206057424;
        Wed, 02 Dec 2026 02:07:37 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:36 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alexey Romanov <romanov.alexey2000@gmail.com>,
	Jose Nieto <jnieto.alaber@gmail.com>
Subject: [PATCH v15 08/35] crypto: amlogic - Drop status field from meson_flow
Date: Wed,  2 Dec 2026 11:06:47 +0100
Message-ID: <20261202100714.115460-9-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202100714.115460-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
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

From: Alexey Romanov <romanov.alexey2000@gmail.com>

This field is used only to check for timeout. But there is more
convenient way to achive the same goal.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-cipher.c | 13 +++++++++----
 drivers/crypto/amlogic/amlogic-gxl-core.c   |  1 -
 drivers/crypto/amlogic/amlogic-gxl.h        |  2 --
 3 files changed, 9 insertions(+), 7 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index f6c13d8fcb47..cd94296e4d9a 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -228,13 +228,18 @@ static int meson_cipher(struct skcipher_request *areq)
 	}
 
 	reinit_completion(&mc->chanlist[flow].complete);
-	mc->chanlist[flow].status = 0;
 	meson_dma_start(mc, flow);
-	wait_for_completion_interruptible_timeout(&mc->chanlist[flow].complete,
-						  msecs_to_jiffies(500));
-	if (mc->chanlist[flow].status == 0) {
+
+	err = wait_for_completion_interruptible_timeout(&mc->chanlist[flow].complete,
+							msecs_to_jiffies(500));
+	if (err == 0) {
 		dev_err(mc->dev, "DMA timeout for flow %d\n", flow);
 		err = -EINVAL;
+	} else if (err < 0) {
+		dev_err(mc->dev, "Waiting for DMA completion is failed (%d)\n", err);
+	} else {
+		/* No error */
+		err = 0;
 	}
 
 	dma_unmap_single(mc->dev, phykeyiv, keyivlen, DMA_TO_DEVICE);
diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index 58d56f352dd6..81d0e8731ab1 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -53,7 +53,6 @@ static irqreturn_t meson_irq_handler(int irq, void *data)
 	for (flow = 0; flow < mc->flow_cnt; flow++) {
 		if (mc->chanlist[flow].irq == irq) {
 			if (meson_dma_ready(mc, flow)) {
-				mc->chanlist[flow].status = 1;
 				complete(&mc->chanlist[flow].complete);
 				return IRQ_HANDLED;
 			}
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index e14cd5021add..cf07c5fbc5bf 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -59,7 +59,6 @@ struct meson_desc {
  * @engine:	ptr to the crypto_engine for this flow
  * @keylen:	keylen for this flow operation
  * @complete:	completion for the current task on this flow
- * @status:	set to 1 by interrupt if task is done
  * @irq:	IRQ number for amlogic-crypto
  * @t_phy:	Physical address of task
  * @tl:		pointer to the current ce_task for this flow
@@ -68,7 +67,6 @@ struct meson_desc {
 struct meson_flow {
 	struct crypto_engine *engine;
 	struct completion complete;
-	int status;
 	int irq;
 	unsigned int keylen;
 	dma_addr_t t_phy;
-- 
2.47.3

