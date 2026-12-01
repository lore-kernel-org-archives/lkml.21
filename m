Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114395;
	b=HZ4USRZ42YV4ag/nAQo9wE242R4t+0BFGlwDNSGYByajYPu5YieUu48nkJFHaftQ4O2L
	 bxmM1pgeYCjCujn8AiGsAczps5oRhyqo2vjiwB/wy/D0c2ACcsehZBuJlXj74HCUr6wsG
	 gSithDjFOR2/kza+KrVrA7TJsH4/HkYe5fIuE+8UCBJEx+s6dbxJLj9SQmAvB7FhHnC7j
	 Y9THL+EZcc/ToPutLyXNVXCi5aFrJTIpukDp2WJaYjYFL+4HyOOwcHfKYgEStkpLGYFFK
	 wGGNrBeZP1JjRGsUD61lErgWfp+Z0MFgx7sazxoW2hNIzk+kNeosTLXymvb4K/VM7eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ipQwjq+wR7hgW0I4uNgrgdKIqdWol++ZqUMQ3IHdSqw=;
	b=AFQrEKPc6tf4wq2jDF0WZQq/ytq4lRKYok+J3ZE9OqM4P2ZhKdSQ6ICX24F8h4aDV+uA
	 I2z+9AhHPeS6pfMIXmhHhvpLuL97pYMCh0TwTjGmRy9qV3FsElCa6u4AeW2ZYM8RXO3jx
	 Khgj0vGGnHU8aSmm0Q437qwoMvQYzsPeid/Wlky/lxlzjWEmIfpXynxLa3xe2hm6z0eUv
	 EStzVz+jc5waluhxVb9a5+9rkXoXvRXQmhP864zM3N+nmj2I5799cbRJONcrtKyELtxWf
	 PCr3XKM3VbLmx/bPPkFo/92/ybLSufU5WnyG05t4UoX/P6+m2D05eZ4+kKdlOAO38Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=RUdFdzcq;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55F4060A2620
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:39:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55F4060A2620
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=RUdFdzcq
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so57484565e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 00:39:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114394; x=1796719194; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ipQwjq+wR7hgW0I4uNgrgdKIqdWol++ZqUMQ3IHdSqw=;
        b=RUdFdzcqSnQ/3ggi8Jnb9cC+baI0kt4EJD+Av6/zMo6//6GsEDPUQjJHdYnCBDTDdX
         wm3vU2b35vp5x5UWvD2lbIinG+bnWM9JiXZ22LHhneMXXCj6J07wzABZcIdXTqdoPMEW
         ezgkMeZCtO5DSFld5Oe7TrV2sLhG0x4Mz13AfVPjUR97l1MAjk9EERsJ56N8E0xzPIfx
         NGgFsMXTmy/hxcK8EEt1qttg3sEimlbUbUHjPMSAWlGMuNduHthiqtSIywF50TZdkIPa
         YQVpxsX4KpOZ0ZHLUtbhKn6UlNMzcrIdy6bEMTFafOuaVOTXlxhbJxQI6Ty9N+zBOIc+
         SZKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114394; x=1796719194;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ipQwjq+wR7hgW0I4uNgrgdKIqdWol++ZqUMQ3IHdSqw=;
        b=UQFyxA/BlOtW6xKebAxgTkT6rc0m1iHX33PNr285VAmNyLmlnFoiP8HKWyZJeqsuZU
         lZcbkh81mHwEoCzxPxc5IRVe33NA4+EO+eo/uIeMXmE+h+IaAuW5nuSXxFH2Tf6l979i
         u05srUwsjxJpuWE+dMrfxL7Un71umdWWOzerU5FDnQZdq6hGUb5PiBejb8iiAn1geBwy
         gOs5hSx7n2QtnXWCj2JQI+6cHYClS3Hf8dJbxbZYgD8gF+JZeOTS2+TugijST1PWOESm
         3zkGcRaMF2hxKbxNYJ8EKDZmHxvvjvAi93A/JB2XFru2XICaiwwR2bOTPlU3SJ/yCSyP
         G6HA==
