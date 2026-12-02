Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206259;
	b=HkY5jilALXrNzEw285JSoXdYZuS3U+ZdKMKiH+1yxJNj9gK89nkMeYfoXhALcN4ELSt2
	 FHEl3C3y5YZV9+lIlpQfm44cWx5w2PkQHbN+gv29gSABY08MW/rtXbMU48oRBB9OOdcBO
	 CReejYoCs7++IC26a/jDbzKqPqJHkSHA9u8vOimShUycU/e4xWoGoKcXkLcLw353qwF+O
	 HnySHWcx00fi7n19ocUAEP0gVG0vpV6Cqr7YSvlbNrdgrwb1E2tgLVDg+2SHvQQdrWjRM
	 uHNYz+vM+TwSm9LThRXMJJKLowytyzZ6iV878XsX0SnpFHqU6iOwb9szVFTrmByPgFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XZeii/VW214rh0vsKwtrU2Ok4yszGoZRil5bEJfNkjY=;
	b=f8EFQJRGGG39tqNj0n/tlYMVb1PzcgSVRWeZg6psE93zLMV3b3yS9OJKwfIh815uX2DN
	 gZXhsRRQTo1TGlr2/K+MVGQa+ymPwfWBy3ww2JcswHWqfSjyjeDwzsL4ZoEbosv00i74M
	 KXonmCSPmG3ldNDiIAWTFhsPVScZ7NLQCzfh9MRAb9YD1ltfvuDfJTr6qCidvYkH+QTV7
	 XLbmJ/EQQQSJ0nAA1/wNL0FEaSSSg6y6qMpSfAHbtmMqJTJNJOeRBLAo9hIrrBvqenPHU
	 bpVZ9lcV1DgS/1K0XMyS3idncXjg7aRdBfx6QzoSrniIPTllvVWit82NEp/gkBUhHOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="EfbG/G5s";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDED6606A6AF
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:10:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDED6606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EfbG/G5s
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso117827525e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:10:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206257; x=1796811057; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XZeii/VW214rh0vsKwtrU2Ok4yszGoZRil5bEJfNkjY=;
        b=EfbG/G5smTCmK0rLQxAzLRk3Ynb+Ue4vaD1AEtHN7fubgZreyJWw57Je7rY/bRtS0y
         50VfqTJRumoiIEmj6rtr4gh5yk9MGfxy7fZ0tmv+IlO8mQ75Bw8cAv55VI0nDooCfOO8
         /zGc5BLhid7C2E+L9iGbXi/WMfCsxXnJCmG5yoWRhfv9kFhco8J/0GQi2IzYT5/ZlF5J
         rR5TCu7v3dnx/I5Zs5l+r30z3uyZVo6CfIQEXLem9RETNjdodZEqVbRPhFkDUV6i7Q5c
         3zp5KmbvHDCanK+nMRV8GnWQBFw7DNCYdztN7jjzL3m2NsIm+mUOA0tr9BehqjKK7uUS
         TLOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206257; x=1796811057;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XZeii/VW214rh0vsKwtrU2Ok4yszGoZRil5bEJfNkjY=;
        b=bap4+XQI5HO2La1hFf3Sj++Whd8kIpk9ukRL/9e9GPAF3z/hfE+Q29HwBQfWyHp/+s
         Bzi8N8oqd2MHhiHkvQv9/5oWtP81rsy9NF9iTHrVoLw78aLEkwcONQqrbENtMdWVJ4a4
         82K7ifHoDOTfWnNnXW/RODPwnzEtXjTbRlu5IFzOiAvB+sXocoU5Sw5Ja570sNwBRIGy
         JYo0kuMtcfgvlJ46Oyduz5h6O3YZe83yGPVYB0aG4bUAO/Ug+o+TsquPogjXZNxoUaBV
         zry9hdbIXQNh1Xnjxxyt+r52nONbwvxdxThTEM48LhsoheOiF5CDPIfmgF6V56rQr6lc
         3WgA==
