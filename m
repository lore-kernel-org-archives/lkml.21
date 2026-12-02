Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206050;
	b=nJ/kbSydYSlUJErr0tiX6aXl1MSSI2aDZSvIpfO+fg8agwPlJH3JzdU/qdt0KIly5Ljj
	 fa6tgvd8ayZjyEGemmEBremGHfRWDXfK0oTXzShP1+jNfWPBpd5CmDoFeUvIXP4Z7JVZx
	 cCaqe7HTdimPmPnob+LEuCQsef4O+QPL6biM68kVTsSlm1mOsWPtF5xMvo0jOuxnnruRO
	 C2SQpnTBnRePCAgAjjLzsUPrQaqCDFcHdNb7S/I/JXntKFK8LcxAJEJH/ZjpSMbNcwIaz
	 Ybz+3XAi/df9KBQTcnjx27NyKbS2PjDPny9TMII9S26Rsvb5pmBUE5DLN1V+dI1NTsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jPPAajmqunuqJrJCp2dQPNwx+ow82bPxtRzuPfXlm0o=;
	b=zCqIn5vv3Cx9QumNJeabe+diu2+G//aXIWNARBc87lrYGw/9lnT9dugx78CzZyj6X8ew
	 KWLOF3OQBcXXcnDnSJgQSD8L1OgjspodR9N9+YGwNc8HPU0sRfulevdfEsF8D2QwdFGaB
	 xNjdlpPq+WCJwyK//A1aDItA0LaXq6Hwg5L7InyT0AlyxnhSQpsKb+K4+n5ZLvCPJ3R0D
	 VCMA7T6gO/7otrahWdF06aGwEqInbe7bvabSNPYAJhIZ2mzMzzHvc0w73aH6n+Lk6HruQ
	 CewltX+n9e2/U08h9jsg8I446Fdtp3BdnhamH2OXIKoek76IhEZSulFkmwyG/9a6iiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wyR3bNii;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02449606A684
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:07:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02449606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wyR3bNii
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a358881793so6831066f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:07:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206048; x=1796810848; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jPPAajmqunuqJrJCp2dQPNwx+ow82bPxtRzuPfXlm0o=;
        b=wyR3bNiiSydvzmhBb0FkWkac76wCLZipbHRGu+NJ0ElHImHCidMc+c57VU2aAM8bcv
         PVX7OAJSkEd6pygiMt1bp6qHruXFxzEFh/iZguAecE/QaAKCLiL5u49u01FbvO3nhEkK
         918MYIiabPOf0n9HTQ4um8HxBzo0J0ieTbGKEzn7rE5OHkrRTChgIOBpU0PTf9MKSemi
         G9+AxtXioj+iNypvjEM9BdviabPGhsoiSDX1N900bjulctxcQMp+MF1wA2vdXZXrhGQX
         TmyatCvd5dQ0GIBG/UYi6lHHZsgBBBW9lOc/bpeUrazxkehTIFEYeCpsueQxTM5Mv8lU
         A55Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206048; x=1796810848;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jPPAajmqunuqJrJCp2dQPNwx+ow82bPxtRzuPfXlm0o=;
        b=uB9gdnXU7AHQlrI8JwaeoH0vd/I+c8Tugb+GGuwvNZWUN1RvhTN8xffRIxscm+QwsD
         gnVAFP3btfmkIxe+5pgEghCu1dls2mpKZScTNZJeS6upyQIbgAfWfO7w3M0xcm8GnT37
         Dlj2DkSUxYREFTtA7GoAcfx4MaB8LMgr4GevSaPYsB8vwcM1xGPNNDi+mzWPl07P0era
         U1p4Mo6WKW8eVQcIDybS/tCiFZIDI4bwTCIYgfKqcih5pYrF+SPPTVLc/PFzpQ/EFJVr
         zUZCiT705LlQGnLPbKfPw9r8lhKQRwc9LraV4RfsnlbjSHtlGzG4pnsXR/NWk062i2TD
         qzYA==
X-Forwarded-Encrypted: i=1; AL+hErHNQzt/Wu88Oa2LGS/gUPuwyv2tf7I0BXCYTmIgMNpKoithsvplnY8dI9tfG50V25uiobekgbp3eshUeTQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZPhdzdUFMJlXfNOmQaxp7+NZtFoCK+q3WSbRgK8pY3wQfYH0g
	KT03ndWtZksaVibDNosmz7789HvvGMVly9EB1B8AInkF4ZaLPdL3r9G0
