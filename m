Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436234;
	b=JaBt+i2bf9VXSb2oKNlkM0bpPZ9CPrjFmbZimohcCm0Ymh0ihdxfFDjFXhcb1bQCh8n/
	 JN5otMHDmgM7XXbk13jFZMrHWFq8OOgTqyNsO9Z97BDhdy91MexBnwShRjWYC6CE7Bak1
	 hvIRt4p7KS2OfT4ODfAYNUqvI9Ke++smMisLv5jM4DTsjjOjp8pUbu7O2fdp8toKJHJyh
	 fTSYrjMnchtwFsZIDJrHhQbaJT/LkINY6v4RP4uCo2ykuuQ1EZzeMvmEos3q0ujU3IHZH
	 GYaRLrQAZHRgA/wLSuxsVatZSynuXZWDu6ANfLkz9ohpYnY0B2BTSpoCCZJ3m0w3b4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RasVRzt5BSAwU9nANSyfsH3MNXe+l8Z8yVQSBiyQGz8=;
	b=B55pmSWXfQTrvvca+fhe1UVzh4GZNb2KSbG6o66ly0v9MW7bTKpiMWUpNM+RbwMaH9og
	 5c2k69Rvo7SNp8ZdlNAx3jS+7+lEWBRgK72WtYms4h9N6ueMFQ8mn2k4JINt2HEQdtspd
	 Iy7Y7T9FjMaYjAZjn5afHF6kPkbIw6/inODEwnEKpTFnXtuUe2PtvkKoZ7T/wqJmvfCrv
	 CqjaooCFJM+kjbmH8D7dtuiM2EJ/ecd5nUQ2ONDfB20UL9aA8sz5pd5w67YklpNm5+Ovi
	 R7wTArWHDnuyLPhCzPrLVaGZRTx0OvUjHAWTuUBN6Z+LP1JaGr2C6TWhpbr5usVKGWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tr7112zU;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D960606A336
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:50:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D960606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tr7112zU
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b03b687cbcso20727601fa.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:50:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436233; x=1798041033; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RasVRzt5BSAwU9nANSyfsH3MNXe+l8Z8yVQSBiyQGz8=;
        b=tr7112zUsk82Yusck9iUqASOkavkXbtUjJFKWcPDaUF+JUQdumUKocXfZ2V2a/QEOR
         88UzWS6Imn5EFP++/D5mYBCANyHwo5AFlcij8a8c0CRt/ylR/e03L27n5pZe6dGw2grw
         mNJImlVl4kLLk4aH2HyXUNvkTg2LON4ie0UwzFTQYg1GQ96Cvi4cceuIYHcKw6e5IWfh
         0CHXq8gF7fO7LBWrcmd5VPjRuaWISbwdWMNmaoa1aZlCqBceVqr/NLzToc5159ymcjYh
         +dxqcdoJMF+uQ6BjSRLjqVITcCj+frl9N/l7Nm4MNyJnL+kaXHlEopt/zVyQp9hol47U
         Jx6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436233; x=1798041033;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RasVRzt5BSAwU9nANSyfsH3MNXe+l8Z8yVQSBiyQGz8=;
        b=OwTfsdV3X9qipNp77IIeaSZKgrqKcKRU8iTPuQLUikNgxFR/oY7en+eLP931Hp/yiZ
         G4a/fL7wFmUFPFe6KTV7+HbhJx4u9eUbwF+1g/CkzjLop03t0pJEyJYXQDQCaC4h+R7S
         mRGW+Dhg2gD2bDNvlncBPyQrtCY+foU1UfgD6w2F6YMFortbd4HvzRDbrQ/swgD0MuSb
         Oz15BpsfRmLhRWQN+lcZXg+ReGZ9g14DChrHD2+8vq1MuPxASrVEUn1UeOwLcoB+1VOh
         WlH5znfAAN4/EwjedEB0ETjxeaNFyQtHN2nc/+rpGlNEf3YsHQZvp9EFZVAF4qCyOKVv
         iQHg==
