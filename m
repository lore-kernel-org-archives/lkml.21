Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679732;
	b=FVUERZUSbATYFxZFgT/dr6xqpy8bCoT63Knath7V0B51KCmBv16vxDB5EUIA/d9NTlT+
	 rlzlFvgWXgFUsPefhCBq/EHOASX7xkJtk72k4oox8fNnYjkbzpnWuFIl3G10KvWHpYANJ
	 dx9HAwkKIelbQ3LTAwKF0/zofYYEPCIWXOaqSHhs1BeDvG7ViysogFOfGBGui9c0hEWPY
	 zbHmusN5C+YLKyzvoyWxGWHvattmnTOURhOpT0OroxX7ui3gZYY6e1i2+e/EQGu1BaiD/
	 rm5Z8lXERExSo3x/qEI2SmIh0Qg8ESz3ELZ67rh8VjWE15qJYr4ESLiiKStC1xvxDMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=W9IfXNLB3m+dEFu6ocMZ+yJVRf4y84326QtVhoQ9kOc=;
	b=b9oSvM71MP7Iz3ruvccvB6E3aVUXzzgWKWYfssXElF+B/3g0Oza9W0wDd7NNBwrqpQaS
	 R4SSpjLiqEOxsgokGr3upEPr/JiR72Z4EVwMasuySUVZpAx55xU1nr98tANLlcfpS9ZGY
	 jxoa5ZMkOeAFhy/yj8Cm1zCjfOrqsGb6Lvuw9rVjvoSeTizyKXCfEVbQDXs6NwqoQbYql
	 Qs/x/JjRC8SeJEc8fs3gk5YkwrTKcgcZgxY+IdhqX7ZKNCtEUU7JICATKCwJHixF5ZY2I
	 fM/RxFrb/a0QIr3naUF4AztU7dMl+I2jf2gbuhspYAKfBR0zK8Mmrh379w/1IZO+XTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NJlcf1ur;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D380606A32F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:42:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D380606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NJlcf1ur
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb606491faso23222455e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:42:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796679730; x=1797284530; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=W9IfXNLB3m+dEFu6ocMZ+yJVRf4y84326QtVhoQ9kOc=;
        b=NJlcf1urInezxL6lICZgeGu9a5CEKEbXbR05eF6ZyBnqkhQNKZJDyRDwMY3VC1z8Ug
         tWe5NP/MMa6jpapfw2P9a7tcQ2Bik4l8bE17qGYbj1eiL9oHkWSNj+aa4OZKfseepH5F
         i3jwOWqlirBotd5/Y0Va2QrK2X5VFdC8Qa8xPi18btcifrVxuNenFOdKvF5n+GtaEsip
         EvmgFMWIgAT7wWknv5Ibo6vc+I0/4EETGLuq5h3FQNGIdSrJKcPvi7ZRHofD4LupyFT+
         AbARdabN4U6UpklO8yxV2veyv2Bu+3uXjXMEovMX4QAHI2Fb3qO+cJAXjO13Txa8rXS/
         cQgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679730; x=1797284530;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=W9IfXNLB3m+dEFu6ocMZ+yJVRf4y84326QtVhoQ9kOc=;
        b=1BnGD0XxCrwR7+GPLrII+XrSqTs+hY5j88XUYnjKsqZUAC1V+no6Fdz8huDh3QBJ9m
         nlLlNL0vsFKZ+gD+LMLosMyKPbleof778hvIp/kRVLleYQlN/hSm2Nm6yCC0NnMi/WYZ
         f/I1ja6eyNreKjUfu3GmNZkJjzQ6lRtiQrH2iQ3y0DpvHzYXJ3rocTjNdCmfwtffu3n3
         Nn3YH8wuqd9R0D17lug9WEkZEiuKl3C5ROIKgwwFfBlRgm0BqdbCH/MUX6CDDTJPVAO+
         Za97urgSo9Gdm8lYKA9jVjWEhnI69DbjqS/SNzgvYc2Q/PIbpUgzJpDKtOUlNHWIiwY/
         041g==
X-Forwarded-Encrypted: i=1; AL+hErHhGtdFCQ8PdEgEPCdLyjtKvFMEEb+/AcVQ5MIFyVwz/ruDlpAVCj0t4d65SKDtZYgyBvNpibQMmBbUPY4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9YES9+KQPOpUopKASQ+OIS5AW0N/HJ4WQVjhjkHmcnCdrEYr/s
	B8UdVOdA5661VJ8E3CiX8f5WVr81ZDYKmT4xr+fSXT7o0fSKBrKubbTC