X-Gm-Gg: AZFdTZflvrt93Kfi+bknI4GfQVuZNohMZB29feeyb3nyooHbNfIgvT04Xe5Wr51NJ+2
	E09OX3KVkrJtE+uUlAtWQdECzgLe1FkW74Vuz6gYyOo1I7Dm9CW86onDoUeu/2Q/F5nOdBzoql8
	zEutS0M0LmkAoYSv+2U3da9YC1i3lUXF2q1gQNC7qB8vIeyq4OcnD12/3+i/pe+CLt8Oh2kefSu
	TfKXk4zVE6/fPQN4ktfJEEweMVrEB84T31OH9rI53bXN9xWhuqRhD4dVS+EVDrVH+zzKEeqUw3d
	NWXCBgiLxUrOIaTJxaISYFlbM10yKzJUdLU3sP9GH921KtYFzHrtFGGWt9Hvo3t6PHldhvHSR0D
	W/HLXtGv9VMmemTncQCS3TlGSxfkeJANL7UgCPjdRTWTOx5u3smGHz3HepcKWoIIyIaHoQwLtWl
	MGucHDXm+ghhtAsX3MA2zjMgsRGjJiaPXPFO9ioeskNEYhM0c2QkibiHO7QzHSKjKztslZBJSES
	vyUvUiCwl1xazntdIZbOmM9r6Td8m+UOb0Ii13+y38tRp2EaD9z/zPLjIWKGLA0EbVMW3lZu7ui
	5fOTSg716EdK65KPT/DaANVX8GZ20/aSDBW+pFR5vj4VOQ==
X-Received: by 2002:a05:6000:26ca:b0:491:36b3:22c with SMTP id ffacd0b85a97d-4abad6a1762mr69987317f8f.1.1796206048236;
        Wed, 02 Dec 2026 02:07:28 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:27 -0800 (PST)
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
Subject: [PATCH v15 03/35] crypto: amlogic - Don't hardcode IRQ count
Date: Wed,  2 Dec 2026 11:06:42 +0100
Message-ID: <20261202100714.115460-4-jnieto.alaber@gmail.com>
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

IRQ count is no longer hardcoded, and make it part of
struct meson_flow. We need this for extend driver support for
other Amlogic SoC's.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-cipher.c |  2 +-
 drivers/crypto/amlogic/amlogic-gxl-core.c   | 48 +++++++++++----------
 drivers/crypto/amlogic/amlogic-gxl.h        |  8 ++--
 3 files changed, 31 insertions(+), 27 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index d78815b0547d..bcaed2f413d3 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -19,7 +19,7 @@
 
 static int get_engine_number(struct meson_dev *mc)
 {
-	return atomic_inc_return(&mc->flow) % MAXFLOW;
+	return atomic_inc_return(&mc->flow) % mc->flow_cnt;
 }
 
 static bool meson_cipher_need_fallback(struct skcipher_request *areq)
diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index 48dbdf452034..b6933be39a37 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -28,8 +28,8 @@ static irqreturn_t meson_irq_handler(int irq, void *data)
 	int flow;
 	u32 p;
 