X-Forwarded-Encrypted: i=1; AL+hErGdUEruNwVyLEvl72gQfQldqk6Sbf+nhcE+PIX8HXppsbd9jXLy39nnDRjqsYgfyyQOtZyYlgyM2NDkcYk=@vger.kernel.org
X-Gm-Message-State: APuU4Z833FseOWHTlLcsKL7QpPtGYimLzmU5HRY2w6AjgiiK0U5xBS69
	wk6uBDIWefXs8rlJxroCCZcweB5XGeIwj8/QLAIU2oS4C0C0M6y6qVm6t9oVcQqtxPKYC06J3uc
	kAeOEkK4=
X-Gm-Gg: AZFdTZfgtIYuzZhKnd8KxrqXHuEtO/BFxYt7wrEnlW7AbNhT2eigxmLH6uvn1xfHsJV
	mOxU7MHUoKbDv4pKskCtHXDU5lyETMzbPE2XoVFf4vKjSIaRvD+1Zb5YWn6jpFa8QXuvDzuC5om
	DUR7vHaYNLMgnuDem2QhmDf+Gyo1UMQYxvaPv4NE3z3MKTFeKYRU/cbZkku2Itx9GIDVOOQVphI
	0zTO9PuhDaZSjXg7boEiXtP/t31A0N+yxeRvp2vYMr4ks8lrpenvYo3SdwyYlvAwd95tDEBLfB4
	86Loj4JUfm7/efRAijPNHmtk2/0n69fGJ5WPc0PWxj16v/hCvNkzbjtI+gY9nLPyEVQ83yP6M/d
	bf/R1yD4oiU4tX2ERvyXl1tYU0UotaNEbKC8vJ7e/Z7sKwIRPeE/pB5f+mrmdcvEOZUuNvZWCC/
	7EfNhGC2Uxs/wKepVnQGS6jUMJevQAropFSgByoJ9jjJxaDXzDtATK5vO31j4kMoKQdmfUZiFIB
	jLLbjf+W6GzoNXE3jOnsVVeds5qrP8TGhxW8pDX7c87JdBfoBJt2DLbi9cr0eUHy9v5MUphiBos
	Aiw7aZcibtTnXrthekDcWegWZ3nBiGD3pmSMLc+5hegdstjlmNcI8ZLFq4cziVi6Zpg9cDje6kI
	0CHZzPkUG75RV2sKfFiWxqHETtKFy90gOF/5Bux67eNIXYwiSWZaW7BhXUB1YR2Ff2tHgZ8uu3o
	39gUT3cAqmRlGTvrC0UAti23e8D8B3o0rCX57p/fe4nvl61YxusdeXZ3CPJH8GrtrJag==
X-Received: by 2002:a05:600c:5303:b0:4ba:495c:2f5d with SMTP id 5b1f17b1804b1-4bb8880767amr661249935e9.9.1796114393600;
        Tue, 01 Dec 2026 00:39:53 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbcf2c9e64sm11565745e9.3.2026.12.01.00.39.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:53 -0800 (PST)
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
Subject: [PATCH wireless-next v2 05/12] wifi: cw1200: unregister from mac80211 before freeing the interrupt
Date: Tue,  1 Dec 2026 09:39:41 +0100
Message-ID: <20261201083948.2283803-6-arthur@aheymans.xyz>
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

Removing the device unregisters the hardware from mac80211 only after the
bus driver has freed the interrupt and cw1200_core_release() has disabled
the device interrupts. Unregistering removes the interfaces, which sends
WSM commands such as RESET and CONFIGURATION, and their confirmations
then never arrive. Each unbind of an associated device waits for the
command timeout and ends with:

  CMD req (0x0009) stuck in firmware, killing BH
  [BH] Fatal error, exiting.

Add cw1200_core_unregister() and call it from the SDIO and SPI remove
paths while the interrupt still works. The interrupt is still freed
before cw1200_core_release() frees the device, as the handler uses it.

Tested on an Orange Pi Zero (XR819 over SDIO) with both the SDIO and a
GPIO interrupt: repeated unbind and bind while associated no longer
logs the error. The SPI change is build-tested only.

