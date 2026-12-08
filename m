Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754248;
	b=m1tRR6ISw2GgxfzswuvjwIWszXEGOd4d19L76+Qn/37bULRwQIHR7ZOlGyHfw0wqxw52
	 1ycugA5sTwUrycYkMz841IWJ7R4vkBFXrfVRxHLVbpLAlBTRM4ci96n2jv+k8eCjktHdK
	 27ks+AMBXZ07m5Tdl3RTNkShxW3issEWxREc6G0ldeT04+FJoInPnge4Rrh3sKnZAbPyR
	 bvx2SRU8n0eQFjoQS8MJUEVwwZK+YJ9EResTzadU4DJae4LVQh2lZsMgfejQaBWHJtOYm
	 J2H8t5Atth5kymELoM1OHDAUqAOCOJ74DSZ+nuKlSVF2Ti4ac0i6jQG1RiqSrDTMNpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QzWJ4aPzK0xCRKASwRVLHtzfSFXf3yuvT5PLnLvyyFg=;
	b=zH0RqxpB2sxALPOZKcrON9cNXZKL+HQACHytHJCkHpNO7tiJjX/Kv4BUiRz5WnndOua1
	 ipLaSKBAwcntjvSygs4AvennfXDDgaFUtxDZN/vsrN79JRBeDYzNeQA7negDyZR2FVhsv
	 J3AmEi7EjQ2+Zy2/tZTFkiQHQrKt3iJimjCWfPC1FhpyFerLp/2+zTySk2F5DGgHOg0QB
	 Thsghp47btAHnKusPxT12i5nP3EwJUOvlgdCZlILHFj4LYTMNV4SPiWzx0v2boas2KrmP
	 DWThVvJ8XdTUL693Y1RcAgaBYALtmzfCIgYaU7aFAMuP9sjNYqNJf1hiCJxtQjy46Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wkennington.com;
	spf=none smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="bXW8/eVE";
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35F7C606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:24:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35F7C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bXW8/eVE
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8b271e573adso63318b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:24:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington-com.20260707.gappssmtp.com; s=20260707; t=1796754247; x=1797359047; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QzWJ4aPzK0xCRKASwRVLHtzfSFXf3yuvT5PLnLvyyFg=;
        b=bXW8/eVEY1JMfpJCaCfdvpEAWEWL8E+W1yYi6BQz+bdTQIrIgk+1iXu+DXGSCE779w
         wv1NAU6ALTAPy+LoyQkivsug4ln1x0b6ldKb7yH3fLbOgK/64pgQXXWlAlex/s11oq+l
         rST+bT2oymreEzUhhGgC2jmpgOiHLquudg3Z0A6ykJ1RHHrzvBPNQx0Zc+qAe1KO+sR9
         DVnETVjNSOQcWgViGaVWHkbmScHwKSZzFe+7/b5LDWPQcvaQe5qv9M5mE3YyXkCKWAv0
         7BgjUviZovQXU4OxPSCK32am+A9HQU74fFhL0ublc367B0POy7fUq9DexKX7khHOxo5E
         6xWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754247; x=1797359047;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QzWJ4aPzK0xCRKASwRVLHtzfSFXf3yuvT5PLnLvyyFg=;
        b=TMKUKOTfPsBVdPx06zV2jVIouFBEhGBHVDgBVhrqG6ZxnL3FSU46pFZzmHH3z2saWx
         WuuVsvBLs2ZymzyiS3d0jQ4xx/LbLWo/458d8MSM4HmEV0hWp7BbR0qfdWqfi5S0oDBI
         BxRXQLsK4QW8g2IHWkucdEBDhj1WHXaLgwjnYq+KjCNnR/UdAqHuZFZ+xmxeTL6VcpVO
         uxkUooP86y9iLcr/6/7rqxxRa2aTTHd3fkI6wHiOan92Whta5WoWqJEO2Xfxxe3H2cfA
         AzXjUgAdplYCMN7q89bFwYfJQVSmSDELmB+sTf4E04eqgTNdT1MinjodWTMmhDvjA5/k
         uZ2Q==