X-Forwarded-Encrypted: i=1; AL+hErFt2ExiIYQZYs2/DuxYcFOAE+AlXBfMfuHqLHnLnPExC/z75K1Wz2oM1EaAYhNSF0FtuwR6cNGKQW4eI0Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z/T5OxD56M20o8V/2XyTPg7Xdr1QKuXr8ove7KMF8OBuPcCetZJ
	UfGSrV+unD3HMI+Dvfl8PFsQaPBGklxHZsXlAiXhjguOe7YSvNlazTl/
X-Gm-Gg: AZFdTZdOvt3bTXcgf8kjPv8M0HPZa3T3grCPnlrCQyLHos997XiGhgQU8I+NNpXum4l
	MKq8ywsUBR9i4PKvdIVBN2m7H1UycYPcnPgITEfSA2AvUh/4+khokoX7ad2su0y+CLzWAalcWhQ
	d8oLPQukuuaJ/g8dfspKtdv05HXejuFy/+HmRlIknEmvYbf+Z+GDhZG5IE9M75dH4n8Xp/hcrpB
	cZeszaKWd+TU0BDvahZ1DEGDhiblZ2pKplCdyOnZjuRXg71lkes39Yfja5J5D+yik+MnzqqCZMh
	wevNzkxijPz6OrG5vJxsHjvX/7+9ofwWk5jg6SbjqLswLBc3xbh94l1b1Md2UmyLwZyojdDjXX6
	Ll+xOQchA/4BKfVZQ7ixodeu1REnUzdNZptue+dZTjep79ZjY2NDPulWajBdi+kJ3K2JfO+XaWj
	U0aAWoNW24pkh+0SdSCDHttBanAlqEso9dMo3BZFQYP7pNnBGB5WEeDB3r2fHJ5fnDfGlxbgs99
	OBifTrZi3EatDw1RXqKRB23axjdUhCZJ1k71GVOEBwNcIJSiP0qcpwnE4b1PeItG4xIt4JErNP9
	cxduamyO7Z1XTIkIBoJV3bmVix7jhwU6khe673uy0bLEPg==
X-Received: by 2002:a05:600c:e553:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bb94573c9amr560453265e9.2.1796206257201;
        Wed, 02 Dec 2026 02:10:57 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.10.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:10:55 -0800 (PST)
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
	Conor Dooley <conor+dt@kernel.org>
Subject: [PATCH v15 28/35] crypto: amlogic: drop redundant A1 platform data
Date: Wed,  2 Dec 2026 11:10:29 +0100
Message-ID: <20261202101036.116145-8-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101036.116145-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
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

meson_a1_pdata is identical to meson_g12a_pdata; drop the duplicate and
reuse
meson_g12a_pdata for the A1 and S4 match entries.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-core.c | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index c11d7d8250ea..d11319425d5f 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -305,14 +305,6 @@ static const struct meson_pdata meson_axg_pdata = {
 	.support_192bit_key = true,
 };
 
-static const struct meson_pdata meson_a1_pdata = {
-	.descs_reg = 0x0,
-	.status_reg = 0x8,
-	.setup_desc_cnt = 1,
-	.hasher_supported = true,
-	.support_192bit_key = false,
-};
-
 static const struct of_device_id meson_crypto_of_match_table[] = {
 	{
 		.compatible = "amlogic,gxl-crypto",
@@ -328,11 +320,11 @@ static const struct of_device_id meson_crypto_of_match_table[] = {
 	},
 	{
 		.compatible = "amlogic,a1-crypto",
-		.data = &meson_a1_pdata,
+		.data = &meson_g12a_pdata,
 	},
 	{
 		.compatible = "amlogic,s4-crypto",
-		.data = &meson_a1_pdata,
+		.data = &meson_g12a_pdata,
 	},
 	{},
 };
-- 
2.47.3

