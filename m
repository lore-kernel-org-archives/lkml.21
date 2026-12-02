Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206075;
	b=chsGjt+4M3RZh4rN5ZbgnM5ZI6l+qPLupfM0RaL8XcivhdEO48mmuWidepiXPMaz9Y9+
	 e49QPqmFKaEDSTg5PFA2bIcV91Y5W1Lx8Tn5r0ink5wMe+eIcwE97dsmEsnWmRDWYuONp
	 bPMCPUWVauCyFOSTVfkNDxXDizfpxQuHj0bQxBxd/8uxmF2lpe+wLrFogI3Id/zy4PI+P
	 LW4jgWrEqRrE81Q9OfhkazB+X7fgDuRgjnPQGalVMb/Vikrb4wOTkOG2Y1423iiZ3GD3C
	 lmQ/37X/hO6t4gYUZrLmw0j1jFa1JIEOCWEXvv9l9TOi/M+lh4enLG6Dim1jmEX5gvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=stnQY5+oTTQf5/BI8TZe3V0BquXUHHmSwEugrMYRy80=;
	b=KckjAys3jFamXfjN4OsLUuwj4G11P9V9zFOPUfe38953QL7pDxicCA2jst8KUm9hLYl1
	 zmvB67UEQ0ATCNdpOoUgQF/MCJzLZaknxQfPj3clx73VcP+tGU9lPdw+R3HZVrtA/7CXw
	 IzL87XGiDynNknV4jlnl9Erx1HZYAyul5stkX7eq12KXQ28ZkhOzrk7KWZEyV69xqj7U9
	 u7a6mA487E9LLO2V8rWhbUDfUgEVAHyVhprDE25VFYQ0yWCOGGHlJHPU/7caJdB/cADkM
	 EWZrM7625CGIrRZqOMW3sHWR0fjJtZRnELEV47wMkjeAunijx2sdchCS0UWVdpAuqgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b4s2ntyU;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB47560A260A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB47560A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b4s2ntyU
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso2379469f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:07:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206073; x=1796810873; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=stnQY5+oTTQf5/BI8TZe3V0BquXUHHmSwEugrMYRy80=;
        b=b4s2ntyUATUbXQ7X0GT+LrvosemCJJJkDtOXLHho+WrfqJLCbn7e+TAobmoSoC1fvC
         4ZWRhnJaib9V2v+eX+eNWKmjYvBQ3rcIPY//bHOtQKM1pr+7Yd4ksOxjJka9NwWuMonc
         8oM/hD1jNUuQ0KzeqZnOANvL93ga/70fDMfyNMwrEkKA+4PZzhqblFHN4BsoyMwRYPct
         /Bx/ZB6WCUwpWVb/3Kp8qB0+cMmfacFDHfWrx8u+xC0/AhzNyg3Jn9lHsHqWpMBPY606
         hu9+braBp2kcjD/wVkCx8DyKr6aY/p0bMe5ZINVCyp0Oxbpe1HXEvLruLugV2xE3TfPQ
         ITxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206073; x=1796810873;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=stnQY5+oTTQf5/BI8TZe3V0BquXUHHmSwEugrMYRy80=;
        b=byJcycrr3yq+NNQMsEms+LuZra3jN30db0wzTyAXZuirD6jRoggOLqH6mL2gNZ/I1R
         KJ14iQ/5KP88uGZ7GBbbvL+7e9IkHruPpVkmSHrs4ztG2tONR19D7Dp5pZaZ/T9Jh7nX
         7lUZTX6Bw0DXwv/8o6+1p7JFBKhf857uI+XNCcPizTswX2cyK+QP/HP1DYmHE5Qbi5tC
         dDvfweotKdvw3iCa41ZuJC0Zdm6EXCuDDm3cd0M+tRjLUr/A4Sdm0Lvyxxts3fE6xyOy
         WdAHln8jM15gOqv1/I1cX78cnDaR2dP5fqS7lNotFoA5g3b4Zzr63omGK0/AJe51wiX7
         FBLw==
