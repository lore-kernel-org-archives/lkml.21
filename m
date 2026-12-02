Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206077;
	b=tVTHTCK3ZDMHN2Dj77ep+H4F37aOqp5EsBliinZ3wKzHVVRKNhH8Ug3IwfZO/7xL4iTJ
	 kxSRkYCwK99ooEyQ+++wkpRwY45LKYtbjIl5DOf5YlQ7lcA7hE9T2ogc0S8QN5GCFaBiz
	 2+ZkFpUr2NosVAldfKVZX8U887y/ZTC/tbJRvkhcxqsqSmRGxXNlb7kJ56t8foPrZaABF
	 YMFB+T5YVYlAr6Kk/ARSNzJT1MnDvBwXnLfXfaGmWW9LVeLepCR3J49+/aO4w+Zeq+GtY
	 w/5jH86kUbBZT6/zWObDCmQ4HoczDe6yagIP7dgBdYdpofSvuu39yzqfVogBXiuMcig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GJfn2kqjMbSnbyHjizZbG6xy/5ffyF+/P5tuT1PxlIc=;
	b=wkuFlJfF9BL7J9CAFRlh4AbRP21QP6hxO62bWvVpuvQcwAcbU94AAnRdJKwp04kYp6v2
	 Ejveu2Z8jp3vYs31mF1qyKfqZNDAeBA4V+ic0ZTgEb/5KggJxmmsafExLBl2SWBi0TAFi
	 ntWLK/C5IatvBUNnfAUneYOq5rJfP+tt247awWUYRp7/Im6hjI/N5x2z8BlyfejOhs+Vk
	 SkqMLozwPA7mnsisoQg26j6wzJmfDJU5nxqRlRInDhNtqX+vxNgrXFJP62q98D3EBhm76
	 rjAOAEP2v56LlrEIL39RI07kaNIzFgyNbBrQ4HtK1vesEJWKmWo4ODXe1f9HBOK1vOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Aj6nMlcr;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B97BC60A5BD1
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:07:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B97BC60A5BD1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Aj6nMlcr
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-492690dd5daso9935438f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:07:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206075; x=1796810875; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GJfn2kqjMbSnbyHjizZbG6xy/5ffyF+/P5tuT1PxlIc=;
        b=Aj6nMlcrIWqkjV7i3AfGVLmnu1JhlRvjgYCBYLsWWpH9BOz6+Z4WMkuo9J1FSpyXrL
         7MbGZazfu73/2WweKhmmIyewQQ7ZyqLOPuymAwMzI6Y4GCT2KGgSdmdzjYQxn8xGno0w
         /xi4c+cvnCvIgBkoFX0VYTdei/WfPg5l7xZ5uIMhc8P2Ld+tLSTGwNWD4FJCn+xvwl42
         kRvIEYLb4tqBcXZdldOo2ghPQBxUnUwzZSPHjRVHWdML0gTR8T05v+7L+KtX0NqZAR3a
         LgTnHf82AaoXAffr3caf2bG9kSsVp/GDtrOSYAlGQEnG9USeDbNuZ6Ad25MRAL9umcVF
         CTXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206075; x=1796810875;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GJfn2kqjMbSnbyHjizZbG6xy/5ffyF+/P5tuT1PxlIc=;
        b=uU7GfrnAEoi8mZOCG72+LcenWZjxCE6Vo8chQVZtGiPM87bYCzGuE18+D1kxiH43I9
         2p2ENLznvZhFN6KhZ1sfbqPI2FQnky0NEbVNHq4y1y/waJ1lUmZbk0z/Da5fFll4GQzb
         zwlfhzz+dDRMpFFaJ0LWq+yfrzSjgwQUy/12qQ1LtMACaortSLQGwC2P1/mI7GP6HRFH
         75N4ot3EEbAm6k49Oj0vQuPWPmXbBCoxIj8bZuI1kwdFxS0Bjq91KGvhDWC35+63iz2m
         nKvrrt1/iWJxF5wt1tXyNzQfU9zJu76cvwCVA9P0HeuZzR/Kcl/dbuRAw6f/loRhN1+W
         6zQg==
