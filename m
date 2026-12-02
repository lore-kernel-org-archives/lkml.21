Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206074;
	b=RglGCilKUfP7khjv0FSm/sZJl5tvXiGoj3N1nlQSZ2Kih46CSLAGD3atsMAMShPyhPza
	 MPq1BI/oE+ip7Ke6kzNJBdFiw3QLgRNb/+m267AkKhs6poWIUMkdE6IgLG4qbCffFwqeg
	 XCyNU43ZJL/5EMe/b/eDkJg6JMRAD5PWSjsgpEFeUNaNWTSqW8LoPCH0sfLFkDbPYgZmg
	 gk9vBjr9m/SaCUsKMEBn24yRxPoK9J20EytUU+taqh3I7aWlHCP9sFrJHcs61LDpEAiij
	 n1F5I6srrV0j6Um/Tc+G0HWx00FnHJJRFFPuE8ShAyRllgHP4P2V8k3yznfpyr8iRDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gx6IAGUhIBTgYnVBk5xC30b8qvjEY8GpKnypWNAZ4L4=;
	b=PcXXOUlEOmhN1McFkMA/Y15TwNFv+T6fl/Odvvtj96Q68Myg2i4g/S7sbNV1v1NNWSfS
	 1cmSsRGeW6iEq/OsBW8B5gOT6emjOp5DHe4YxJbOpouJA9hkdODamCubCLjBrAo789lrc
	 awWeLHy9Js2yuJ1c5wxbioqIPCcSqCW5sjgNv8pfWXhX5G1qlCGKnRCEtA/rdMx/gtqp4
	 qf5Ew+v19ZT3KlreE3wWu0MrvED6Y8CVwlKzSVPyZ28beZgVYlktWXwLEs4pDqGgylDGD
	 BRjopks30e9RdBqMuuZ1aNGj8KlUmD5Yb673OMLhQUtCgm/O5gaMQF8W1ayVNDxnDuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="h+m/q6w/";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 960D4606A333
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 960D4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h+m/q6w/
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so10862536f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206072; x=1796810872; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gx6IAGUhIBTgYnVBk5xC30b8qvjEY8GpKnypWNAZ4L4=;
        b=h+m/q6w/ssAD65pAgZnesQEgh4OSUWTlZQk8Q9GNFrkf1EWTcwThUtnTW4P8MS6wOj
         Q8MKPH7bs7dpED05FfB6A168Tmafn/D8+ygPq7sVJ58NryJhqI/wogLV1S6baR3dBL+n
         3hG+1hNwLQnBDI0n5ypua6Q+A9idw2DiJfGRoxnVbtUpDqFyWrdG6lQsfPY6AK2fpp8W
         T365fNRPXZZtmQ37Yt06URAGZVOnJS+H4WJFy02/+ltRMSL3fTrRNl0anmeZtdYOtzS5
         HI3B1/A9zGPDSkuhDpimmBOq/DQIeOrB+SJ5KCKrXfk5Ebe0wyn2gg+ubSemq10PuHOG
         AoGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206072; x=1796810872;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gx6IAGUhIBTgYnVBk5xC30b8qvjEY8GpKnypWNAZ4L4=;
        b=ncjiqEXc3jSylZL12UlSbvwbYqSYodESF1zCf1sC9kE0A1DKczOsN8TH3X9JoAvw9P
         hKtATeIn38jfeKRQr+U59Vflm6Xugq9HbRoJ1NceKCaSJRpDAaqZYkJAClBOdG5P0u5g
         R3EVS9Rjq4ZN3Id+g4L5ooKOB+G1H2pcK3IN5wkHl1AOA/SeLzZ/Zh+I6YfGr8BkFiiC
         2va1LZVKGr23lCLekKZIAHplj1iWzKZ6NooJr08bgO8rrxK6fG8HLK5lbbDvoOxwXVMH
         3ThKSmFZTW/W+AobjoN15ILGinm6xvoPkAsCELAQg+pT6551hYCd6XKkPDpGsQvhjEN0
         6UQw==
X-Forwarded-Encrypted: i=1; AL+hErG+i7RvIKFiUN0PGpBd9f3fwzcV2UM2oYd+e8Df4gkpID/TSSZId5VZvGyJe34rNpWMJ1POMyrYOi7sJko=@vger.kernel.org
X-Gm-Message-State: APuU4Z8aPVIW3SnN80P0sEKFUQ4ZRsYiuMSs61LP/fqa8hxNtnHH3lRJ
	j7ngWaGePO5gGH3u2ZkGoiDKbiSPjm4J+fGsDRxxudPThFdsw6xYhaQV
X-Gm-Gg: AZFdTZcncK3Ngm+i8vVi+Aopo7dKorRL9c1sahgT9zuOzQxeFSwxfrDQ1Mk3uWCs1Tj
	kQj0H7Hr+2sxfeNoFDM3z9hMqMo6d20MkcaotX80ikzKsyMvF9Q7ihbQflIAnAL3Dhd6UZ1blpW
	4JqeP7NmLEgVUCzXbq8JGwgPaFkc9oYESnYcDtuWkDA6YQBgs1GCN2pGRJg0JhYChUns2gr9Qqt
	VFchuxfq3T2TnedUdF+oVJmbu/KIfqRdyLrSFJhUko33/XbhgfSq1ByPcJ8fE0Z/PP57FCCKiy3
	7feio4ai8yOmTor6K+z8ckkmoVCqIZd+dBc8WfWroF4KuNVrtCffs1qNQQqCjJUyS3xwRQXBbqu
	NeKJuGYIXD0dHRBN+5g+CzBOuHXMIP5Mz3ssHCVvrpsAjCSb/2mhYrGIYvqhvmx6oRXyhPMmdiP
	51QUN33EWii55B2I83EY5on+6+oKGqphkS110O7/lgIbQTaH/6hRwTM4FGIEnr7tHuDuA6M7a03
	RKVcFuVVwGm56ve7rv2HMmyujCb/aawFVa8uIF7zm2NM9UegZPp/lD8YnSxzEmXAhEwaeqLK9ZM
	Kt6k8kiLXZ8ei6V4gsfBKJg16bdOdVf0sFiqLUhg8+P3PA==
X-Received: by 2002:a05:6000:470c:b0:4a7:557:fc0 with SMTP id ffacd0b85a97d-4abb225fb4bmr75333173f8f.32.1796206071949;
        Wed, 02 Dec 2026 02:07:51 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:50 -0800 (PST)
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
Subject: [PATCH v15 15/35] crypto: amlogic - Add support for G12-series
Date: Wed,  2 Dec 2026 11:06:54 +0100
Message-ID: <20261202100714.115460-16-jnieto.alaber@gmail.com>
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
index f530e238812e..0fb0da20e06b 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -282,11 +282,23 @@ static const struct meson_pdata meson_gxl_pdata = {
 	.support_192bit_key = true,
 };
 
+static const struct meson_pdata meson_g12a_pdata = {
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
 		.data = &meson_gxl_pdata,
 	},
+	{
+		.compatible = "amlogic,g12a-crypto",
+		.data = &meson_g12a_pdata,
+	},
 	{},
 };
 MODULE_DEVICE_TABLE(of, meson_crypto_of_match_table);
-- 
2.47.3

