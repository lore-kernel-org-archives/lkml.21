Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207678;
	b=Li8IiKJXcGL1cQ7POx26rS7C38+EuGt6BnfgBS+GQj8O50VD8pmvzdrzrItU6uJ4b2bf
	 23dl5C8c4cF553YKjmy6Zza8/Ui6P3PdY/E/tc3i0ZuZhKACRrTcRf7OOi9E3IIk/v+ie
	 46n2XImC71AG8/eSRtislj14Idas4MSrwMTt52Y9SMM6Mc50Vu9Dbkbp1Jk4k+VaHv7TC
	 kbkc5doZCki6HMIqXCfdFFdwHTrn6Hu1Kg++nPxu+WAyMDCYZUEuhAxHrYN0oKnEHXUKi
	 kPCri2eKO7liVYrqk4xCuvM9yGfihapaYPopwttw4VHUfVbkCecG8i/2FOC2UoOtMgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1vGdXIKS/Ett+tmOvLMZ+kZE+GDOsyvc8coyXFL3Js4=;
	b=FcRKGM6JqOnMr/Hq551Ai3AQrlTZ6aGcrVXXCYVCxD8AsQxnwvjG4OWSABIaK6f7b81/
	 xq3vy1W8uQboAIewjT9eUVoyPQO8c/iO8+thK+FAKNcIY/vowl50PfpB5R1BtWdZ2pOah
	 lp75Ym5guMEHZ+DX5EE3+uohj//c5rGdV2pY+I3qU7YOMXUCkxhrs7eU0okj1k8PgDn5A
	 /o56v6BN/NCOqRx+YwbE5Sp560gOty6NWysEaevQPQT2bcfAx2PPQTIawpoLiJ5alh+yh
	 IjpND6GzNhfsPDa2AahEgwi/cwbloOcU8gZkI1HMVLGvV7TStgKa3EyY+lCdYcrvIKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=S2Sp5IU7;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAD0560A261F
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:34:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAD0560A261F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=S2Sp5IU7
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-491971ac844so11204464f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:34:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207676; x=1796812476; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1vGdXIKS/Ett+tmOvLMZ+kZE+GDOsyvc8coyXFL3Js4=;
        b=S2Sp5IU7Sg4by1m0ok714ON2u6ZZnRIkN8EvtgmdzeKa7RK7K3Cj5hukvsnM6H4gQA
         AAYYyUHcTKmvKMpTyAo99N6qHrequlQxxoFIsXX173sA70euDO78fntd9gYPjkXG50Gl
         XKF2xv/cYXNUOJ/icPMUB5VUyZH9i3shgJdDJFdfAj/74CazuCJ28wxNi+4bAZG95//N
         HGFZAP8qLUwvll02ySl2j81cIYfQvXDrQ7SL8ymJ9QjcnVuksTdeFe0IAODZ/mYtbUQq
         Ocrsodm1bLERztkj6fLTckmFH/PoF8STpCRZDa/I5v+yTuAUj0c8ADU+p+z19HwJHxuz
         35uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207676; x=1796812476;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1vGdXIKS/Ett+tmOvLMZ+kZE+GDOsyvc8coyXFL3Js4=;
        b=lvsmei+g0DFkhNNsF6HnCOJKUngF7Q7YkwL3lI7kyJBSTe5/j30IED3lhyadekg3rL
         NdNRXSWW7yhifhxqHumt0TNrWQEOa5odbq7djlsGqFMzzFrH0t01bZsxgRYTR75z+k1s
         E1T+vCCI0ONk8fGQ7vxu7tKjWagE8akRNTFs3j1VnhUyt22uja10bjnyZN7wrpFA3jFD
         ywVKObJv7i9FJ8UleL5+vkBhphOi6yjZhifAyNw7fPOBlYSaRapTLqY0eZElchnmS07I
         A2FXpsYRmm1BaR+FrMqFTNHRMJ9Mbnh8/+dF2GDW+yWtnuW9f9X8H6ln2WkbVPSMtkdM
         fAHA==
X-Forwarded-Encrypted: i=1; AL+hErEfjpIFrFlG82KGjod/kQPhz8kc3dz+EMgYQFBNnn7APbigMeHu8W/GrTYpA9/YRrS4FIDdob8Inaux8Cw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Pts8Dp0uXvySWT0Vrx1WbgbKjvXqcAGH8IXFLtJMjfDPeNoIu
	pQ6s9pUmg4ZgyQ8GoxxvhYd/bzgP1ywn0mBPj1cqdUnMpo9ruiBGTeSAAGKqD77dx5o=
X-Gm-Gg: AZFdTZcu9VzlXl+qiu0Q9TPDps9m8WRS11VsEYtGrfMdunOo5Bas6Hv093fXxNArVEx
	iTavV9qkWYUre5FsFlU1fWKoaKYiS66f8ibdEbjd/TA770XCfK2Fb/ibYJMLra4KAorqTT14I4T
	yP2E++f0OzhPokg2v3mLIt0m3/t+zzbgE2EsOEl4YpaZ+2n7Gf7wdxIU5haIH7XuU/O6bQo8d5I
	OXmYHcXgOq+tLJ41h/Ck4olZ1wKSWnZRblo9KF6BVNd2Is1UcFRSonJz0yG/3DHTCPIQ+tkKVDT
	v6jIHayVu2a+WHpwlOPiw7cjKPmMVdLBATRnARy7xE5t+OTOy09ibTXzUVNZiI/FqtPAGrzou2l
	BZrdZKuP5OCE9K7DgvXBoNlxl9zBwhpgrGtjDyZgp56zJhVogAbHddtINkS0Zbs48lfKBgV65tk
	YcgMHHQTsraEGZE1Yjq3V0yasLMa8Q2ZrZ01BRKGldFdjdD4E+tvXqOLE42tMSrbOBNbjZsX0tT
	guIYsJHASLlDe+x5B3ky+OaB4aCaOlWzjIP2VBfGLbe+3/aLRJtuhwqgyDSlzAW80vcC/iuuMeR
	0butOiWJr+Mu3IdsMucFELURvupbS+PRUV3flbg5x4ez5a6K9cWMoNHffT1/N5qmOw7R8YsfzNE
	Z+w/pQVv/gq0TyT9Fx8RR3CIs5SmVpv+YBMIZY3fSJN+h3nPgoARSxzfC8fXcArgl4UZ00kAUqi
	Gr5elETMFi7RaOMrFFFLjicA3W5E4FZhDb8qiH9QUbOWESdfJ/4sO4n828/3SIgi8lHg==
X-Received: by 2002:a05:600c:4755:b0:4bb:7033:de79 with SMTP id 5b1f17b1804b1-4bb8881dd02mr827718205e9.35.1796207675871;
        Wed, 02 Dec 2026 02:34:35 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a12acsm1098961005e9.8.2026.12.02.02.34.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:35 -0800 (PST)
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
	Pablo Mazzini <pmazzini@gmail.com>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v3 05/12] wifi: cw1200: unregister from mac80211 before freeing the interrupt
Date: Wed,  2 Dec 2026 11:34:24 +0100
Message-ID: <20261202103431.3727508-6-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202103431.3727508-1-arthur@aheymans.xyz>
References: <20261202103431.3727508-1-arthur@aheymans.xyz>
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
2.56.1

