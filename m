Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854239;
	b=Aq1cnMNDUr19fcWOg4M/JB9VmT02VPux87PPGLtew9fCGGxWw+NjiQlTD42iPwx8Vli+
	 gbe6PoT2gM2/xfYqGLLUkv2C7VpHyRNHkdokCJPG8hIrb3GzLy9PAXAvRDMN/hHVpU++v
	 rpXokBAYZJBYrmNt2NCnL/w7dJi+a1uTv5pPtLjLvFnASMpqXGrNujH9mVtw3LPS/wk5B
	 /PphzXwo7bXINvvS1imfhpiYQn7T0iq8L2wf27w8ZjJRDJGKeWP8awQ2rh3nijPllMdnN
	 OMgvH5eHRuhZisTsVUSamYwWzck7p6Y9kxO9APEvPAsUed0Lxp/chII22m0OCAy36cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
	b=SWzJAbpaHeNBTFiCXyrbNgZnhv1mT3jfbQyrglHsHIB9+qlmv2IVLqUkN1XgkdZ5VbBc
	 cqCsZzAU14CSvp2xdESt0JusU8p8DLPwD3q9xAd8VB3nXU2V9MgcWlQgyftWnMXjS/Qxw
	 0NMUfW0Mmtsy2Y/Xuu2gDMfrmEeWUtFSRRa9JaGktfunNcCSVJ6L1+BZKg1WELqS6aY4F
	 t36Re+l+i1zvO/Vnw9xJRHnYE5+P8Bdx2fcrXTrAXyCBGcKl9Zb846cPLDgXP3KgiQVd5
	 KtFCgSeZLTz8xnSKIEAmmmRDS/fc3i53oWV9Jo7FptHBvWFJsAiAkr06hNP57yVXTbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bHy/HQeb";
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5E8E606A33D
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:57:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5E8E606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bHy/HQeb
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso8049045e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:57:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854237; x=1798459037; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=bHy/HQeb5ApSVC8WOI+n/E2EG7QBu4dSlJI985HDmk4Rg/9VHy+4EW5iniJw28exNt
         BrQ84qK388b9xQLK0BKKPIsr05/TLFCWc6tHcKNlKaKXCcZVKEaKrVvWQ5Svxysm0ilq
         TJjKfhnoJlFgRFeHVRp1/DrAkcHIiJKRtr6mdlqxd6iqXdrrI3aLjs6ktJttt350gO8+
         jDunUdxpFYRg22WmFS59/cD9I5xJ7m9YEnLa0t6ImJk+ZvMpu5+7677szoCgX6coXw9u
         AEIPG7F+hHYowF5ndzP493hKtXhWi2Oh5Dh1Q3rt15xdmCtlgfliaVM97FFfnFB0FbnU
         +apQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854237; x=1798459037;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=djy90pPUBtHc4dcSIU4Wa6PjZIReEorAOxjBJPJKGvusKmur5ZXxOpVanf+DqlhSGy
         PtIJYGu6M3W1LuYZg949zp7Vrlkh3N79F4PcKrBaNp9do058sMuuW1F5RhZAAx6xShvk
         MSkGmCnzWTkzhS3LmjQhTBpxUTQbiD4jif/ICxYr9DWF0TA0qMhU6NmCu2IZmcUEtP4g
         01hPdMf9SPR18XyOrmq2e7IJrmlv/6Ppn3cnQ145qwPXXL+tBaxm2HMcNl3SZh+evuXN
         lMowHz3vLA3IKN6le8ATmYrNdfJDl7Q7xDEVJj4l7+jskEljBerinUrL+tu2BWG3Lzic
         dRdw==
X-Gm-Message-State: AB4q+uGXX7iWasYoAYinAQSVgT/POPdxrY7VtUuCR2pTEeE2+9ASZ8CA
	vqRpzSwzKIH8NcNXyV/j331lqtpmfHIeKqm8IWauckusuIGktwSWZDUIAo1Gteni
X-Gm-Gg: AZFdTZc+rcKsMZvCpRZqvPWE7lQ/6hN4w5a5wqKQFjcB8YU5AqVP49/ajPVPfZpKIb6
	k77DJf/lrnoApv5aDI5SETaZy5lvj/kOMFhnIwuQoM8ALC2Oq4lLHa9m5VsoubLGUbfvQT972WH
	68XmiYvxDjMhAHci2O7/mXqgYCqlZDoM/rGhxRgDWVcMcO4HvZ0IQKFmJWQVTswR96olX+Oydsn
	TezyJC0rHz2OnPkWwYDpCJT08MKw9Q7BPW4X3S3+QfIu/zvkGxrGKwsB/Uv9ZKd9bW4cIuFgVoW
	wcPNGhnuGqCfFJLGvKksooDboO0TsK5FxTUTxsUYOGEKxe24qd7QHSDlbAzlIKnv+rsjzTJ0rEI
	W281ZG9KO+4s2PkvJFDDdQZrYyJQ5OEoCY9T7wqQCgprpzMLzySmHxr3O8NqFY7cnccJ5K7dWQ3
	KpfqSnaWBMsbZNVF7Ld+ar0b1S/QXC5r0A9cgqmuX3ki45RqED+DE80OvT2WR1DMS6CElv+uHz4
	45GALFAzJX7yfp8yjbXc8twtyt9bzerMrVHK0HZJCI7VuNoA2Sq4V8U8mL+5FbBaFKXcma4NXT3
	rie7Knb0QqFGjQx0JYnRaJyOFWPzRxhK+W0Fr6YhSnJvS2Un+geu7XmoU/6PEsxqKJlKYe3gEMr
	j5d9Bxobo9KzzXP6lw6z9
X-Received: by 2002:a05:600d:82c6:b0:4bd:bb06:c60a with SMTP id 5b1f17b1804b1-4bdbb06ca40mr67709825e9.7.1797854237019;
        Mon, 21 Dec 2026 03:57:17 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm210194635e9.11.2026.12.21.03.57.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:57:16 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Midgy BALON <midgy971@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v11 01/05] dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
Date: Mon, 21 Dec 2026 12:57:10 +0100
Message-Id: <20261221115714.99826-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221115714.99826-1-midgy971@gmail.com>
References: <20261221115714.99826-1-midgy971@gmail.com>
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