X-Forwarded-Encrypted: i=1; AL+hErH5Wu5Ri31OMd6AAS6BxKzTA8jg105D81p1Dzlm8BAPSb4bGOYyna3m8d0lzQMj1uSrwntKHMzaTmD+Y60=@vger.kernel.org
X-Gm-Message-State: APuU4Z9tg7KSDuEJxiEXPRQx55jJa/8wIaDpD9S/PxigA15QNyX8FCSc
	VG1foO0Mp4rTjmKvj7z22U1BtpVu9ftLg/6afTmJa2Jq2h9SuRkYv5Us
X-Gm-Gg: AZFdTZeOuQwpqvNyeSDAFz8thhui71V9G2YiQwi/ZmfI7mryzJsI6OuRIuufDqxNA82
	dJKJAiaY3ahKm3f/sfYHuupyjaZBhYaf7s/V61kKEyVQm3TDaPxYFlxKMmApKvMmXOtlxxNBax3
	3t5zaxDs7vP2kjm8nbQcXT6ai9EZ6z6RP2NRrEon1d5K6x91qosC+b6LV+z/EXwlDL9estXmJmc
	G2iuV8BiodcPtvLRErsIXQnMw/WI80Yfl2gVzRfcTeOdm8oR0mH7PEi+A/o80Qd7ovoSyjUldfv
	3MKNtsDwNc7Iw9uOHjXHu1GYB/xSHQnPAS96vpsYCDsgnWeObt1QXsnpojq3MyAnooaF4qMqgPj
	PE0WptN1iQvpHC5N/ZOSYfOtqsILYMdPpbzmId9e272CbojNtK6spmvXM0IK/2gH0am+t6wuegi
	+v/NbsKkrYF5LHcaomr15TpVQrgry6g8a15Aa8z0iXtOrPGrB/bBKkrXv79fIV/wA2wF6St1uib
	tzQWsZuvtpJDWLF/zxb84u0H4ArYY+LC1U2QlrtlO0qQXGdAga3/xKO+MGUYpiYdqvyvztzB4Za
	1Oh3jeRwQjJWoWegAxfHmry12pYj+sFfUpPn80F5wT5CCA==
X-Received: by 2002:a05:6000:45c7:b0:49d:7da6:7d4a with SMTP id ffacd0b85a97d-4abb3956500mr50381566f8f.34.1796206075036;
        Wed, 02 Dec 2026 02:07:55 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:53 -0800 (PST)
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
Subject: [PATCH v15 17/35] crypto: amlogic - Add support for A1-series
Date: Wed,  2 Dec 2026 11:06:56 +0100
Message-ID: <20261202100714.115460-18-jnieto.alaber@gmail.com>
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

This platform data also can be used for S4 as fallback.
Tested via tcrypt module and with custom tests.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-core.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index 08d89db14788..3a6bac10bb04 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -298,6 +298,14 @@ static const struct meson_pdata meson_axg_pdata = {
 	.support_192bit_key = true,
 };
 
+static const struct meson_pdata meson_a1_pdata = {
+	.descs_reg = 0x0,
+	.status_reg = 0x8,
+	.setup_desc_cnt = 1,
+	.hasher_supported = true,
+	.support_192bit_key = false,
+};
+
 static const struct of_device_id meson_crypto_of_match_table[] = {
 	{
 		.compatible = "amlogic,gxl-crypto",
@@ -311,6 +319,14 @@ static const struct of_device_id meson_crypto_of_match_table[] = {
 		.compatible = "amlogic,axg-crypto",
 		.data = &meson_axg_pdata,
 	},
+	{
+		.compatible = "amlogic,a1-crypto",
+		.data = &meson_a1_pdata,
+	},
+	{
+		.compatible = "amlogic,s4-crypto",
+		.data = &meson_a1_pdata,
+	},
 	{},
 };
 MODULE_DEVICE_TABLE(of, meson_crypto_of_match_table);
-- 
2.47.3