X-Forwarded-Encrypted: i=1; AL+hErG2iwYtr8SBXYCCd3MVWwZvr5CoYSbRNwzFxZT6I0ym27eeNkFQdeWvE1kgYrZD7b4z2tNpKNc2zfTfCFo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+1Wn8/vj4W16JInJsz8bHc3/Ys+srRnR8e8zF2XWrLB1/9M2o
	PlGImSTooSgjyJbFQGaw3UT1E3dCUNGMBc0FHJH+AninOwqtYmsoK74p
X-Gm-Gg: AZFdTZcBgJ86+AFZIJRt5Up/hKs1RWRvUIRt+YM95Df6G7SyQCl6gmZQ0H3x79hYYiy
	AyQ14DCFye6NRRr9CqiJxmSWPtfiJ8WUmOGmKf/Z1MMRnsdC0ATmmTI38hx/Ez4bbF9hp1Tgt+e
	iexRrOdl6d4ICEtMeInyjBspuZRuUC5r71riE3xVzCQQiWcFQWbP5Kevj/lznb4QwkW0Z1y2J1W
	tVuiLTqdm5b2TjSwdmVk+pcgxXpge2I87WpCMzv/FfamBmYQs9ic6UQumMTu8c18uEi3SYaWxW4
	LdC5sayed64aCzJVAQEciY7oGqHVpL6DHt5WyJWgoMIfehZ2QbVIdDEEwT1KgL6IRTb4O/P1JBe
	+o54NBt7kIItN3qhEjQrtwRj5p3OzN9yQtOyH4kK+fvkCs20uI4GtaerjIvny88AP9asqbnfiVQ
	RrYumCm2eifjKXqqb1pBDl9Dyr4DnnhCrLQq8FKoFUZtKNoknuA9Ocdqn4Its/waKYVDRGlZoj9
	qcIcOp5HCJe5cJdSOjwFsGUSflmj0WCmHL9l3y5oLd0UIdtkcO6I2RLK25e4sBJas1rQvU6iY13
	9uReANpxxyBxHqStZvs2amPqIOxafh8nLq6dvGf5yfyNXV3mp3XQp/y7WBIHR7tfaxkOIxjghhI
	kHUsCiZU6iScUEPnWr3Z1M7ysycMZbhg=
X-Received: by 2002:ac2:4f09:0:b0:5c1:513b:5729 with SMTP id 2adb3069b0e04-5c54dd38c97mr810413e87.51.1797436232566;
        Wed, 16 Dec 2026 07:50:32 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c555607d5asm75285e87.73.2026.12.16.07.50.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:50:31 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Mikko Perttunen <mperttunen@nvidia.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v11 07/13] dt-bindings: display: tegra: Document Tegra20 DSI port
Date: Wed, 16 Dec 2026 17:49:50 +0200
Message-ID: <20261216154956.405944-8-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216154956.405944-1-clamor95@gmail.com>
References: <20261216154956.405944-1-clamor95@gmail.com>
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

Document the optional port node, which is required for correctly modeling
a dual-mode panel.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../bindings/display/tegra/nvidia,tegra20-dsi.yaml          | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dsi.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dsi.yaml
index 59e1dc0813e73..0f4837648d179 100644
--- a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dsi.yaml
+++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dsi.yaml
@@ -83,6 +83,12 @@ properties:
       gang up with in order to support up to 8 data lanes
     $ref: /schemas/types.yaml#/definitions/phandle
 
+  port:
+    description: specifies the connection port for the dual-mode panel
+      and is required only when the panel is operating in dual-mode
+      configuration.
+    $ref: /schemas/graph.yaml#/properties/port
+
 allOf:
   - $ref: ../dsi-controller.yaml#
   - if:
-- 
2.53.0

