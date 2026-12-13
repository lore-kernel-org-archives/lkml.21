Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196207;
	b=uHXptrh2w7gkJ0yjBkJmVyWT5CnnyGQtuIsU0RMzh1S6tx/zWtqJwakvgDYl5naZzp4t
	 7lW+2lfPCgMHx/g12Zx+W3U8jv7TGflmzpqVOvMMHaPtHFel8cW5G3h1gZ1lCZgONJOHu
	 2QRignzffbs2DcMN+gcX8qWUbq3Gl2x3gBq326NqWTsKGfTOQgwb+q/PthiaCMuqlFuQr
	 M5bj4hLJ+MaIgp11V7Typob6dtvq5JWr3mmqDynmqpK4Km1g5Kfj80xXcaL7rxY/FyI0X
	 uxWlw+LKEcEiSU/ZoKgmlZcD3GxnTIlSAfGGo81wPwH6zofjZI1v2gOCnZ/y3mUGRyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196207;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=iRrAdhy7ItdoUJ1jlhOHAqC97l9WnhvC5YMoDHhXp+k=;
	b=IE52xraeat72liP2dG/ovECPIfjGK5kRN95fpvCx3X9PqAI533vSkza/DSDAtpPfsyly
	 DL8G7Q5O5KjJeOjhAeLwnEifL2wWBkQ729YstrkAMSkTtbCm6lkGIF6hsvjYJPATq4xdS
	 2Xh8JiI+w0v64UXYHofPIpobniNSU2cw/2+57mnbmCi3Kgwj2j1+4nQFHNYI40KTGYe5E
	 Mq6quHUItNTHj+dg2hm8spGS6bJynli+f/VaPsRPMNbW9DJlqBMDPozouygp3wsk99yiN
	 CCifV11ChfIeT+j1cRlwQtkMvcl/RBjfVhmuk/2S1DvjXripeTWYKqn630hO4aR8qRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hERuwjgd;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E4A5606A31D;
	Sun, 13 Dec 2026 21:10:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E4A5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hERuwjgd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=iR
	rAdhy7ItdoUJ1jlhOHAqC97l9WnhvC5YMoDHhXp+k=; b=hERuwjgd7Ry8MEBlLI
	gB6t75Wz+wkswlbo6h/bXuabKqmsF/Ur9Kx9gF/9ymVj+f2cyMMUiZr2eHQRaN1a
	32sAyLgxno2kt5s6o14XIvUkIa03tXQkaY3yX/ycqbeAYhlEuJrQsQ1zX6JJLZMY
	ROBUQdVclScUqtOknwWfgbvoU=
Received: from localhost (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgAn6SiWCR9rjAAfLw--.49935S2;
	Mon, 14 Dec 2026 05:09:42 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	robin.clark@oss.qualcomm.com,
	lumag@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Yong Zhang <zy349931@163.com>
Subject: [PATCH v2] dt-bindings: display/msm: dsi-controller: allow runtime reparenting
Date: Mon, 14 Dec 2026 05:09:41 +0800
Message-ID: <20261213210941.3423-1-zy349931@163.com>
X-Mailer: git-send-email 2.56.1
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
X-CM-TRANSID:PigvCgAn6SiWCR9rjAAfLw--.49935S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ur4UKFy3GrW3Jw1xXF1DJrb_yoW8Kw4Upa
	13Jr18Jw4DtF13Z3sYqa1kAw4fGrn5tw12yF17X342qFs8t3W8X342kryvga9xJFWxua4f
	uF47Wr9FgF92vr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JU1pB-UUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6hcKD2sfCZfKWQAA3B

The DSI driver reparents the DISPCC byte and pixel source clocks at
runtime now, after the PHY PLLs have been enabled, in the accompanying
"drm/msm/dsi: reparent the DISPCC link clocks at runtime" change.  Those
DSI hosts take the PHY PLL clocks and the source clocks as additional,
optional clocks.

Update the binding for sm8550, sm8650 and sar2130p so that both forms are
valid: the legacy six-clock form with assigned-clock-parents, and the new
ten-clock form which does not need them.

Also drop SM8650 from the assigned-clocks description, those platforms do
not use it anymore.

Signed-off-by: Yong Zhang <zy349931@163.com>
---
 .../display/msm/dsi-controller-main.yaml      | 31 ++++++++++++++++---
 1 file changed, 27 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/msm/dsi-controller-main.yaml b/Documentation/devicetree/bindings/display/msm/dsi-controller-main.yaml
index e4fd1cbbd..34d64ff9c 100644
--- a/Documentation/devicetree/bindings/display/msm/dsi-controller-main.yaml
+++ b/Documentation/devicetree/bindings/display/msm/dsi-controller-main.yaml
@@ -127,7 +127,7 @@ properties:
     minItems: 2
     maxItems: 4
     description: |
-      For DSI on SM8650 and older: parents of "byte" and "pixel" for the given
+      For DSI on SM8450 and older: parents of "byte" and "pixel" for the given
       platform.
       For DSIv2 platforms this should contain "byte", "esc", "src" and
       "pixel_src" clocks.
@@ -347,7 +347,6 @@ allOf:
               - qcom,milos-dsi-ctrl
               - qcom,msm8998-dsi-ctrl
               - qcom,sa8775p-dsi-ctrl
-              - qcom,sar2130p-dsi-ctrl
               - qcom,sc7180-dsi-ctrl
               - qcom,sc7280-dsi-ctrl
               - qcom,sc8180x-dsi-ctrl
@@ -362,8 +361,6 @@ allOf:
               - qcom,sm8250-dsi-ctrl
               - qcom,sm8350-dsi-ctrl
               - qcom,sm8450-dsi-ctrl
-              - qcom,sm8550-dsi-ctrl
-              - qcom,sm8650-dsi-ctrl
     then:
       properties:
         clocks:
@@ -381,6 +378,32 @@ allOf:
         - assigned-clocks
         - assigned-clock-parents
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,sar2130p-dsi-ctrl
+              - qcom,sm8550-dsi-ctrl
+              - qcom,sm8650-dsi-ctrl
+    then:
+      properties:
+        clocks:
+          minItems: 6
+          maxItems: 10
+        clock-names:
+          items:
+            - const: byte
+            - const: byte_intf
+            - const: pixel
+            - const: core
+            - const: iface
+            - const: bus
+            - const: dsi_pll_pixel
+            - const: dsi_pll_byte
+            - const: byte_src
+            - const: pixel_src
+
   - if:
       properties:
         compatible:
-- 
2.56.1

