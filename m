Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414826;
	b=nWX4VaxCz0qq63dH85g2M/CB6TjLp44j908hmWpsCYMDvNYDYIP9biVHWB3EDW4vpLUH
	 fgDDC3gSAt6XG40gufMk3fKd+DM3FyBBww+7bJTmR45IoYdxqNQ/30eUgrHNGqTdQnpMd
	 jSI0lbPkWWo4T7D9MbH7bhEXrvalXwQ3OlgPV8LCYBFRYvqEsBelAMYH/d4FHSzW1/OIZ
	 5iN+hSs/Z1qX0ZjjJ3Wi23s0bXWd7HcppbR1n96PH1LTYnUtpwoUgIBvnj6SCVa4Dm2dT
	 rz3uuSyVokNpXVTtcNDJp9bU8vhrtIk4lpuTkm7vcWat6Fpo14icptyu8gNg65k+JVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=4LzG9qUFZWNXIo1PbxIfL81HIm9Qm4uWJJhbhSNvqkc=;
	b=zdKYsEib6+Ih4lVXT2Q8g5vDINePE5nSbhc1vkLt77Z0ppSE3M1fI8ptN5RpdtDJrJLa
	 iRp2scEVLXo5QAxR9JjxJCU05pvYUohXrtkGiTDpsp4qLsV+LZ9GIqXzm908Amtmp1ph0
	 dba+2U5KQF6VeANkgWqakAPt/vckjVy25XqPyGQmqG1IlJN7sw3FwgXix3xXjMkm5LGs7
	 NsdyU8csUuOans41FPw2T7VFja7IvV+hHu/p5engStpj6zH3TEASuQxszB/IgLqQJ2jfY
	 mylUusxLJMA7/TNaVcR/PlrKfQdwrLlK16E7KfQJUhzci5K+k1puAZxhn7JDP7OrxNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="EnVCa/4K";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80B93606A327
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:53:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80B93606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EnVCa/4K
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc28257948so16847095e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:53:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414825; x=1798019625; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4LzG9qUFZWNXIo1PbxIfL81HIm9Qm4uWJJhbhSNvqkc=;
        b=EnVCa/4KW8bEsV98k0t5H4SWhHF/xpcklnavMlYRY8/OlPiUGCutr8j96e4wspgtlk
         rswqlsf0MlpX9ZYzPiu57Xv+c/z3ol0emJ8xcSD0QbTWXLhycTB3B+dtvH8LyM8ybBEc
         i43pUFTisf2FHVH0evJZRA1Uq3bpf/Mo01Pe+LDw/xm7ThzBXgNBiTV1ZiVjlIFvJGlh
         0Sm35YKQ4A7jOn7zoHOAG38/S93prmN0p+hSy5fuMCRE9UuZoWaMbOofGcHvqqyxMFr1
         5/V3x6iaddcFuZUSZScJ5Uqbo5w+a69wZQWg0nmw22FM4eMDRphXzJPMyfcBlKxWQVuz
         znpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414825; x=1798019625;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4LzG9qUFZWNXIo1PbxIfL81HIm9Qm4uWJJhbhSNvqkc=;
        b=zom9P2lGLkY9O4EbhF/0Lk08rM2mSScLqSyAtbilEdle61zzAbgR/Vg2BX8Mo5/A0h
         oFkpkj1Onf6ApuuQz15273Gn9Q1y1Fx54M6rVYiYEqLvHIkuJKvRlMTChtGmbZkVCIGa
         48amOEW7P/a7qaQc6GfKLK1sOic4whpcH2tilzDLB7YcuCzxYm81Im+URvfZYQXqC9Wv
         Xckedx2/bGx5DEy5TdHiOcXxZ5HCROCLUyseKJFXgjTwyYQc/hadE4hO2ClBsVCF9NmK
         XHy4UJOaHlDrWmC5n69N8GBWYNNsSESNZmO84A5V0OEAh/IXqAOte8rwO6BUZRf3Y1D+
         Y/OA==
X-Gm-Message-State: AB4q+uE50Pe8+0IjvjQEtDWEdfUgvxnkJP4FLOBMYNWfPRbyG98Q1Z9e
	KFJqt8Cm18hgib450z2HtZnTTB+k0V4FkJ8MjVfsY+PXLXwizwFRdLVhi6rzv6Go
X-Gm-Gg: AZFdTZcSMsNeXdibLpkgSe+NJhCbVBH6EvFvD1L9Cxs3/8ah6Gcds8Blz+lI0Bv42Ul
	dD/vaiQQAPFQxLaIf8jXEJnmcwkxv4kM4V2QomX783qXbm6xTbTVSd0uxcd+09RQGv4f7lYYCEh
	pq/shBNcokq1+EhcXzOffuj8Xz0JMVkN3CXE2naStuzpM0dZjSQMiwDu5Yyn11Ssh+KAJ9dIR6/
	YXhrivQM5UQk26L8sP5EEJ0ICg2LourAgmfJNNcQL3LxXl1xDLOGOVjCDUnEIAqDO96yquWWzLu
	Ejz1n/42gRqOsYMc/1RL6W3STQLyOJdIDiuDxs69cHk+qJPce4+drQSyUw8li3AhgYOjgEyu9SY
	XPfXspUScYpGE1YAE+BIN81sStD99B48+aVG3tu0KJjhByiFJsskigA+7VVKxFDqHRtuIs80Jpm
	BGmvOpfd8c1yA0j0SbanL/g2qAi7F/RFwdu29vDa7HlBFJFb09WkT0M5C3q9gqykCXg+AE8COeT
	uPxCRGE9mn0uDnDvid0BmJLqhdpgxFYRmtcZ3Ja7p2AHscCwuBv+ZM0OfpUoIzHHp4grHAbLPNv
	kGWAwmTAPO9HngzhoMGqQCTvVNG9q9OdUOPv04TnFgd+eIgXP/jx8XmvO+iDXVuB6blIpzUi52z
	uxnTTwAg96EjPW3nYTGdpqx3d/f/oj/LkGjqE5r1g3w==
X-Received: by 2002:a05:600c:350c:b0:4bc:1b81:ef5d with SMTP id 5b1f17b1804b1-4bd92e6a007mr40517165e9.31.1797414824868;
        Wed, 16 Dec 2026 01:53:44 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:53:44 -0800 (PST)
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
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 01/13] dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
Date: Wed, 16 Dec 2026 10:53:31 +0100
Message-Id: <20261216095343.2504526-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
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

