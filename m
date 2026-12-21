Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797813965;
	b=enT5+DCdoRIxojIckc8RVNWJYU4EBypLUNxi+r5o9PCgEWuUbnVkfvQF7plMi8F6n5zI
	 6WcMwOK50Xqec9p9w9gSs2rjeh93dgq9wZo2Qq5wrE+5q7anCKMgSkojFr1JYd6I5/TuS
	 sbGyon3jJSrm1bewbfZEq1DOflfLcQOBjUW1WDhzn+fMt/rYMl9DSuWFxHZwD0NvX5ZXw
	 aHdcNYq/TUF/aGyEccuVkVYN8fhQvQopgmBJUOMeMkmpqJigbeIURE04ieLPkHLtOWCat
	 gdj7XoZPEJu+83IGLmuxRUtnKDTqSFcUfxsaqAz76PX8T7sPeXorzNDW2EgFgnUnCWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=OFx4TEQ1lfAHbAJqd23XjANFT7byCo1Khk3wVKjNedw=;
	b=q8OCGgGENjkufnfDWKyjYmuljizQLFpFKrTxOON9BB50MQq9KFiW9GTTgUjzLNSROlxO
	 2mSzYsDhdkHDNUrnsLGHEgkdDvMUMlyMzZ9gdjApsCzakBd6uRfKypIe93M7y07zvwLMk
	 AhWGXZXQWKZa4i8scS5Mghgl2Opk6nEziNJ/wYOP+koR606Qk8O4GThV+M+/iI58hdzQA
	 tIsdJvEEAZz8uZ5h8rJdgZLuBVUBjiuQEJuo+ZCAxb6SH2/s2eC4F5auE4CWTuFfw3FD0
	 Cv9PRGyL9sucG8h7/tFx7v0b3R9HIzwuCws8Q3Vb16OwHWdB4GjCncCnJl8JAeh0ZhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BxXog2j9;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71F46606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 00:46:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71F46606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BxXog2j9
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so2488472b3a.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 16:46:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797813964; x=1798418764; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OFx4TEQ1lfAHbAJqd23XjANFT7byCo1Khk3wVKjNedw=;
        b=BxXog2j9fMTCUfM+ESsAMhF1jrDDT4C+qqWcn84cu8CUM8hOwOCXVGcuKY+IKQCchG
         +LCF1rQHR1naDUn/e3e2n0PgCZUz5BOzMyC8SbSQK2LZ4t2RbUyXObIoJsvxll368Kus
         gM8am02f484wIgtk4GMqekIvBhyJ/eD4OyJxqRNUO22slL5GErJLDjgB1itiZBcqO9GM
         vVQHGM4K5AK/Txp+4eRY5klNtSj3KjCeeanGdhybFLtuE7zZH2gjqANVo5Wsxp7CobLT
         ZcSmxTINoPORena5dKsNJ9nJagvPTsanI2oMR7MYI6U9PmgWARXFBW3GRvZj1Nil60Sg
         IFJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797813964; x=1798418764;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OFx4TEQ1lfAHbAJqd23XjANFT7byCo1Khk3wVKjNedw=;
        b=0N27wojkgqLZrDtuzCNz/EEhmXdZUWE7tvGz6QENm/eBXWBa4YwLZqAL4bUfX9IV97
         6XSLY19zh9wnHxY10TbIHx1gbs8ZlKjpuYQpltuIpm0ddc3pMJMXz3fiTULewechlAwn
         d72i4V2KF02KKFWf5CaNFhhKlsIhJyV0KdloGiChjojF53+CBde8T/pdvRV+21AKscvz
         AAgGV0xsdSPECiivfuGhnlGOBz5m6mMUZIAAL6eukFEQK/2hV3Y4bU0K77X69SBNYeY5
         7K1Hg2Pij2dVSaZRTxCOxcRzvc3usXlOcyBzAZQBhKGWj0SJOnYRgL05kEy6NUfLGNc+
         P1cQ==
X-Forwarded-Encrypted: i=1; AL+hErG26bCyksD+CdsvMlwuoT3/JGyNBWyV46leUNf+WzxaM4MhszwdfUhBYo0JTWpVaxuaIj5LqpTvb1X+h70=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeiuyCgvmL3j0d7qfA5BnpwYBOSmGiKGwmHRmZ4byha/8za0qW
	qNqE5i8WBiccVlBFxkeLGFIdZQovcj+wewRY5SwKDr84BkLzvy6nkml016a+mi12
X-Gm-Gg: AZFdTZc9MC7MBpokiRe5FwZA8CboyOJ6rbUu3sWFxzGoB2j8mBnSfJuxK+kfq0Rr9Wq
	bgrGcff8TMZUc3EPlqeFr+8Yw5unNSJ6Kym5sdF21P4ZBlBe2w60tw+X9qG97EHX4W49V9X2013
	B19e/cZmzmviBj+c3ucVs6axU9Pw1313GHhVJ5DtH0i3hXpGl4xC+3nBf5CvCAbtNccLDIw4LQu
	zWZpM1BVqkAde+a8aoEAWRmuuyJg3vGzmAj/AmbU/uaLCrwk95X0GB026awdCOJOuS1qQIEvWgG
	GwgIRXYvNUCv92nJuIpTVzQjawcnass6ukm8/cFBQHRU//hKk0+P+SvYEV7NInNpICyhoFTRrhg
	YJ7fu2o2dfIpMmOgwq7a/G0/xkqP6eYKdt7XZWj8TMJG0AsP/IVEd31sB0CumapRfnH2q0QFtZM
	DFncd+Bg4nxRYfOEwIeTfGkEd8KUkJmyh/yNrO+ez3i4V95AB4s0YI2xyVE4L1QVkhmGEQ0WlzQ
	y17gj+2VqybDLIKDhol+2p0To7aKO5pe1HtAPltXI6M2OdJFjPtRGDfvcPLIoGrjXdn4m+MzYZC
	43WCdXdpy/Hb5sUCBEUhfLQ3CjjPhR+64UUA74nxuA==
X-Received: by 2002:a05:6a00:1701:b0:8e3:a9c5:4877 with SMTP id d2e1a72fcca58-8f246de0a20mr3956632b3a.51.1797813963761;
        Sun, 20 Dec 2026 16:46:03 -0800 (PST)
Received: from archlinux ([212.192.12.80])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm4023698b3a.37.2026.12.20.16.45.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:46:03 -0800 (PST)
From: Mikhail Kalashnikov <iuncuim@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Ripard <mripard@kernel.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] dt-bindings: vendor-prefixes: Add vendor prefix for WalnutPi
Date: Mon, 21 Dec 2026 08:45:31 +0800
Message-ID: <3cc7f62fbe7a2e19d7d9a777da87e1e8018834a4.1797812116.git.iuncuim@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797812116.git.iuncuim@gmail.com>
References: <cover.1797812116.git.iuncuim@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WalnutPi is a single-board computer brand of Shenzhen Lingyi Electronic
Technology Co., Ltd. Another English name is Shenzhen Zero One
Electronic Technology Co., Ltd. Add its vendor prefix so that board
compatible strings can use it.

Assisted-by: OpenCode:DeepSeek-V4.1-Flash
Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93..f1d53eaf9f 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1887,6 +1887,8 @@ patternProperties:
     description: VXT Ltd
   "^wacom,.*":
     description: Wacom
+  "^walnutpi,.*":
+    description: Shenzhen Lingyi Electronic Technology Co., Ltd.
   "^wanchanglong,.*":
     description: Wanchanglong Electronics Technology（SHENZHEN）Co.，Ltd.
   "^wand,.*":
-- 
2.56.1

