Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916871;
	b=gqpO1HbWtTDqScNJyYKGy4z86soLbjqPBG3Px+bIgiPJ8PkL1y1WZw3CGwooJbfru54e
	 F3ZUjzJzdwPiRdAU/yWNnZ/ulSIzmoZcImt6nzlJ+po9SqBkgp7us2lbMc8FNfuM8brSk
	 e62v2lMHxbAbJLQrraAJinE+3DUkmcLRWXKoFueDH6OJwvbuWjz/A5UiCOdRvox4FK8EL
	 ws7kzYR/90R9ZSbAJeOzW2GRnKntsWoL2JRp3kyeFir0VHFmRAjwSol/WI6l5DE7Gi2bz
	 QOCBW53Y08os57+xlUu6VcCYv/vbOWmwqA2yuHxWDC2+siXKjxTKfnhnyCrGRaTTLfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CO2OehO+5ukGxVBqAilLlGztiqABcKtJIPKEI6Pc8UI=;
	b=wTHw/I1qrkFOoVFg4vNoUsIMShB7OldDR8xVYK7zPWr2aH0KfD0mJthwMeox3S8k8bZh
	 t9BbklByFqHzQb0Cd1yO5qqtm1avyFEeSqw4EdoQ+l2w8OzvyM4g740wgceEvYOHqzGjE
	 77ihkC9PFxT9sFRpHHJi9XwvHQZ+xLHghYh3AluckO8o981j68PVCvydgmpZrUYrDxgEj
	 ripYEyPyfEvOeCasdTfj3vppN7wWJUwRKS0ufD8/rYGb8pTMN+EXFNEWNR1SOIg2mpOs5
	 c3IL72fZRdZxzQ7QrVN1QhZLOVN4TP85HphgijohrNAF/uvebZ+o16Z4HcoNXkdWGXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RzWDZk+H;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D432606A68F
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:47:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D432606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RzWDZk+H
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386ab9ab619so13392919eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:47:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916870; x=1796521670; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CO2OehO+5ukGxVBqAilLlGztiqABcKtJIPKEI6Pc8UI=;
        b=RzWDZk+HVzvXelySWhaMfdJjf3JVHKZTRoU6JbjBUEW5yEn4gQkEgmbJaxCb18yWha
         udodoAgniuJEEuOSC9qnR7w6g0Rf1JIZptRTky3/Dpsjd9cSJRfmK8WNBsG7RFpJwWQE
         OjH5wzyy9D5vgY6V+WUV9rK+O1TfDsYYJxd3HdunFTm40JHzlOdqoVZzFl8DSVGu/APz
         b5s6nImSfQK1uwJK2K9OWUvkmmhF1x9ekNvgULjDJWVo+Mcjqu8ZYrWnPNXMxyzyaPNP
         tsN6F2ni7D1+1ves58ChojMbccNcjSJTxGPEZ2YaXLy2h0AgmwQT86Qyew/DEbvEVlN1
         cBgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916870; x=1796521670;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CO2OehO+5ukGxVBqAilLlGztiqABcKtJIPKEI6Pc8UI=;
        b=ZDQuP21/G+MfTHjpeIKk3GsT/A19RpMBVPh5IrttOGQ3ZuQpgDIOMsK4M01v37vEMD
         QfClE4Vbr1g59jvCPYfyEQlWOmGs0+ap07ZVg2aEbMM7IAsNsCSvQ2O0FFqnaIvIyMJk
         F2PFatHtprgGQW1snYtBAIyRiKjnT5S3n3puBzr6dPL/DJgib5UPsHIQB+GkFjfMcroU
         mFklOuvwpOye5MGcBTgNhQzwQpbABghTbE8BFQ8YS6KGoDExS2WFI7ZDrVzbosU9/kJ5
         NIUEyi0dlWcwv9RgDQV79bdnpY5CN1qzpqkuMKuN241DdxTPoWYUfHvGKXJSHo8RpXu3
         rlKw==
