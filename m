Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826034;
	b=WNvbFBiU2lGVhzBA5V26lxT6Ok66IbCXvQzxEKNhZxD7SQywq8YLa6Ja2QN8uY2Ugc2/
	 GwVfiZQby1VOobBr0G/fGIfASPez/sk1TH5V6qLjc36A8iEAVKc29MtgnUbXNK4z01mR7
	 2jVmReB4D2wLjXIRyZIVb8yK0/CMMISwZAGvlnUQ33TkS6efM7XSeV/KO+rkiFRygj2o/
	 4u3iL+tSLBzFAnWXId/QlI/sNPukva2x0JZIZl2gCUFqGi9wb8hXfJWxniy1YKPTFf8gW
	 WUcCXhkoCV9fNZdd60PZ0H5qA7RqBBbAtCOls1e2FoeQ+NCpSyRrnO52xoxU5Ng08og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZrbVp6Yp50pAGdDpU+FPC8lJzzyXtXPC8LniRJT/SEY=;
	b=nSwu28Dn2Xb9oT9PICyZnGAiBkgB8ISF/eQD/gaXg5YKt3LsqFCddh7CFATHzfKBFT3f
	 nXFGebVH/dP/jEC+wTgx+5YNljq92IzQd+KWo7N4XF4Ap7knAwk97CcZvnjT6uY+G5Wz6
	 Ic1+PscBSfrbp76lHC6jcDYUEfjb9i0L4O8LljwN+/IKuIrjT1d/v232RiWStvq6bWM6W
	 ufsfF2QMfOvdBJLX+g/TREI0M/klzIak8W9/QrqwJWiiZ5a1PkBrwC/YGqrgSxCCBC0mR
	 Ij0SEbrkndB+6/Bgfc7qbtZ3ETyiaa3O4QUZSq1wkWNMCYHvL6+DpWpsgfIYkm6WGbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aNgyA2kc;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BA61606A69B
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:20:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BA61606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aNgyA2kc
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e1e3569cf9so405258b3a.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:20:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796826033; x=1797430833; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZrbVp6Yp50pAGdDpU+FPC8lJzzyXtXPC8LniRJT/SEY=;
        b=aNgyA2kcus5jSyKRQgiiOLU8GM3m1M37U0juaUle/W28Ho9xTS8j/CpdEDfZnJ0rjv
         CxQqZDZJEsvOJVQBJl0tlu9IaaejsCvb9Cdmd75D8gnf0fILn/NLFcAVxQigR6fg6qQ2
         qLQqpiBHJQDce+/rr+zooPxlkO24cqBiqJPNJ/sisTVT2KF2sEYLQerLA073zekFtA6r
         hfp86jLVWhjvk29skIJpP6uW3BWecZLJfg1ARhBlwHaymu/llfA15VK++3XMMxwiPchM
         WZ5auFZGWeLGNQwuBP/Ce+nynxmJZkqQYbefO4NeD34ktryxo3p1FTor3/z46jJm/81h
         P0/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826033; x=1797430833;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZrbVp6Yp50pAGdDpU+FPC8lJzzyXtXPC8LniRJT/SEY=;
        b=OlwHTueQOH9MDUJxFS3STyB6TQchl46dUJb9bC7sAaChy/x5tfq6j9vrp2AiIz8Av7
         kLvME8zdxh8lHd50QIcmbzmnBmmlSKQQR2GACHa2TYEnyCh7/5xFHDqg+CA/3qWPZBr9
         cCJeHlPshpVgQyki4JUAKi6HMcycLP1OHCKarFl47cci3IHI/dXz1hlQ2uyyPmtaI9A1
         D6WApTrtESQMfedZYw5WBzcJXpXlZE9bXaO/eUOiRy17MXHWDxiQd/YTpVklX8VNYHJt
         Ep1C7D7+ybgCdDCIxik4x/TJgoNcQX6fq7UPJbxTRC5j5HWBhH5qGsjH99AdThNyXR4L
         1USw==
X-Forwarded-Encrypted: i=1; AL+hErGBGkgPavzq3ByndThnn7KPIdJl06ShJEdU9M75kmiVRGBi3w1yUMFIIKpfpxyL+ynH5+Esj66Mcrqwka4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIlc+TQasuJs+Nq+k/o14W9KcImyBMxDXY/1cHOhHj0trXf3XK
	XNg+aFFYpL1rUoL0v12kK7in8HsB0AkdG6PL7hwUb/z8Wt5qINcTAqoP
X-Gm-Gg: AZFdTZchdpT+8kZoaIFwDbk5cskR3yCoWJJU8lvc2oqEoLiFQrqZabSJnwJUsR4jEbP
	8Wsi4Q8a8wtrC+wHMgExo1Hv8VqsL7619rhKyvT2dPO3huurQR/TDSn3EJulFqWXfaTNZkWAJQg
	T5ylzf4B/MbkDYhKzCex19BCYFpNd/WwJtrj/9us6wPt64I9nI4dTT4u7v+GqkNo5/j1zp5Vn+A
	cEF39hRI78vHhyJxyNDWVy+l6tZ4mpdUh5/4ZrdoFP3NlXA+k6w6G6ekrC3XO7KBI8O1duobYxZ
	QMwP93yGnsVh+CCtXrtpsk41Hh6rUx6Z/UMIjLR46GlTwUwnJB6EBCRQ2xEwhWjAvaMbbbo1k2C
	K5pi+TLZ+uVxuLusdBBVhYV04BWLdzvkW2+/w6qsfrzazdaZQv1QGcEBHTlHhjWK+iICsreLqs0
	CW1jkt+2pMrscpMe+oWuZeciQvVVGn9Cxc+VenlHvRr2VrqZK9Wy55yA2e4zMBClZ44d9KxF4cx
	ncYYdHAujIpNt/8vgUpJDHTJJDk/R59gL8qXT+hUMRHRXypHCN6dN+BXUrWazlw6UmMwu7yKFCj
	xU0NwBjv+fECY95B+c/+s/KqjjxayiRmPl0h1n5uyr4VFhc0btG2OSAfUflKQHDGyx/uV09G0G8
	1MykBmWn6a+vH2A==
X-Received: by 2002:a17:90b:270c:b0:3b4:fa3:36de with SMTP id 98e67ed59e1d1-3b86f73e73cmr3142131a91.51.1796826032465;
        Wed, 09 Dec 2026 06:20:32 -0800 (PST)
Received: from arch.localdomain (ec2-95-41-72-88.ap-east-1.compute.amazonaws.com. [95.41.72.88])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884cbb83dsm2353790a91.13.2026.12.09.06.20.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:20:31 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v4 2/3] dt-bindings: arm: rockchip: Add Meibeike BeikeYun P1
Date: Wed,  9 Dec 2026 22:20:14 +0800
Message-ID: <20261209142015.722249-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209142015.722249-1-jerrysteve1101@gmail.com>
References: <20261209142015.722249-1-jerrysteve1101@gmail.com>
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

Document the BeikeYun P1, an RK3328 based set-top box from Meibeike.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index 887b0ca640af..b06265c02565 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -893,6 +893,11 @@ properties:
           - const: widora,mangopi-m28k
           - const: rockchip,rk3528
 
+      - description: Meibeike BeikeYun P1
+        items:
+          - const: meibeike,beikeyun-p1
+          - const: rockchip,rk3328
+
       - description: mqmaker MiQi
         items:
           - const: mqmaker,miqi