X-Gm-Gg: AZFdTZdS6mWomap1yo5gG2ZiPe1PHSkTo78XLaVkZDavQdbHG+A+ZIf2UU09OS370F9
	FbhnqtbQdnxT8mHAXjymycEs5qwTvO+gRNpbk2lQo24LzWAIbG0459B3c4zKhaFwtALrVrtO/iv
	hHRGe5cMnouvGPcb3ikDQMXHF3l4qoHt3no4eZQFZr+0h6N/HEcYTV/nMvTTOYlj2YXw+EhX14I
	s10qRunGLyAzJJ1O3v2Zxn2wcpd7L/QMirK9k9IQBC23fbopPg0+XYtID00CtzYREQE7vBbY0VO
	//9M+ks5UVrQWLJVJfaLF6FTU9UcX/XqESIF8Q8Kw1D/KVVRRkHp6HdvwcSzPXjewzDy19/5hH7
	3GXGTx29I9/4gKpj/SQ1V+VTlov/3Zz0SYKhlQl7NcfTnMHgWbdrPHR4tvh2GFu/063g3AyuMnC
	s3PaqTjdZNCc3oiQ/SF0rsapd877iPIyn7DQa3dWxXoaNIWpCwW3n1+FfYLei67IGHJhfEtn8Of
	DQzDJlQGO2aBl6PLEJqDn3kLaNa1kZ/uUycXfkQcRYqM+/pCGDBBgUscCZVe9AAjqhA3qcZ7PG/
	nqtELllA9ArqyoE5adC8JvxKIG/PqfG4Jh1Ou1G97W0S0rhuroqkWoQjVIYoM6myBuyjYf9K
X-Received: by 2002:a05:600c:4f84:b0:4bb:6752:8400 with SMTP id 5b1f17b1804b1-4bbeb8d0df0mr247441775e9.17.1796679730368;
        Mon, 07 Dec 2026 13:42:10 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:1396:2b87:c9e9:eea6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c3b1easm19507385e9.10.2026.12.07.13.42.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:42:09 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Tue, 08 Dec 2026 00:42:04 +0300
Subject: [PATCH] clk: mediatek: Fix memory leak in mtk_clk_register_mux()
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-clk-mtk-mux-leak-v1-1-9ae8484523f8@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNz3eScbN3cEiAurdDNSU3M1rVMNDAyMjAwtTA3NVACaisoSk3LrAA
 bGR0L4ReXJmWlJpeAzFGqrQUAKKOZ3HQAAAA=
X-Change-ID: 20261207-clk-mtk-mux-leak-9a0220058750
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Laura Nao <laura.nao@collabora.com>, Chen-Yu Tsai <wenst@chromium.org>, 
 =?utf-8?q?N=C3=ADcolas_F=2E_R=2E_A=2E_Prado?= <nfraprado@collabora.com>
Cc: linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

When a mux uses the hardware voter ops but the hardware voter regmap is
missing (e.g. the "mediatek,hardware-voter" phandle is absent from the
device tree), mtk_clk_register_mux() returns an error without freeing
the mtk_clk_mux structure allocated earlier.

Free clk_mux on this error path.

Fixes: be8999925937 ("clk: mediatek: clk-mux: Add ops for mux gates with HW voter and FENC")
Cc: stable@vger.kernel.org
---
The same leak in mtk_clk_register_gate() is already fixed in
linux-next by commit 187ab4ed5c13 ("clk: mediatek: Fix memory leak in
mtk_clk_register_gate()"); this is the matching fix for muxes.

Build-tested only (arm64, W=1); the error path was not hit at runtime.
---
 drivers/clk/mediatek/clk-mux.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/clk-mux.c b/drivers/clk/mediatek/clk-mux.c
index 5f4b07e7c757..d4c23a8ec510 100644
--- a/drivers/clk/mediatek/clk-mux.c
+++ b/drivers/clk/mediatek/clk-mux.c
@@ -290,10 +290,12 @@ static struct clk_hw *mtk_clk_register_mux(struct device *dev,
 	init.parent_names = mux->parent_names;
 	init.num_parents = mux->num_parents;
 	init.ops = mux->ops;
-	if (mtk_clk_mux_uses_hwv(init.ops) && !regmap_hwv)
+	if (mtk_clk_mux_uses_hwv(init.ops) && !regmap_hwv) {
+		kfree(clk_mux);
 		return dev_err_ptr_probe(
 			dev, -ENXIO,
 			"regmap not found for hardware voter clocks\n");
+	}
 
 	clk_mux->regmap = regmap;
 	clk_mux->regmap_hwv = regmap_hwv;

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261207-clk-mtk-mux-leak-9a0220058750

Best regards,
--  
Alexander Letuchiy <asalde.le1@gmail.com>

