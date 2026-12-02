Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206056;
	b=AESs0ThsSAun6Lz8j4KOgMKEdmHgaZ4tv9nYqcz0euPbB5Im1y1hXSzxb+JZdQq6lUl6
	 GgZlLdSYxp9QHg0keN2R+n4fADx84zGXUAzhcz55ZBhXcZ7vfVRohLXwBMV+hXljMe/TK
	 99EwcZja4xJWDBVLYYDhrXJ6NFQ+rxIKAY6reYSCm8EM/L4CVvGWb9AkgwvoSWOzHGYT7
	 jEATPF4IlfaqUibfO2tgWVYfywMybh9rjSJQuVyojczghT6Z/+CHBP6MaLHse6lHH0qgj
	 2PK96O3y60by3/A1cK+ItcIQHGSNTVKEVszRPGJvhT8gmFmqF7tVx0z7cusroXH46DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PdOxqoS3IkgTc/YWMViumYP5wfOQ117N2SViVjkY960=;
	b=opOrM7KheeYYvR4DRfgR18qJiQjmbMTyFL8PyRwC+FzwIyqM9xkvBjo90V5kbfq7j0lF
	 sHJ3r1gr3HetLCZbaW3ot+D95fuSFJVm8ThwsjOAuIqUnMDFmsFIcOpdamKBgAaUQ9J8u
	 oYtunMzeT4GEeXb7Gv97WO0RkgJ6NF9CI2sVPVj/ZDT1wE0vyL89SogKPEyNpsQsFxcQk
	 SkrBVFh3xWnrDBvXgbN+LlU+3NMb3jSVlbIw2OCAefKvf7z/eKBYYO52A6xFo4OoGx66c
	 E5Bt1WyBfvJPa8VPTU8rZWcgWmh+slYCskvKRuJStFyjb9jDEB7ZMTnBNR2pjRb7JmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EKGbbNwQ;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF2FA606A695
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF2FA606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EKGbbNwQ
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a32576da88so7431326f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:07:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206054; x=1796810854; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PdOxqoS3IkgTc/YWMViumYP5wfOQ117N2SViVjkY960=;
        b=EKGbbNwQIyHw93EBWoj50UyvHeQ9AJ39YM6+5s6anK/3axHP89DdbU7pDg3meX13TC
         jevx0b+3eSag/M5bhwe9XhVkArYWkxRTJtmcpVAsHtr04A/0XbW0+LqqFRc58eDtB1uZ
         A7fwJ3pge2rH6GGmXtuaO6sAQrIQZk7PEkY/VbsKBHtwhS2HESUaPgxzTPyG0pYnOT/v
         HxXZubyU+7waFtdiqIle/QtW0g/Oq0esotP26c0EqfT7OZYZ+kARVKteE5Zrpx5fTZiS
         c/XKcXREXSUyxHJnJ94yBFOvQVuQtQ1CvTzIv6V0/ROXAONJympmpbjpvxSho2dEFLF3
         9Fbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206054; x=1796810854;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PdOxqoS3IkgTc/YWMViumYP5wfOQ117N2SViVjkY960=;
        b=frzH2Am/f8bHdM4NkqJC+G8/cO4+yIWeslVynbKXsv9H9bKZZ+ce8GmhNd9Ga9M0bU
         2d35PGRECmNJ7n1A+ihuNrxY6qZLWNUP0d54z8xM+CHuVX7GYQRxA1x6WZ8W+eTg/NQB
         lvJx6Qhx6ARTzWClHtu+l7uE3l0zgmG8xVa9BS3WeSW7BMHpUcWRh1c9c/3tJi6swLr/
         o+n2cX33a4t0r1nSQSZ24SiIcZla9EkP9du8wu/GlAkXIzQmLNh3hcLEzC/XPDQq63As
         j+EZMz+vck9dUPWuQXRLZ1FWrby91C1nqalke9lah3bNhadWEqUE6iLhIp4XkhiUxxih
         mOlg==
X-Forwarded-Encrypted: i=1; AL+hErEvbg9hpW+xqZTSh59WrEeN90n3bdtGX3x9lqYkmtkNG6E+3+6/esVtF/cw60X9P8aaTiiI7bHn4fhWLTc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9JRUgkESfSx1exHT0fM6u1r+8G2wKwMZMGbsmOHrHI+Is8JNvl
	TWP4PinYd8yj//CV01apg7sB5SGN4Vy4Gw8I4e+2aH3Gs0NcQLWugg1c