X-Forwarded-Encrypted: i=1; AL+hErEC74SHp5WCvdua4vr3dR0KDbtRhJrXEa04jJnJ4vWyuHaxE0ZrLUxfqxr+Q7Z/ofCVMKalnldX0/ba2R8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/xNTvgXgqZ2r1cLjZNcgWcQ6XOA8BjL8KyIxImIX6vwvgNo7bU
	b3z/C425K+olDTMlkorRmQDrSDbBp6JXHcqkPPEzFowzhVCiaVxPT4vWi3zzXhI6/iw=
X-Gm-Gg: AZFdTZfuc3nhxHmL6/jetb84OELQ82hIHy7DPohkI703ANBoVFnGDMnLdVk2ZFF7eUQ
	cRWPaJCnG9FSY1kUq18zpp5PxcDMVk+eRZwj4Jj43Bj2tKI0OodOFBlrUqpNau/Oqghd5Kiqeey
	DL1eWvAuXYulGUDwMvVuK/Gni3ud24YJV07JtFonk0lUbALiBeE8ZGLjTXryxsPxb99H/NavMvC
	XDQLXYIT0NaWFxQk6Ze0Rx4JFsLrnZtDpy5fedxli2eKD8gWW0ij2f2UxW6f6RQy/tJqSrBrGTn
	BQMoPC476cQNWUkm160OhfRA9ZresKzkk48RHsyrwhtBYDR2bgyVEKUwjKhWMPP3TVzVOLKgkNi
	ZyrIIUh4lSaLPGgOmuDCxlD52Hyng6QccRfnhCI/rxvN8BCj1Kaq6KEn8g61vgjB/YZ8yX7UR8o
	73r5dm7DrFaHfPErMMJKMiQNou3+xUwFjw9b4f5S+GBrxgehI2MwTj/pT2tF9CAbPqRPPq/eIYk
	G6xkzlL39PkGFhaOjoG3GbPs0ztVx3jyyN1Qf+3UkMsKtCB3qXuQdPQWdKzMDaGxS2sAW/8U/vA
	HlrGBmTWqg1QnOWQRwZA4xA+WCwoboUCnVvrdDNfrCnFFTRmIWfBFshdmKzLU30nW5GOL41K7cZ
	xzkrgLGFltoNbDA==
X-Received: by 2002:a05:6a00:2e91:b0:89f:37a0:b2cb with SMTP id d2e1a72fcca58-8e5004a08e5mr401287b3a.49.1796754247559;
        Tue, 08 Dec 2026 10:24:07 -0800 (PST)
Received: from wak.c.googlers.com.com (246.21.127.34.bc.googleusercontent.com. [34.127.21.246])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88fcef6sm231503b3a.1.2026.12.08.10.24.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:24:07 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Corey Minyard <corey@minyard.net>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openipmi-developer@lists.sourceforge.net,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	"William A. Kennington III" <william@wkennington.com>
Subject: [PATCH 1/5] ipmi: kcs_bmc: Initialize device state before requesting shared IRQ
Date: Tue,  8 Dec 2026 18:24:00 +0000
Message-ID: <06c75c6fad17eec3b6b1322ebcd2fc0b72234d09.1796754196.git.william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <cover.1796754196.git.william@wkennington.com>
References: <cover.1796754196.git.william@wkennington.com>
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

Both kcs_bmc_npcm7xx and kcs_bmc_aspeed request their shared IRQ before
calling kcs_bmc_add_device(), which currently initializes kcs_bmc->lock
and kcs_bmc->client. A shared interrupt arriving in that window enters
kcs_bmc_handle_event() against an uninitialized spinlock, while moving
kcs_bmc_add_device() ahead of IRQ setup instead exposes client chardevs
before the IRQ is ready.

Extract kcs_bmc_init_device() to initialize kcs_bmc->lock and clear
kcs_bmc->client once before requesting IRQs in both device drivers.

Fixes: 7cafff991e32 ("ipmi: kcs_bmc: Decouple the IPMI chardev from the core")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/char/ipmi/kcs_bmc.c         | 10 +++++++---
 drivers/char/ipmi/kcs_bmc_aspeed.c  |  1 +
 drivers/char/ipmi/kcs_bmc_device.h  |  1 +
 drivers/char/ipmi/kcs_bmc_npcm7xx.c |  1 +
 4 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/char/ipmi/kcs_bmc.c b/drivers/char/ipmi/kcs_bmc.c
