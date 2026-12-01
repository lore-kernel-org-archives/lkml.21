Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114393;
	b=wBgSHYE6c8e9AQeOdeFaVf5yRxlix3+EWIDUR+Gv0Sp8KAv0/ZtaW70UK1QyDgArJEOn
	 jhbOm9NExidCEoEyWGqVV/g8pXkU8t4z5KGGs9uMKktFVI6OC7YBvs89/neU3rLFc7tiL
	 +UiYkMf4ciMmAMqtLHcP71Me7BN5D7f8QMSSQ9iYahegtIA76LCKVAQntbNLpj1M5S6a/
	 85Thcu6cIuBy0MFSXQ71B40S5nGbl7NwKYwvsUpx85hwbfkQweDaIZco7LUQtiIjUTZ+u
	 R/IWi8B9HkG8jeJwgWD+XwGlrBmclPB/ihwRTyVdlXOuooE9mHLeXBtTCgU2Mc3Gkqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7Nc5mUAVrdLn8aoIh9sBilyUijd5KkfYKj6hJBHhjbw=;
	b=rXv95drBHH5rTp+UoRHvdgpCQNH23SuSJks5OOP1Tgh8uM/ye5Sgz5A3OMZnVibDU0Nt
	 sUczrsCXM3Ue3tkPbMs+nurcLV3UAhHUeHgxESOiVmvOAECHfVFz7j+RKMIoKxzQQcD4Y
	 wWhdf6M6bdqDAVfGIeIsQCw2IsXdmGlnev2zYrC55tVDsYMa5SHSIm7wam94DG9RJaKjf
	 SUL9uICPybQw2D2u6/eieiTYWHHQkJiFaI4NUyrWYOQewpEYnFoKCc6Tqz1GtX2/jY/iC
	 vOkRn5yK/MP0RKZi7E40EIkOIJbasxDIOAFin/UAv03frxq0e20EfOmYA3D6MvIauzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ei6eOnUi;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AE1E606A69B
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:39:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AE1E606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ei6eOnUi
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so145967335e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 00:39:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114392; x=1796719192; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Nc5mUAVrdLn8aoIh9sBilyUijd5KkfYKj6hJBHhjbw=;
        b=ei6eOnUiaPE2Ombt6QVFXYCOimKj3X5TPj/winkAnmL4EX0JJbdj/vyr3rBiY6v9o2
         xhT0A17XScC5UL3XxERPGLMmj3zGFyvEKSk5X4GdNmKY/qmBcTbvC4NxNkknox0kybDU
         gM7N64JI5d5UaL3AxVfYUzQIqVOG51r9PxAb7SxOnFULCS26GkzL7Txt+jkXY/wqPzXu
         OEZbWRfZ+aJCO+55Phq5iXpt9Pr+pe0NdLlxucPApSywzpI1qyz+Ts5onEOjQPTwnE5r
         MCV92rSmwzf8Pu8uRZqtaWJ5i6gijzJB/dM2lelvwt8ZT4ib/g6qM5851lqbR4FQ2kBu
         lXkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114392; x=1796719192;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7Nc5mUAVrdLn8aoIh9sBilyUijd5KkfYKj6hJBHhjbw=;
        b=cHym6cx33YveA5PTytFTEaE/s9Y9thUSxvLKwspO0SGERHeLSKeapUZi6QXhrQjgxB
         i7BD/abIHrJAcbcFka0kbVoZKLH6ce3zCxqkop889V+uWQtCWKBF/xaLllYzyvTL2Scj
         63PPZs2CZc2t9Uhm1kkojtEZU+uZAGRS8f9FI+8Nt4mmPG4gryGGMSfg+TzywfP7fuH8
         BPO86vJ7YAyN3l2kLUhGJbYZWOOVRnZWq8Zp0eHwgU6x4e5cLytv1I1SwhEsFvzbt3Cr
         CFBlIdA/Y0JWERhHsIwkC3l8EJkFnarzAqS4IOzl/RCuuL5oGfb6NJnVOAv4aqGvkVY8
         aaAg==
X-Forwarded-Encrypted: i=1; AL+hErGJhLR0JtFq9Fv01LQ3tBXOF+MVkZ6hbfstbxch7gxJqIyNXCzyyMJT9uY+XujZ+2Q+KtXHHUe8POJyq4g=@vger.kernel.org
X-Gm-Message-State: APuU4Z/uke3fkmdnEZa1kuVnuSTR/Q517sYqtCLBAa8+0+CcDprTimC7
	R2ARYCxHFT3CxBAzU/OD3nfS4fwQAiG4O8k+kkLWDnPqvG2Q0Bzl8/G+9jiQscaeHMZXOp1wtZ7
	XEzZRtBw=
