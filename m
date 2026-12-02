Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245958;
	b=FmOtijZW7P2udM1JftQwLMyzH5w3lJiSR5EgTiy6xoxxlYY/TpRxLZ9TfXVgBwsA5gtp
	 hNygO1JwXTS0EZTxbRlsrCsLjn7LFroM0LJuteHB7tFvI4JbyHK7a+VRhFDpN0h2OMdHI
	 DE7pI5DwwCDsmiL8fmj6H0TZRAatgC2TS3BkGiQInIFuz+461bJpDeAsOXiut/0HsR5p7
	 HlszB6q5NhlQRVHr286Zinl0epJEJsAT7jaigfGN957Lu0DYfvPfwO5jWdgoRvZzMkf8q
	 5DKjiTbgaPwaC/AVxpAwLZ5O3HkRp5xnfD2USab9+3WhQK8iVoU8KB2pyw1DItG3l5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t58WP09Tlz4mBXGlvClXA/QZyULDSbmUuJipiAF876w=;
	b=iEM116jdu/odWnf3eawKrek8EmmDXVWdXX8UynHVyhBekk/pK9M57ADyeEF49S14L2bP
	 CoYMOKchjdjVNmsNN1tHNGGD0+4KTM3+v6aKZeNAAUHGyn9/b63lWSoMZPSLM0TfgY5CU
	 MPBW244sAL1MFy4piCLSB3ij03MuT/4PhKB7izPbDNgkuoEyVBF0H4N3yCw1IwBx7X6Q/
	 WzFv3e2pggGiQ3ekZLCMH1ftrGDulvmweIdtg7LDeq3hFXx4Fj4y5vyDb48ORrzihMI6m
	 Knq/pOsLBoujRNnc9qoSkGfo1MAKqwcCDWibU1rPcWtdICRQckK1PYaNaaP8yL83YGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="v3a5q/dT";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFE65606A335
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:12:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFE65606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v3a5q/dT
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so142240885e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 13:12:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796245956; x=1796850756; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t58WP09Tlz4mBXGlvClXA/QZyULDSbmUuJipiAF876w=;
        b=v3a5q/dTK8EHH/XQY06K5GMh3/zXP31G2RSGDGhszsm1KLHZHRc3fy1WfedUT8/yva
         Omdn/kPFWdvDLZ9jsLWXsBevoAPy+tVBgXFsysa5EEL8UOHsduu4m+oJFnby2Qcy7+7w
         o2LRDmpDHc/Knc2bQBHSefKPD+/bHbTOublJK85Z7EfUqm6e9ouYs0b4U6OVnlNHkED9
         UZge514Z9ADopEMJRwcqJx6lOqZetawLoPdH/Og87wx+wYSaYR4jCfFBMBJJnJkpVbV8
         cPpwjSoXbM1kkmqL6p3EvmLWPdLkywZa/iugRLmfrdlENSZt1NGZpr+Fun3O5Kl5uQCD
         WD1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245956; x=1796850756;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t58WP09Tlz4mBXGlvClXA/QZyULDSbmUuJipiAF876w=;
        b=OSFiw3bFvrkNEzKVWLMzyyEkiXb7vsHan40fpm7HUM3TA1jp6tLoSoTfasGtagccLY
         vuTIe5ycujfdGAFt822O+CjE78xQt+xKgx8KsXjL0UO9vA0lrReQOcfQ5AkZBAAr9wvL
         pl5AYOPoUxO0SZyIMijt7zX1iSLLeZdjR35/frHNb9YkNcOGUfYCCpem7z/XQkdjEqV2
         O22N+lCvNr+7ZBl+dUfjgUWEKJpCLk0OMcDb6/ij5qY7IDHssZxGEcs1yK0dRFdyY+nu
         Txsr6Q0IzBjI6jadLTVeWi57+8FuP33sDuPmmKOyt0gqEmpel7Yt98Y1KD2i5FlaPBDY
         vktw==