index 8b1161d51..c821b1979 100644
--- a/drivers/char/ipmi/kcs_bmc.c
+++ b/drivers/char/ipmi/kcs_bmc.c
@@ -101,15 +101,19 @@ void kcs_bmc_disable_device(struct kcs_bmc_device *kcs_bmc, struct kcs_bmc_clien
 }
 EXPORT_SYMBOL(kcs_bmc_disable_device);
 
+void kcs_bmc_init_device(struct kcs_bmc_device *kcs_bmc)
+{
+	spin_lock_init(&kcs_bmc->lock);
+	kcs_bmc->client = NULL;
+}
+EXPORT_SYMBOL(kcs_bmc_init_device);
+
 int kcs_bmc_add_device(struct kcs_bmc_device *kcs_bmc)
 {
 	struct kcs_bmc_driver *drv;
 	int error = 0;
 	int rc;
 
-	spin_lock_init(&kcs_bmc->lock);
-	kcs_bmc->client = NULL;
-
 	mutex_lock(&kcs_bmc_lock);
 	list_add(&kcs_bmc->entry, &kcs_bmc_devices);
 	list_for_each_entry(drv, &kcs_bmc_drivers, entry) {
diff --git a/drivers/char/ipmi/kcs_bmc_aspeed.c b/drivers/char/ipmi/kcs_bmc_aspeed.c
index c99e6ac64..5c1ce4eec 100644
--- a/drivers/char/ipmi/kcs_bmc_aspeed.c
+++ b/drivers/char/ipmi/kcs_bmc_aspeed.c
@@ -595,6 +595,7 @@ static int aspeed_kcs_probe(struct platform_device *pdev)
 	kcs_bmc->channel = channel;
 	kcs_bmc->ioreg = ast_kcs_bmc_ioregs[channel - 1];
 	kcs_bmc->ops = &aspeed_kcs_ops;
+	kcs_bmc_init_device(kcs_bmc);
 
 	priv->map = syscon_node_to_regmap(pdev->dev.parent->of_node);
 	if (IS_ERR(priv->map)) {
diff --git a/drivers/char/ipmi/kcs_bmc_device.h b/drivers/char/ipmi/kcs_bmc_device.h
index 17c572f25..f4f0d92a8 100644
--- a/drivers/char/ipmi/kcs_bmc_device.h
+++ b/drivers/char/ipmi/kcs_bmc_device.h
@@ -15,6 +15,7 @@ struct kcs_bmc_device_ops {
 	void (*io_updateb)(struct kcs_bmc_device *kcs_bmc, u32 reg, u8 mask, u8 b);
 };
 
+void kcs_bmc_init_device(struct kcs_bmc_device *kcs_bmc);
 irqreturn_t kcs_bmc_handle_event(struct kcs_bmc_device *kcs_bmc);
 int kcs_bmc_add_device(struct kcs_bmc_device *kcs_bmc);
 void kcs_bmc_remove_device(struct kcs_bmc_device *kcs_bmc);
diff --git a/drivers/char/ipmi/kcs_bmc_npcm7xx.c b/drivers/char/ipmi/kcs_bmc_npcm7xx.c
index 75c2efd91..7f8c8b09f 100644
--- a/drivers/char/ipmi/kcs_bmc_npcm7xx.c
+++ b/drivers/char/ipmi/kcs_bmc_npcm7xx.c
@@ -195,6 +195,7 @@ static int npcm7xx_kcs_probe(struct platform_device *pdev)
 	kcs_bmc->ioreg.odr = priv->reg->dob;
 	kcs_bmc->ioreg.str = priv->reg->sts;
 	kcs_bmc->ops = &npcm7xx_kcs_ops;
+	kcs_bmc_init_device(kcs_bmc);
 
 	platform_set_drvdata(pdev, priv);
 
-- 
2.56.1.987.g2ec0ab4260-goog

