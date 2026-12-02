Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206084;
	b=wRWfcnXRp1LHUu/RA56lieDlVaVl1I3tkhdiGot1+zRfWNm3arfgntrVxlF5Qe8qm5aC
	 AAhjA7DeTFLHJ2PRPJRnYVA/DEi+6KZ1t59oloOSCLAnb7N3l4dDoc3301WUuiz/FtuSR
	 okodvlHavPOc5+VAg8C5OVgRoy99VQR37j9zv15xh2WWf8lR3vykTVu6hxHF1GT0Pak4w
	 ExRrICsyLMeiZ9Xr1aJKL1c//SmXqM3+qPRKmPb6QyX6Lk8FIXwOqE4Yd7AVC1SdcdUBT
	 2BRQvKHT1rSupcIfi20JZiVKfHdWnsb0VS7uWCcn8WXRMi7L1fwimQfpyl3HXtOSdKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cyu2YD+0JiTqu9p5NWdi6X2hohcRvSGgQozAHaYtXMQ=;
	b=foydyA3axD0o2XnqBK8lUuobcI/4ZdRLdhaR0g3yXLdD2azklkEt0Ic0BIwMJvxtv+8T
	 Pf7zQ0IjfjNepeIZi8cIMxZqaovkBg8x93H3M7AXfNJLKcYoFQ2w1/AlYUEsycPjeF/QA
	 aaPnZLDkzQv8qi7hQ5QZe1V2n8bj4WHrSmU9LdvsuE1iZTpfrs01zGSD76M3ERMHCke+S
	 9tn9CgVtA3qp2ywjWafieDIr3lhNThN+zVQG3EpsX+7v/ccIFBV1PVoVj2ms4FYjrqYL3
	 4wJo9T0LUKehs/RtOfKmLIoHW8TXcDECKKgn0SFvD6gzjFrbo/mTOpwl9aEjM1D7gpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jUjfViBN;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D79B660A6F4F
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:08:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D79B660A6F4F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jUjfViBN
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so11774805f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:08:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206082; x=1796810882; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cyu2YD+0JiTqu9p5NWdi6X2hohcRvSGgQozAHaYtXMQ=;
        b=jUjfViBNfFD731C+T/G22HFJs1aGTC+7/kH9f+H+DG5SI/zOLR2Ez+cl+paCyf/U96
         78XOwmljHreImXNfmYf/SMVfOyoHIbyn8ixhvIUuQugu4bmQwO9gUgW7EU9jIKDoUH2N
         dlxxr/O51qTKM4HNXRqynmzGmYIANCekbfdy2siqmN0SxT45nUM5oTdw1HhpcLjqCeWa
         bohH+nAFTrufdwowTlheaslPMiYjTcCjE3EGM5qJ33zX2jdOo2j9Kzuweiz/8muLU1r2
         Nbav7692CGucv3y9cT9CYCbIRtSu4Ykmuy+7R9cypLAEWldYCy3waJ+Ll5aZhh0InhFB
         it+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206082; x=1796810882;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cyu2YD+0JiTqu9p5NWdi6X2hohcRvSGgQozAHaYtXMQ=;
        b=r1Xrh5qK74+5FWQNxnx+J8geORVxOeoTuqMiGI4yzFxp6vhKejJlIpRvv5BWuw2jSn
         5izsqZaWNeJH/Q30DCudH57Vu4oQfc5L2VCsEI6A1Kq9cuavBGRNv35X6Oi0sFRwqzPT
         7RqeKREZFKmlRJBxPBNq0m9vnDO++sm3zJqMw//7jtjkhk4nnJKrDYqV7FfWkN1oXuTi
         6TvgRuvz17DSfsND0yV4G7ATc7kY2zPmbb1/rIyJprFhnCJJtxY5VAwp1ptDIkzDMp2O
         rwKTc463bCL6YGVxOFx5WP26o23xHpVwRrmwAOxHJwWDXQ6wYIJAl7bR+Mz0sf37wSQM
         56AA==
X-Forwarded-Encrypted: i=1; AL+hErFteC2rwzGPo+EbAyuBn0ZHDgjx2gEN5piD3CGJDYESvQRjlx+qgLNO4kniRAdLdXjvsCU8lbrl7Q8cog4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+fgHKtQY4S0tdwYmxbJlDrhPTUg1mGsvQ/d1NOw8OLJFCNMQqE
	hx1YON9e3YPP7OuB8hkotppXIz9EOQNMd8tPNiol+pDxogisvwyh90F0