X-Gm-Gg: AZFdTZeWo07o/3NkY0bczGXMzp9/1lKwsb/kBG1C1ViZKyxfEfghGHsBzIXwr3ziunb
	zedonf54Va46XF9m7zq6kVRnx5lWnPQLAiVS46kajwivfI32cKQRdjpitFCGD4zLK4W6+rnDuqI
	BucnqyOK5SZAxHQ4Nz58NdBmDybpjCm/5YdG3WilWswUS+L+H/cTwR20kZRhuiSgVajH1vbEn+E
	bOuLIpByDX4uVj/YNaFYyEsiJVV4vP92cYoHQT3Mr6z888BtH8vdTVolJQJbiYqKGHY/PfGtBjg
	lJn4Uz2UH575uDAO9WQR1N46Klm6Ube5MP+3Pt9QDHzLW3bvBfhEYUDAVfrS+THZJjX7KgL/BoE
	90BUKGGT6TljkM2C8R586LqNT1pj9l6j184jGctvPlREA45Gt5Uo4EWiT9Nibvfc0lI0+Nb9bqp
	1fv01GiBdK8Y6kS6N+3/gOrVVYBfJajZ0WuB97kkbNih/RhExTyifzOSz73RfEI4cVU3rRIN0im
	zLX+nFkzArUOn8vytD/37sUDBwydDLcdQ6cNMWXSyGcetP/JivhMnyXsFqBrFHpfWf12BvnaAhW
	Jp76Mo8R52I1737EgEIC8cIy8cJb9dIkaEvGo2vw5gthJA==
X-Received: by 2002:a05:6000:616:b0:4a6:e1ed:771 with SMTP id ffacd0b85a97d-4abb5db73c9mr88423500f8f.34.1796206054207;
        Wed, 02 Dec 2026 02:07:34 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:33 -0800 (PST)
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
Subject: [PATCH v15 06/35] crypto: amlogic - Add MMIO helpers
Date: Wed,  2 Dec 2026 11:06:45 +0100
Message-ID: <20261202100714.115460-7-jnieto.alaber@gmail.com>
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

Add MMIO access helpers: meson_dma_start() and meson_dma_ready().

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-cipher.c |  2 +-
 drivers/crypto/amlogic/amlogic-gxl-core.c   | 24 ++++++++++++++++-----
 drivers/crypto/amlogic/amlogic-gxl.h        |  2 ++
 3 files changed, 22 insertions(+), 6 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index c458548f29b2..62aa82e1cb5d 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -234,7 +234,7 @@ static int meson_cipher(struct skcipher_request *areq)
 
 	reinit_completion(&mc->chanlist[flow].complete);
 	mc->chanlist[flow].status = 0;
-	writel(mc->chanlist[flow].t_phy | 2, mc->base + ((mc->pdata->descs_reg + flow) << 2));
+	meson_dma_start(mc, flow);
 	wait_for_completion_interruptible_timeout(&mc->chanlist[flow].complete,
 						  msecs_to_jiffies(500));
 	if (mc->chanlist[flow].status == 0) {
diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index 37224d75edfb..b972df44e8b5 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -22,18 +22,32 @@
 
 #include "amlogic-gxl.h"
 
+void meson_dma_start(struct meson_dev *mc, int flow)
+{
+	u32 offset = (mc->pdata->descs_reg + flow) << 2;
+
+	writel(mc->chanlist[flow].t_phy | 2, mc->base + offset);
+}
+
+static bool meson_dma_ready(struct meson_dev *mc, int flow)
+{
+	u32 offset = (mc->pdata->status_reg + flow) << 2;
+	u32 data = readl(mc->base + offset);
+
+	if (data)
+		writel_relaxed(0xF, mc->base + offset);
+
+	return data;
+}
+
 static irqreturn_t meson_irq_handler(int irq, void *data)
 {
 	struct meson_dev *mc = (struct meson_dev *)data;
 	int flow;
-	u32 p;
 
 	for (flow = 0; flow < mc->flow_cnt; flow++) {
 		if (mc->chanlist[flow].irq == irq) {
-			p = readl(mc->base + ((mc->pdata->status_reg + flow) << 2));
-			if (p) {
-				writel_relaxed(0xF, mc->base +
-					      ((mc->pdata->status_reg + flow) << 2));
+			if (meson_dma_ready(mc, flow)) {
 				mc->chanlist[flow].status = 1;
 				complete(&mc->chanlist[flow].complete);
 				return IRQ_HANDLED;
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index 5149dc6e9f60..64f2f0e63f12 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -159,6 +159,8 @@ struct meson_alg_template {
 #endif
 };
 
+void meson_dma_start(struct meson_dev *mc, int flow);
+
 int meson_aes_setkey(struct crypto_skcipher *tfm, const u8 *key,
 		     unsigned int keylen);
 int meson_cipher_init(struct crypto_tfm *tfm);
-- 
2.47.3