X-Forwarded-Encrypted: i=1; AL+hErHZIrcC0kNiDV20aFar9QKK/LSEGCHiV80qVFVmHL2OFkDJtUYGTtbmtGtUnh0l1cUxa92JJd9s3Rc8S2I=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ze3c+WhooQif9TopK/dXJkTJUkCsUFKUEcBpiDbu5QZVUlCSG
	sfy05vbmX0NCcVn3Zw5sSmCJwmWc37GvKMlmyGFK+ZZybjqUz7W5NsoN
X-Gm-Gg: AZFdTZeViOXfnPq4gM5cXGW0tZ24l8lRLZgI/ArDaUcm3SjlV49ImG6bJZPDT1K1el0
	omXGsGknk7S477xC6ueMkRWwGGyrVx5GU1DDzSn7/SEv+bvYnc7P+xhaNW7Az2iHtzZJFt5/aTK
	fV8S2l7ZI/svOziJ1yNcjbkc6SJb/vk2ZXz1kpQafExNxwnRwvAX2uEPbscOoAXmvRkrY73fJ36
	rwHoav4S8GbtvFLj5bLzYxPQTRM6YRMvk5WBkCp7y7ZyimFFbV1024XTsFWH2EloHI5hoS35VvI
	Ht2/kzsz7p+cajdMwmX5nq+AU9N10ljbHO/e+lqk5srViPV8RZDXuMl6I80oxUEZj+5DQt/iDUo
	lBqo/ko6EvuuuYhdLC0MO5hx/MZqFDUMyieN6FryQ8mP1Cx0PyLS7qMQOUuHr0EAzfjIBxN37Z1
	0v41ColU+AZSuewFdxgKaIXbqCR0PCqIEz/6tiaNAyyW3g+jp5+94bMhZF2bZmXRTZgxUr8RvMO
	GxsuNd7LaKLo9U98TBKmmNec0QilfHpw9tOPRmyEGjuVhTnJlgyqsBNz29Nzi8NenS8LXrX5h5v
	EDOy0WoRHkaYvbnUI/X6D6Z3VlJwgPXKxPR35CBS3mNBXA==
X-Received: by 2002:a05:6000:2383:b0:4a8:8004:5261 with SMTP id ffacd0b85a97d-4abb6d04250mr90832306f8f.44.1796206073197;
        Wed, 02 Dec 2026 02:07:53 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:52 -0800 (PST)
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
Subject: [PATCH v15 16/35] crypto: amlogic - Add support for AXG-series
Date: Wed,  2 Dec 2026 11:06:55 +0100
Message-ID: <20261202100714.115460-17-jnieto.alaber@gmail.com>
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

Tested via tcrypt module and with custom tests.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-core.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index 0fb0da20e06b..08d89db14788 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -290,6 +290,14 @@ static const struct meson_pdata meson_g12a_pdata = {
 	.support_192bit_key = false,
 };
 
+static const struct meson_pdata meson_axg_pdata = {
+	.descs_reg = 0x0,
+	.status_reg = 0x8,
+	.setup_desc_cnt = 3,
+	.hasher_supported = true,
+	.support_192bit_key = true,
+};
+
 static const struct of_device_id meson_crypto_of_match_table[] = {
 	{
 		.compatible = "amlogic,gxl-crypto",
@@ -299,6 +307,10 @@ static const struct of_device_id meson_crypto_of_match_table[] = {
 		.compatible = "amlogic,g12a-crypto",
 		.data = &meson_g12a_pdata,
 	},
+	{
+		.compatible = "amlogic,axg-crypto",
+		.data = &meson_axg_pdata,
+	},
 	{},
 };
 MODULE_DEVICE_TABLE(of, meson_crypto_of_match_table);
-- 
2.47.3