X-Gm-Gg: AZFdTZf4/0xfykfsijD3Yp/mZOlvov5cdosq6dwAg8bU6mZxepNB6Xn/vVLwUnhXe5I
	oL+gsgHcwONehjU5y74Ao2bEsq0pQD5trI4hkr/q0HfMbQOrGEH/l1RLAV+HDbWmk68ZWmr2Kkc
	4OhY/ArtkKIdLD84Tj5QARtx6Gja1aTomg5ZILWhK+8DDLeLxbfVzAF7unwmJSDK6Z2rpSmhZNP
	Pjq80NjCmnV4o24MTM4EeEV17AHE55yM36mfVGRltDDnvrOnEv7e5ezKDEGBd0vajIzwYFPSMRT
	lEIwYNkoLiauwVtmErfDnkXpsg1fJiijSz4UU6uYLiOjY3A+Wl5juM2/kFSJv6Y0/0d41Gijmgu
	AIqNN6KxsTvG+f/Vjmt96wmf8hjhD3ahu7Zt6mT5AIZizPTYNZ0OC+qXJ75D/CI0IuiSaPQttae
	g83MPX2YEe+GHiBRZ4KR4dtlWunXLON+uyCmaW6Q+1zl0od6bapu6OU2KXAteCDXa5LItkqJ6uz
	/0FjEiyM8NE7mnb+SZxtXY/zshOW5S1NckIDK9ovBaS9g4EBmwFwP6UAkVPP/aR0PCAqxQkJcEX
	UBiwSYz0ogZ8HsVmAlo4K14zuANxbMWKbPU0xqy0WtXb0A==
X-Received: by 2002:a05:600c:46cc:b0:4bb:69b3:2b42 with SMTP id 5b1f17b1804b1-4bb888277b3mr847408765e9.16.1796206081287;
        Wed, 02 Dec 2026 02:08:01 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:08:00 -0800 (PST)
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
	Jose Nieto <jnieto.alaber@gmail.com>
Subject: [PATCH v15 20/35] crypto: amlogic: drop unused field and stale includes
Date: Wed,  2 Dec 2026 11:06:59 +0100
Message-ID: <20261202100714.115460-21-jnieto.alaber@gmail.com>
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

Remove the unused meson_flow.keylen field, drop unused includes in the
cipher and core files, and fix stale kernel-doc field names.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-cipher.c |  3 ---
 drivers/crypto/amlogic/amlogic-gxl-core.c   |  2 --
 drivers/crypto/amlogic/amlogic-gxl.h        | 10 +++-------
 3 files changed, 3 insertions(+), 12 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index 72892fdcd55d..c11ccbaf920d 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -9,9 +9,6 @@
  */
 
 #include <linux/crypto.h>
-#include <linux/delay.h>
-#include <linux/io.h>
-#include <crypto/scatterwalk.h>
 #include <linux/scatterlist.h>
 #include <linux/dma-mapping.h>
 #include <crypto/internal/skcipher.h>
diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index 38b9645386ae..8ce3f6640753 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -19,9 +19,7 @@
 #include <linux/of.h>
 #include <linux/of_device.h>
 #include <linux/platform_device.h>
-#include <crypto/internal/skcipher.h>
 #include <crypto/internal/hash.h>
-#include <linux/dma-mapping.h>
 
 #include "amlogic-gxl.h"
 
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index 3f1ce6c05558..9c3df0d162b9 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -69,18 +69,16 @@ struct meson_desc {
 /*
  * struct meson_flow - Information used by each flow
  * @engine:	ptr to the crypto_engine for this flow
- * @keylen:	keylen for this flow operation
  * @complete:	completion for the current task on this flow
  * @irq:	IRQ number for amlogic-crypto
  * @t_phy:	Physical address of task
- * @tl:		pointer to the current ce_task for this flow
+ * @tl:		pointer to the current descriptor for this flow
  * @stat_req:	number of request done by this flow
  */
 struct meson_flow {
 	struct crypto_engine *engine;
 	struct completion complete;
 	int irq;
-	unsigned int keylen;
 	dma_addr_t t_phy;
 	struct meson_desc *tl;
 #ifdef CONFIG_CRYPTO_DEV_AMLOGIC_GXL_DEBUG
@@ -90,8 +88,8 @@ struct meson_flow {
 
 /*
  * struct meson_pdata - SoC series dependent data.
- * @reg_descs:	offset to descriptors register
- * @reg_status:	offset to status register
+ * @descs_reg:	offset to descriptors register
+ * @status_reg:	offset to status register
  * @setup_desc_cnt:	number of setup descriptor to configure.
  * @hasher_supported:	indecates whether hasher is supported.
  * @support_192bit_key:	indicates whether platform support AES 192-bit key
@@ -112,7 +110,6 @@ struct meson_pdata {
  * @flow:	flow to use in next request
  * @flow_cnt:	flow count for amlogic-crypto
  * @dbgfs_dir:	Debugfs dentry for statistic directory
- * @dbgfs_stats: Debugfs dentry for statistic counters
  */
 struct meson_dev {
 	void __iomem *base;
@@ -181,7 +178,6 @@ struct meson_hasher_req_ctx {
 
 /*
  * struct meson_hasher_tfm_ctx - context for a hasher TFM
- * @enginectx:		crypto_engine used by this TFM
  * @mc:			pointer to the private data of driver handling this TFM
  */
 struct meson_hasher_tfm_ctx {
-- 
2.47.3