Fixes: a910e4a94f69 ("cw1200: add driver for the ST-E CW1100 & CW1200 WLAN chipsets")
Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 drivers/net/wireless/st/cw1200/cw1200.h      |  1 +
 drivers/net/wireless/st/cw1200/cw1200_sdio.c |  2 ++
 drivers/net/wireless/st/cw1200/cw1200_spi.c  |  2 ++
 drivers/net/wireless/st/cw1200/main.c        | 13 +++++++++++--
 4 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/st/cw1200/cw1200.h b/drivers/net/wireless/st/cw1200/cw1200.h
index 48f808cdc1cb..6dc85ef6e0fa 100644
--- a/drivers/net/wireless/st/cw1200/cw1200.h
+++ b/drivers/net/wireless/st/cw1200/cw1200.h
@@ -293,6 +293,7 @@ int cw1200_core_probe(const struct hwbus_ops *hwbus_ops,
 		      struct cw1200_common **pself,
 		      int ref_clk, const u8 *macaddr,
 		      const char *sdd_path, bool have_5ghz);
+void cw1200_core_unregister(struct cw1200_common *self);
 void cw1200_core_release(struct cw1200_common *self);
 
 #define FWLOAD_BLOCK_SIZE (1024)
diff --git a/drivers/net/wireless/st/cw1200/cw1200_sdio.c b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
index dda201e69735..4f4bd668ebd2 100644
--- a/drivers/net/wireless/st/cw1200/cw1200_sdio.c
+++ b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
@@ -359,6 +359,8 @@ static void cw1200_sdio_disconnect(struct sdio_func *func)
 	struct hwbus_priv *self = sdio_get_drvdata(func);
 
 	if (self) {
+		if (self->core)
+			cw1200_core_unregister(self->core);
 		cw1200_sdio_irq_unsubscribe(self);
 		if (self->core) {
 			cw1200_core_release(self->core);
diff --git a/drivers/net/wireless/st/cw1200/cw1200_spi.c b/drivers/net/wireless/st/cw1200/cw1200_spi.c
index f71e71e06359..c08d1ce5605d 100644
--- a/drivers/net/wireless/st/cw1200/cw1200_spi.c
+++ b/drivers/net/wireless/st/cw1200/cw1200_spi.c
@@ -437,6 +437,8 @@ static void cw1200_spi_disconnect(struct spi_device *func)
 	struct hwbus_priv *self = spi_get_drvdata(func);
 
 	if (self) {
+		if (self->core)
+			cw1200_core_unregister(self->core);
 		cw1200_spi_irq_unsubscribe(self);
 		if (self->core) {
 			cw1200_core_release(self->core);
diff --git a/drivers/net/wireless/st/cw1200/main.c b/drivers/net/wireless/st/cw1200/main.c
index 5d569eeb353f..ee9fcecb0100 100644
--- a/drivers/net/wireless/st/cw1200/main.c
+++ b/drivers/net/wireless/st/cw1200/main.c
@@ -456,8 +456,6 @@ static void cw1200_unregister_common(struct ieee80211_hw *dev)
 	struct cw1200_common *priv = dev->priv;
 	int i;
 
-	ieee80211_unregister_hw(dev);
-
 	timer_delete_sync(&priv->mcast_timeout);
 	cw1200_unregister_bh(priv);
 
@@ -594,6 +592,17 @@ int cw1200_core_probe(const struct hwbus_ops *hwbus_ops,
 }
 EXPORT_SYMBOL_GPL(cw1200_core_probe);
 
+/*
+ * Removing the interfaces sends WSM commands, which need the device
+ * interrupt for their confirmations, so the bus driver calls this before
+ * it frees its interrupt and calls cw1200_core_release().
+ */
+void cw1200_core_unregister(struct cw1200_common *self)
+{
+	ieee80211_unregister_hw(self->hw);
+}
+EXPORT_SYMBOL_GPL(cw1200_core_unregister);
+
 void cw1200_core_release(struct cw1200_common *self)
 {
 	/* Disable device interrupts */
-- 
2.56.0

