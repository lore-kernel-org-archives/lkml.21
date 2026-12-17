Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466660;
	b=yt3tYMAKumfOL/HU8Tu3wHl3fHgUmBrHu6LfrmgN3pZIJIcapcJUSyEI5DaDpmtuU8lv
	 LUcAAH/ODWkfaN89bGrZmN1rJTut9k8NkPjXFrCc/8tgmVIpkQKO5q9QzKSpFNkJmLIwE
	 0MztY3txzetxDY53az+O9fp3nkfuC+kFzxfjayN2TgPqbbRu5OOyhYWMdiUw5S4b+HdxY
	 X8JxXsEtP4rH6UnHmXdUDh/VILTX3eIFQXJRi+Npa7sE6c3gpSw5OgR3bMfCg4rd4BSN5
	 lplbgIfIbbaA/pF79o3gIEeGFx8uSbkV7ZxV1gJDXWfgJk/D03timlMQThkCksFAWsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
	b=J/WIiJmWl4B3IscZ1p05xXao3mvVNTDJ2GKcucA++fOz4Rtu3vidzckZEMdnNrAvcHh6
	 TQmomTMYjJKJhGNk7iur4SDi1f0U2zzgNWwd2zdsGqw9i2WggNfSZ37KDA84yjC7EShI8
	 NCe1MPxs91nvdeIILG8+qj+P5Jdvu4VLsXWOgGx/2OiXk6Afa8s42px5tKbD6EfoLw7Fe
	 fY8gshlWZrOP5hATgoz329QwlcU4k2Sj1sDhujySmC0LnOPGRdx8mQsLMk0HuYhOM9Wyw
	 gX1QR+WXlzZ+KA5/KqG2pO4u3o6j+AZRd3A5On1lKIinvjiJJ4F4tmO9kKtwp8jwCPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RMMie7E2;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA2BC606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA2BC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RMMie7E2
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a42b34e930so91350f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:17:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466658; x=1798071458; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=RMMie7E2je4NOSSxtDOaaygKG4T0QTXU/7AjeR5dee5bSAVb3+bZrf0g7n+Gt4h2JC
         dFI9nSTRfuRwxxUjyKKiq/kWs8IcZ76ItRLrtJhseIe8qRnZPP7tueSFcoO8TlHsgkqg
         fHCDP3Hn550Sp3DRE5N6uB3Hs4ZCRijlCZ2EjPp5jnzxjMGPONzWJeGhaMqYynoR3DkM
         BM+P2nmBklckJH3J4ecxN0TyvVMx7DGbBXJt569hvi1O29h1+K2Dq5jqHy6dT9tBsQ7i
         Dqd2qSGVUdCDodXHTAwSjBEMbhKgCDMkSK+jc7pquiOiBxItJFilNMDhGx0jBKwxMXx+
         nfvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466658; x=1798071458;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=Jz9Mm4v+3PBnQ+d61leiXi2M37kw3HMGornfkXfWjW4XkT5uoInPgWKutxBl0DrypF
         8feOlKhR0EYTQNfG7PXXryJd9u/hkYe8lRicZMBk4RAjXq8C8R3siUym8/IhkZuNJU5P
         cAUkdHJwD+ifm/sMTQtRLQZAjEVXkbRmfw2S8RQwnA+khWFYL85ARKzoWp27ohS+LFkq
         M6PSrK9OBhvj4ZtYOwc2gmFzjVg991zpR/ep4DAc1bxOT3WGS0RMG9lSe+pQVmZS2Tnp
         D0GIB0jMWG+tY2KwJGmu4W0Ejjk8mKV1Oh2myNYWdCNthP6FQFJ0lTBM0KXkjfloMdgj
         9JZw==
X-Gm-Message-State: AB4q+uHBqGQvUp6jgh1ph1rv/cmD+JWr7+7Bn+8yebpUib8rz0oEQY9W
	X/hVfDvkBC8EgSjm0ySgtRkRuu4p9aAOyp74yYcoF+OQLw3kAnO76OB62qb25kNy
X-Gm-Gg: AZFdTZfSx5NHIQLnBZD8Au5CztvlveXwOlR7rcii0qeGJ5cbzKYS76P9JmPMcKoeVal
	7b83FYnj8EZOTHqF+EpLqCGwGKA4fX4kdVYR2UNwFusqL0nVNHHF7PX7lGQCJc2tJTjfUY8eg3A
	2Hc8+H+XfnXmOLJRiyzaxrDeNCP9XyQK7jOHVmsP3nAnrWOQjpeamSP+Q7WgXj57B56uRiB0zjv
	2kpHnEFn19YGK15RtxaQJHLoGmnKaZOjxEEGukOF98gEotTZy1sbTAJJ1BtTon4+gpDG2bwvoh5
	hDSBsO0w95vKeFggsMjfLFObJCsJjK5WR1UnalY4TnR+bml8rBZeojpxPmiBSZ5gd6e5sWbHrWu
	DdYlM/dJOA3n/vG4Xt4SYCOI7KLHg4AriddASSXcSfZaU5g4lmZIJrqTqzk2KOebi9Bt6y2KUCq
	oKQrZwLeYod5F1EELw8SMecS7nKhBSdXvluh380iNfjK6ZjKFFUzi9At3S3rpvCaRtMoUyDwEHk
	xYdB6jwfSX0VoTeyTrqeoOkVF5XopO5wZ6sTC4gS9IJApA1LwENcHmD2LPV3xXHI+g4ist37rTU
	rFVhhqDy+7w6XnUsvKY5DhzZ1jU7bZ/4BXBX5UzJPgBDMTSUMhgax4xT4mtmVXXku1P7D555wat
	8L6nezmSW6WPfnRpDrSU0oX2y
X-Received: by 2002:a05:6000:607:b0:4a5:b0ea:3f5c with SMTP id ffacd0b85a97d-4ec1b30f013mr274876f8f.2.1797466657981;
        Wed, 16 Dec 2026 16:17:37 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:37 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v8 01/13] dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
Date: Thu, 17 Dec 2026 01:17:23 +0100
Message-Id: <20261217001735.3242899-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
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

The RK3568 carries a single core of the same NVDLA-derived NPU IP as
the RK3588.  Add its compatible.

The RK3568 NPU has no dedicated SRAM rail, so sram-supply is required
only on RK3588 and disallowed on RK3568.  NPU power gating and NoC
bus-idle are already handled by the RK3568_PD_NPU power domain, so no
rockchip,pmu phandle is added to the binding.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 .../bindings/npu/rockchip,rk3588-rknn-core.yaml   | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
index caca2a490..e5d093dad 100644
--- a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
+++ b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
@@ -21,6 +21,7 @@ properties:
 
   compatible:
     enum:
+      - rockchip,rk3568-rknn-core
       - rockchip,rk3588-rknn-core
 
   reg:
@@ -75,7 +76,19 @@ required:
   - resets
   - reset-names
   - npu-supply
-  - sram-supply
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: rockchip,rk3588-rknn-core
+    then:
+      required:
+        - sram-supply
+    else:
+      properties:
+        sram-supply: false
 
 additionalProperties: false
 
-- 
2.39.5

