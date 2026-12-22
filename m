Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942838;
	b=2zwTJNRlkXRVDHvlkffxbAmmbaR94hpRH35NVGphseAdzuoPn9nvzs+f6Am2ENrQQJQr
	 7jOy5WsEgb64rcQG8ojE9nphDK5whPGSQ8v2ach9ckHCiqslq4sRx8eeaGfaH8pMPqE0E
	 HXguxX/45gbYQG58qo1E9y9JstD0fAMou9R3f+HTWoeWUJLQbAL6y5nzwMLGDzoAP8Y2M
	 D047qCcDP+fq3CpNcs9e13ItjisL0gjYcnVEcQnOtxWKz/kHe7fzGJaPSWiTokHo0WgCP
	 UxcyRgS+6z8hj0QR2PBDLBd8+5UJCDMnrBgZPcNB0OEr5pmFapb3nqREBgNAc4hyr4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
	b=5lqQk52qsI9m0LkfdSIE30uToJUgEfkm+8z0kMNW2oojM4l1qUDkyJqeRx6KAteV+IDB
	 fw+R/YhxMmMoxkG0JmxFhnjFeLtBzXf5bsHUlfx8eSnaDrzkxKEcoPp9QnfHe2Ytt97In
	 EGI373S/gBcrvASnyf6e4uX/srYberCT7LnOdX3dOh+5ChE5iPAWviRhxe9E6UYMfVIhG
	 VeRrdmIn2qK1lxgvxp7zxYfKcADgHPfQi3qhuMfK5tjT8GULTDbuZgTPENZPbaPSQnYSd
	 FukIzp+ObSWjOjBxQHub7usRPGvgAQW8z/GMBnu2TeObF6y7S1ENUsZSnZQTz9gE6DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W0eXowtR;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACE65606A6B0
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:33:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACE65606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W0eXowtR
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so5639115e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:33:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942836; x=1798547636; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=W0eXowtRYuMkztzx8wt0HJOFV5V5n5vDvf1cMmMmGG1cqNAZmSvlBRlg7aGcm2zBjy
         zX5NWMbAq5CUZCobAPx0lQWzl9fjF+itUFdYH+EzoCp54+zH0cHiWstQU8qW0ArQ5Kd5
         SvtqGNypPCT6BToVF4U/UWM4tk5nh+np1EV7QO9atSUdkIxqRgGIYYZU8PPqJ6xiKSSI
         RAIQGUnEv69fjVsLAtuy/5UV/cIv5fqcpBaDDzDO1u5rBwVVCy6tUV2Oi7Y6ZnXT3YAZ
         D5EhHj2nXlcut9RvxqDLE84nwQv3iokbOIpV4rpsgJ8cQOPuaP6lJmxJCMUD6krG3X2B
         UIVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942836; x=1798547636;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=K4YXlD5Fcj+UCqfev4dAsLP9YBy+fu4T9k6oAVT1pMhsdE4hUoH6ZPF8+N7yJc/Jqi
         V1RdxjDNhw7/neSSPXzaPgG1jB5Xec6uxq5zjt499GrRxpNVh1vo/JeO8LiBqBqxwtBC
         fnbJaUS/5t0uwfxmqPDGr1M1pOPhcgFa4XXpkl9sDHU065vnIBZOjLjFlCQMO9SdsOC2
         2PbWYLvJYUuk3nC+kHLRO+tmen9yr2mBoiGzMYNU1pZV0Lu4O8cxeyHdUjBxRYFXhxMX
         qbk3wDGhs8/KQDKs442U27D5ca6ZMVMnEf6LiLIy0zxEbdMXhg75b3/wvsJrJiyIebI9
         2xoQ==
X-Gm-Message-State: AB4q+uEZhgrUz6gfRr0tGyic2m8ltNyb08SsvdW80fRpGgmc9TZ7ojPY
	KEKeC1oR5TcdOCjGkmbcBxax46cLXUtOnQuRyibk6rnVL6/rXamj7i73mMQ2Chep
X-Gm-Gg: AZFdTZer+u25eJs3pO4QosmSj922+Vgr5MelDJsAe2q6EwvwQZqrlqFvRwYk5f9yt2o
	I1L216sxAsaKXftlDyCU9G48DCmWYGA6eRa7bKOTqLuz5QhDCCLfhx725XxWsVcyoonqeenJgct
	mK6Rz938i1zaVh60hdKGqErJm7ZxPURgRi6g8v/bO2VlGdTR1X5iCMqWFGXEHpqACRhNgTLPrWO
	9uevtog5L85HehOr+RJgcmNrrqOZ5WCTd7k80CbDEZCg7XzylrZU74jNKUzYnGcILFWGaKiUwUk
	JzRw/EHRgk7kFfrI4uu0BxsrKICWoY9UqsKWHx1ACDOvNoc6NIZgJJi3eWFvGSBmiw3P28slMw5
	IUTOhSGIVyQXnVOdTxmO91kqfSvkaTq8Hgn3IGE1wV/01sGb15dxyD6xNTVhtBa0D2bsz2ws393
	AsjvuP639iPGjayIqRZ17OPpGp6Jfms9/jsOaQpAYJ7/emI2ddtWaQOSiXObL5Yx0XbInwqEtIb
	x+VW+4AvwKSWutCuH8UA2N2G+eYuFAQxpvJq9aOtBqQhj25jkbD83M78ygvLCDHDD/Nm4P7cvQF
	FjuBmkxldyrC9Rap+1bhmje73M1Bn/Dq/YZzm/jPHa1PPrUQYtXX6elq0571Tf+XLTC0m9h+WFS
	pEgPaMVQRgjpdEbMo2w3f
X-Received: by 2002:a05:600c:3acf:b0:4bd:8956:753a with SMTP id 5b1f17b1804b1-4bdcf8b091emr39524495e9.24.1797942836067;
        Tue, 22 Dec 2026 04:33:56 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm266809355e9.14.2026.12.22.04.33.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:33:55 -0800 (PST)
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
Subject: [PATCH v12 01/05] dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
Date: Tue, 22 Dec 2026 13:33:50 +0100
Message-Id: <20261222123354.89289-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222123354.89289-1-midgy971@gmail.com>
References: <20261222123354.89289-1-midgy971@gmail.com>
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