X-Gm-Gg: AZFdTZeMSL8DSNOCD+4a4caFZ+pNl87GqT0Nf7FRGWMNlU/hG+nIK2O9SxssGOmXA3r
	+/t5rjlyX31i0xkXsyYGbQC5GbY/FkDfNQnBPxggLCxZvJLyT4bA3LWCI/QgzB7RzR9LqDzEmFu
	agJJ7tinUseSIt1WhwAl095+J3qteu/awSw5BDZsDqCgt/8Zwym/Fiwk6yQzQRLshKgaKcwA2VZ
	23k49g5kAcikhL1sA5GpJ6Dh0m/kfXS5sDUgt+AMFLxSjGn9R8wgegcxogJ+MB+PiICmNE7T2AH
	lFbdrwUCw3UNERf8s1LBCGYVg3FegcnthqIQsYIXjgkLGvbSjY0AXrnREWfv/ukFNEXO5S+346E
	X/UGwd7uzACsQNRRCSb14Sg6PiercwCa3GXJ4967TMkkSV3V9/YoU5EHD3w2F1fYP7segDlTSiH
	PSQqAERDLVrhyfXCfFHK8RxILbXBdHYf7K1sSFXtgl5ibZl1PRmaj24KYR45OjG8pGooP+0MCO0
	DiK1/ceO42vczAI9dOqU3tUk+DH6YS161vtUVYEpcBmpQf5V/S+C+4YjVLk8vLfkELTu6Ka7EEq
	XGGwQS2sGIfIkarhDCMYWQPVerfrw4tcLoaQbQgZWEJOI07fcjnTZEY1dm9f/zt2N7FAC+H2onR
	YQU1PQYVXoV50rTToVmTvvmwQKHAKPwi2nnSypqd2Cte9pQGuAaBWaxrT6rrS2j0FJkJGYmubss
	uXP/eyJVWGa8DzRKHYr0Y5Wh3pNcmX/9v0cLKqTiCjG1xGb+gqjin3nNH93h5FdHiKmQ==
X-Received: by 2002:a05:600c:3547:b0:4a1:c27d:e1a8 with SMTP id 5b1f17b1804b1-4bb8880b88fmr715170315e9.10.1796114391646;
        Tue, 01 Dec 2026 00:39:51 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbb97e5356sm335063725e9.4.2026.12.01.00.39.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:51 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v2 03/12] wifi: cw1200: bounce SDIO transfers that use stack buffers
Date: Tue,  1 Dec 2026 09:39:39 +0100
Message-ID: <20261201083948.2283803-4-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201083948.2283803-1-arthur@aheymans.xyz>
References: <20261201083948.2283803-1-arthur@aheymans.xyz>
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

Register accesses pass stack words to sdio_memcpy_fromio() and
sdio_memcpy_toio(). Use a heap buffer for stack and non-linear
addresses; keep the direct path for ordinary packet buffers.

Fixes: a910e4a94f69 ("cw1200: add driver for the ST-E CW1100 & CW1200 WLAN chipsets")
Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 drivers/net/wireless/st/cw1200/cw1200_sdio.c | 35 ++++++++++++++++++--
 1 file changed, 33 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/st/cw1200/cw1200_sdio.c b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
index 2b6afe221268..1894359ee9b4 100644
--- a/drivers/net/wireless/st/cw1200/cw1200_sdio.c
+++ b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
@@ -10,6 +10,9 @@
 #include <linux/interrupt.h>
 #include <linux/gpio/consumer.h>
 #include <linux/delay.h>
+#include <linux/mm.h>
+#include <linux/slab.h>
+#include <linux/sched/task_stack.h>
 #include <linux/mmc/host.h>
 #include <linux/mmc/sdio_func.h>
 #include <linux/mmc/card.h>
@@ -61,14 +64,42 @@ static int cw1200_sdio_memcpy_fromio(struct hwbus_priv *self,
 				     unsigned int addr,
 				     void *dst, int count)
 {
-	return sdio_memcpy_fromio(self->func, dst, addr, count);
+	void *bounce;
+	int ret;
+
+	if (virt_addr_valid(dst) && !object_is_on_stack(dst))
+		return sdio_memcpy_fromio(self->func, dst, addr, count);
+
+	bounce = kmalloc(count, GFP_KERNEL);
+	if (!bounce)
+		return -ENOMEM;
+
+	ret = sdio_memcpy_fromio(self->func, bounce, addr, count);
+	if (!ret)
+		memcpy(dst, bounce, count);
+	kfree(bounce);
+
+	return ret;
 }
 
 static int cw1200_sdio_memcpy_toio(struct hwbus_priv *self,
 				   unsigned int addr,
 				   const void *src, int count)
 {
-	return sdio_memcpy_toio(self->func, addr, (void *)src, count);
+	void *bounce;
+	int ret;
+
+	if (virt_addr_valid(src) && !object_is_on_stack(src))
+		return sdio_memcpy_toio(self->func, addr, (void *)src, count);
+
+	bounce = kmemdup(src, count, GFP_KERNEL);
+	if (!bounce)
+		return -ENOMEM;
+
+	ret = sdio_memcpy_toio(self->func, addr, bounce, count);
+	kfree(bounce);
+
+	return ret;
 }
 
 static void cw1200_sdio_lock(struct hwbus_priv *self)
-- 
2.56.0