X-Forwarded-Encrypted: i=1; AL+hErE+pejez1pALh4LAZYeZo5kWeULqKKmHZ85swQSol773YuEc+GbqblLLC9myrmfzLp6/Roc94SvP4luwAA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/SUTNbTQTATLiOPLd8VRb2UeCm1Sk9lq83afXiwQorWnmrC8Y3
	rd55jFpndLFkm43sfWahDoOEhjhXGWv2jJGXO+PpS1U4Vspg0mYyH0Ml
X-Gm-Gg: AZFdTZdnjk0GZsPYCC/aMRTtgL6ej0EG0yIDnPRLTiRLpTjpXo0M+qCRVOWh2gdQFfI
	+oQot61Vlx+ToL7bC7Gs1SP0n5L5anvck9MJfTekuQgqHKkiTs4rPa+CBVrM/iK1bWpSAarvBmC
	Zo9es7aMwfi+qlzeufjcaEYblHvETx4LhSVVYhr0dbacIyeXWPB+AzqS8E61Nn99K9kv+T1eWO1
	yJjhFmFBiCRL5QfE8p6VwfXG9f8NCf585dlwiwbsnFPatRl3Fppwz8kTf14+lN5HGnMTn0gZGCV
	t8D53zkL9L5W9t1HEt2OD0EK6ygvoH76kDBs5hqupD1BeBMeX8P+emZFzdkBKz4YCIyrTe4lsoI
	hv4lmga6qdnrtL6kJl+0kZV8uaCcoW9F0qdmN74kDl5ZEEdwF+1VsS1/gMo2Z/nwEOHiGl69UVr
	122d2IUEFVoGhiHURs9p1rUrl81b8w1XUKkKkD4uv/WphF+e1acZDBj+VoJQ7CYFs+zdBZvF3Dy
	gQfSjEPwRz7cTlqNWhV2pm/Aoyq7nBax86WWRx5JBJTJO40P6TiGsKYZchQWHKvsOi3GqZk+HWd
	TPvGFENOgZm8lD2UyM2ik/LA/97t0NhkCCkhbMnj7iKWMeql2ShFl8mhtVPPyqFKnp8/k7e3tt+
	GSmuIL9Tz1wS9o+vlDf1DvbCg2hTYZUJZzkwpVYGCZvRUYk2kDsv66lQYlUI+UQ9bFuvyW4MkVG
	EGifB7iWSRlgZq
X-Received: by 2002:a05:600c:8709:b0:4bb:d24b:91da with SMTP id 5b1f17b1804b1-4bbd24b94dbmr107202405e9.33.1796245956145;
        Wed, 02 Dec 2026 13:12:36 -0800 (PST)
Received: from romain-ThinkPad-P14s-Gen-5-AMD.tail433d9c.ts.net (lfbn-ncy-1-251-132.w83-194.abo.wanadoo.fr. [83.194.94.132])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00704ebsm15576725e9.13.2026.12.02.13.12.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:12:35 -0800 (PST)
From: Romain TISSERAND <romain.tisserand@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Pierre-Hugues Husson <phh@phh.me>,
	Icenowy Zheng <zhengxingda@iscas.ac.cn>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: [PATCH 1/3] dt-bindings: vendor-prefixes: Add Shenzhen GPD Technology
Date: Wed,  2 Dec 2026 22:12:31 +0100
Message-ID: <20261202211233.3024959-2-romain.tisserand@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202211233.3024959-1-romain.tisserand@gmail.com>
References: <20261202211233.3024959-1-romain.tisserand@gmail.com>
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

GPD (Shenzhen GPD Technology Co., Ltd.) makes handheld game consoles and
small laptops, such as the RK3288-based GPD XD.

Signed-off-by: Romain TISSERAND <romain.tisserand@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 0c94832f4f47..821071c54fd0 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -702,6 +702,8 @@ patternProperties:
     description: Google, Inc.
   "^goramo,.*":
     description: Goramo Gorecki
+  "^gpd,.*":
+    description: Shenzhen GPD Technology Co., Ltd.
   "^gplus,.*":
     description: GPLUS
   "^graperain,.*":
-- 
2.43.0