X-Forwarded-Encrypted: i=1; AL+hErGFUynzW69HmumURcGh3xfNay2ep/wTFjohd1D2SyPon0qmQ/MW9iO1dpax4VpPLw37px1Jt1wvLfgpfX0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/PAanS/ITy0U4ETVs2nWnXf7YjXy40ae9nOD8A/HRy++j1xk37
	n/qNpHUU33a+7ufuurydVI3nprYMCvzx3SEXvAzZf46UulSfVr5kQXkg
X-Gm-Gg: AZFdTZeFSfLimtGxEGKdXil2L9Xmkhj9lXEAZiUp21TTt8KhQF/JP3nYVKYDn53TfVE
	Q3RFn5Nmi5fpAX7VdU0Z205nYGJDmFCvIBBNX6WQ7MOGM7Q46BA+4RRTNIhINPYaVlePzu3hQlr
	5Wirj/LzKwL1iz/0TpllX76W/etZ6YnBSAknYsLTar+oWnzwmqs6g6w1mE1f0KePpC8ykhqOZAa
	Ds70oSdrQ5UGIn6UleIaHbCn9hodUcfjYxQq48IWxa7qnUCAkFFVKBfu8XtlG/oXaoJvAGgZhKb
	zwgjpZYEXxD546EJDy/RrkMA7vvvnydF+KsTGKS0n5pNu2k9iM9H3H8rAUGSyB9jfsKDKh6GKNN
	Wb5oefxh/nlzG78rNSZ9OcmEsXCtfycrGXJ2pEbzEFKKsaTw8nw0i+jLtT3afB3GQawnspCWmCy
	WlHsHOmjrnYykI3EUCi2khxpJjnEv4M1naSkCNjX8x0bldD4a1a2zfxFCeAEbdyWQjnWujXeNPa
	sO8XTlJBBmZ3vsn99ZHa8+1RingCfKYmKZ1ACNXXZjpG6x4qPx+R9AWvxXgl2kelvWLK/dVzHQl
	u7Wr1x2qHvxeRN6QuhdmynP/AXWNGYpevGzNd65q5OpelMt1pHBsiE9QXxxKzQU=
X-Received: by 2002:a05:7301:5093:b0:36a:31b2:8643 with SMTP id 5a478bee46e88-386992b3f3bmr24948499eec.38.1795916870224;
        Sat, 28 Nov 2026 17:47:50 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.47.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:47:50 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH linux-next 04/33] clk: mediatek: Pass node to of_platform_populate() in common probe
Date: Sun, 29 Nov 2026 10:47:16 +0900
Message-ID: <20261129014745.3375923-5-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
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

__mtk_clk_simple_probe() passes pdev->dev.of_node instead of node to
of_platform_populate(). When probed via mtk_clk_pdev_probe(),
pdev->dev.of_node is NULL, causing of_platform_populate() to populate
the entire root devicetree.
All drivers which use populate_children are probed from Device Tree,
so the issue is not currently occurring.

Fixes: afcec47eb847 ("clk: mediatek: Add child-device population to probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mtk.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mtk.c b/drivers/clk/mediatek/clk-mtk.c
index ab1adcb0085f..604d3a7d21b0 100644
--- a/drivers/clk/mediatek/clk-mtk.c
+++ b/drivers/clk/mediatek/clk-mtk.c
@@ -612,8 +612,7 @@ static int __mtk_clk_simple_probe(struct platform_device *pdev,
 	}
 
 	if (mcd->populate_children) {
-		r = of_platform_populate(pdev->dev.of_node, NULL, NULL,
-					 &pdev->dev);
+		r = of_platform_populate(node, NULL, NULL, &pdev->dev);
 		if (r) {
 			of_platform_depopulate(&pdev->dev);
 			goto unregister_provider;
-- 
2.56.0