-	for (flow = 0; flow < MAXFLOW; flow++) {
-		if (mc->irqs[flow] == irq) {
+	for (flow = 0; flow < mc->flow_cnt; flow++) {
+		if (mc->chanlist[flow].irq == irq) {
 			p = readl(mc->base + ((0x04 + flow) << 2));
 			if (p) {
 				writel_relaxed(0xF, mc->base + ((0x4 + flow) << 2));
@@ -111,7 +111,7 @@ static int meson_debugfs_show(struct seq_file *seq, void *v)
 	struct meson_dev *mc __maybe_unused = seq->private;
 	int i;
 
-	for (i = 0; i < MAXFLOW; i++)
+	for (i = 0; i < mc->flow_cnt; i++)
 		seq_printf(seq, "Channel %d: nreq %lu\n", i,
 #ifdef CONFIG_CRYPTO_DEV_AMLOGIC_GXL_DEBUG
 			   mc->chanlist[i].stat_req);
@@ -154,13 +154,31 @@ static void meson_free_chanlist(struct meson_dev *mc, int i)
  */
 static int meson_allocate_chanlist(struct meson_dev *mc)
 {
+	struct platform_device *pdev = to_platform_device(mc->dev);
 	int i, err;
 
-	mc->chanlist = devm_kzalloc_objs(mc->dev, struct meson_flow, MAXFLOW);
+	mc->flow_cnt = platform_irq_count(pdev);
+	if (mc->flow_cnt <= 0) {
+		dev_err(mc->dev, "No IRQs defined\n");
+		return -ENODEV;
+	}
+
+	mc->chanlist = devm_kzalloc_objs(mc->dev, struct meson_flow, mc->flow_cnt);
 	if (!mc->chanlist)
 		return -ENOMEM;
 
-	for (i = 0; i < MAXFLOW; i++) {
+	for (i = 0; i < mc->flow_cnt; i++) {
+		mc->chanlist[i].irq = platform_get_irq(pdev, i);
+		if (mc->chanlist[i].irq < 0)
+			return mc->chanlist[i].irq;
+
+		err = devm_request_irq(mc->dev, mc->chanlist[i].irq,
+				       meson_irq_handler, 0, "aml-crypto", mc);
+		if (err < 0) {
+			dev_err(mc->dev, "Cannot request IRQ for flow %d\n", i);
+			return err;
+		}
+
 		init_completion(&mc->chanlist[i].complete);
 
 		mc->chanlist[i].engine = crypto_engine_alloc_init(mc->dev, true);
@@ -230,7 +248,7 @@ static void meson_unregister_algs(struct meson_dev *mc)
 static int meson_crypto_probe(struct platform_device *pdev)
 {
 	struct meson_dev *mc;
-	int err, i;
+	int err;
 
 	mc = devm_kzalloc_obj(&pdev->dev, *mc);
 	if (!mc)
@@ -254,19 +272,6 @@ static int meson_crypto_probe(struct platform_device *pdev)
 	if (err)
 		return err;
 
-	for (i = 0; i < MAXFLOW; i++) {
-		mc->irqs[i] = platform_get_irq(pdev, i);
-		if (mc->irqs[i] < 0) {
-			err = mc->irqs[i];
-			goto error_chanlist;
-		}
-
-		err = devm_request_irq(&pdev->dev, mc->irqs[i], meson_irq_handler, 0,
-				       "gxl-crypto", mc);
-		if (err < 0)
-			goto error_chanlist;
-	}
-
 	err = meson_register_algs(mc);
 	if (err)
 		goto error_alg;
@@ -285,8 +290,7 @@ static int meson_crypto_probe(struct platform_device *pdev)
 	return 0;
 error_alg:
 	meson_unregister_algs(mc);
-error_chanlist:
-	meson_free_chanlist(mc, MAXFLOW - 1);
+	meson_free_chanlist(mc, mc->flow_cnt - 1);
 	return err;
 }
 
@@ -300,7 +304,7 @@ static void meson_crypto_remove(struct platform_device *pdev)
 
 	meson_unregister_algs(mc);
 
-	meson_free_chanlist(mc, MAXFLOW - 1);
+	meson_free_chanlist(mc, mc->flow_cnt - 1);
 }
 
 static const struct of_device_id meson_crypto_of_match_table[] = {
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index d68094ffb70a..9f1ef87333ae 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -22,8 +22,6 @@
 #define MESON_OPMODE_ECB 0
 #define MESON_OPMODE_CBC 1
 
-#define MAXFLOW 2
-
 #define MAXDESC 64
 
 #define DESC_LAST BIT(18)
@@ -62,6 +60,7 @@ struct meson_desc {
  * @keylen:	keylen for this flow operation
  * @complete:	completion for the current task on this flow
  * @status:	set to 1 by interrupt if task is done
+ * @irq:	IRQ number for amlogic-crypto
  * @t_phy:	Physical address of task
  * @tl:		pointer to the current ce_task for this flow
  * @stat_req:	number of request done by this flow
@@ -70,6 +69,7 @@ struct meson_flow {
 	struct crypto_engine *engine;
 	struct completion complete;
 	int status;
+	int irq;
 	unsigned int keylen;
 	dma_addr_t t_phy;
 	struct meson_desc *tl;
@@ -85,7 +85,7 @@ struct meson_flow {
  * @dev:	the platform device
  * @chanlist:	array of all flow
  * @flow:	flow to use in next request
- * @irqs:	IRQ numbers for amlogic-crypto
+ * @flow_cnt:	flow count for amlogic-crypto
  * @dbgfs_dir:	Debugfs dentry for statistic directory
  * @dbgfs_stats: Debugfs dentry for statistic counters
  */
@@ -95,7 +95,7 @@ struct meson_dev {
 	struct device *dev;
 	struct meson_flow *chanlist;
 	atomic_t flow;
-	int irqs[MAXFLOW];
+	int flow_cnt;
 #ifdef CONFIG_CRYPTO_DEV_AMLOGIC_GXL_DEBUG
 	struct dentry *dbgfs_dir;
 #endif
-- 
2.47.3

