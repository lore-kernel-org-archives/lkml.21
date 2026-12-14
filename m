Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797230055;
	b=BKdOB0jj1+Y8+WshDafsnYijI6eTp7hfyQH2M4uVPCedT28+0ZAdi0Kl06cXNxWRvnA1
	 +xlElr1jsUWFXK9buyctPHnziCNtqE2LFdVWWVr48xcwdWASiODiEnxnX0nto1g77g2i7
	 cWkAB4GYW2i4Jo3NMW9NQ6+k/R20xiFodaxvtTFuMBrr5uVxCC5HQ9MY1ROnNIyxvGMjV
	 fss9cTJqMQd5r6xGuep5Sjg17nFvpT8rdDZ50BtGLwgnV6Z/9ehDrgM4ZQAFLE+ye6ync
	 Keqp/5D+8LqndZtQwbtqlqj1+5lRTenqsA1C9WJYoCvIcXbqDcFCw1GOwkNoudyICzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230055;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fwljxjx7nU7Z0oompsaMp8aC7QuCGvOqmxWQvdeoibY=;
	b=cT9jHcG1iQBLDGAyv6fnzqjSPSOF8GQW+HQcwSSo1jGnAc4LqRpM3QrvI26v/SlCs17P
	 cGCllqKT3OM6LaC5wv315qXZkGMIzpt8Ms7six9frCzd6AB1tXqb8ORWA2ZnMJoLLp27c
	 +Gej0GzU/YUtkq06HDc3rupMZ5peHFpVE1WMvkIefjVOPAYQVxTthUmcY8Rqz30/7NfC1
	 ZRnz2CZ+D7wOsraqP2DT6ezB1X3uGtAkazTFIOVzQkElX6Y12zLin1t4vIZNHjctdXG79
	 HMJbVdy7gKqD+llA1mruYx7TnDNYZI00ulV3v8JglPfcB4sRBPhvirRYhq2fBfIBpUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g9+It5xT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1C26606A6A4
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:34:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g9+It5xT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797230054;
	b=l72Rp5Dl+1onCWzs4eWV8rM0owN750UnK4BPFF0GzxnqPIJCypTyY864V9/xsMNV0Rhr
	 Mt/Yvae8r6glHhg++JooX9O/0EidS0Rv6vx+OvA/PVzUkwlUpgukFQPc9RVERZDQKm5Bl
	 Rq5oEVXNdvwDHheDa2ZPKMOOgnZnPCG520uyHD39niRpWkO30CqiQPUxdEER+4IccPKYl
	 iUVjlTqCuV/TkA0LpZ9VMkLjGVINfZG2ClbNjCQP2LXxpsHF5I57h3lLulUAOSFxQjvut
	 Vld4fXL95lRmI9An92zPmzo9LwVgcti4boOC4MFY0G3N0b3EmKGFcs25fbmZBO0vg/g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797230054;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fwljxjx7nU7Z0oompsaMp8aC7QuCGvOqmxWQvdeoibY=;
	b=tRfPYWwm3R6ZR2TzN1ZLkKsDN9c3ar9AeWtSxayGxUpRY5FFW99JklDUAMltznSlP4oX
	 MRGEZlrhmDVr5xooNNhwwTmLUdiqF7Y2B9mjZynaADpT3+sjmZ0MoiQGiLcRgAAy54JD/
	 kffqNcZ9p988LwSO+eaxvfmeNzDS/jJLOllJhj0bDVfCSIOWgm6BdSBfcXv12IVGY8jCA
	 dc7ZiXrTzhWXJn1dqpmK4s/zyXs3ANQEKOR6f5QRFjTEhyjwqBZ4GC1uC0KLnxaazuWJg
	 WXkmnCn7iyZnRLc1NG/hhzVoIfLL1wh1eKZXvbQi66Gpcg/f3oRHLIc31RMlBTP3BCw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2D8711F01566;
	Mon, 14 Dec 2026 06:34:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797230054;
	bh=fwljxjx7nU7Z0oompsaMp8aC7QuCGvOqmxWQvdeoibY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=g9+It5xTNy4lyJkmkIgTz7QQRqKo7PzZL+67SqDqxj5DHxQHUS6okao/vUQbZezaU
	 Q8lCmCTZaeDwaVXn3yZkhNIG7c7ADrwjLTtKnyfBGWgCpAbpMhaaL7rf9kxiNksEdK
	 CGpmuHnsUDwM0TuQ+LEABM9EpiD67F5peZaS1gI41bqgos0aa6lVDjzwqnQK31HwfN
	 P6BFmoR7+EOSm1FC7Mkm1ltr9so0mrie6mGnPq0f1zDW/ZTbIt8HjvYrdMSC9tHrPK
	 jEC53Z92y/lCcqoSxn7y+9545AF05g9+VUOX6QDPcjkftKUgZA+7odSjnGNrpTsz4J
	 omW+RICXsDkWA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B232C539CF;
	Mon, 14 Dec 2026 06:34:13 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Date: Mon, 14 Dec 2026 14:34:11 +0800
Subject: [PATCH v11 4/7] dt-bindings: display/msm: dsi-controller: allow
 runtime reparenting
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
Message-Id: <20261214-rcg-v7-v11-4-dde6d57773d9@163.com>
References: <20261214-rcg-v7-v11-0-dde6d57773d9@163.com>
In-Reply-To: <20261214-rcg-v7-v11-0-dde6d57773d9@163.com>
To: konradybcio@kernel.org
Cc: Yong Zhang <zy349931@163.com>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797230050; l=3036;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=osEsljddmLZVOafRj+KaQGwxCEDU6+kUndRGIuEA2Sw=;
 b=SD45g38g85wveqhsvDNNJFz3zcWmyfXbERrSo2MFzNxpi2ug2WHBfFfMXsc/VmWK/YZkGv+ks
 YkTA0E37N9UCZOnIJWAP+oAhAfIH/Z8/KGSbj6Jk8HKSM6638g9xRj5
X-Developer-Key: i=zy349931@163.com; a=ed25519;
 pk=hK76ZUNMQCDoS1asHLzFDYD4z4nK3TOXKcb30dSPTVI=
X-Endpoint-Received: by B4 Relay for zy349931@163.com/20261214 with
 auth_id=1867
X-Original-From: Yong Zhang <zy349931@163.com>
Reply-To: zy349931@163.com
Content-Transfer-Encoding: 7bit

From: Yong Zhang <zy349931@163.com>

The DSI hosts on sm8550, sm8650 and sar2130p can take the DISPCC byte and
pixel source clocks plus the PHY PLL clocks, and reparent the source
clocks once the PHY has been enabled.  Add those clocks as optional
clocks for these compatibles.

Both forms stay valid: the legacy six-clock form with
assigned-clock-parents, and the new ten-clock form which does not need
them.  The clocks property accepts exactly one of the two counts, so a
partial list is rejected.

The assigned-clocks description still applies to the legacy form, so it
is left unchanged.

Signed-off-by: Yong Zhang <zy349931@163.com>
---
 .../bindings/display/msm/dsi-controller-main.yaml  | 45 ++++++++++++++++++++--
 1 file changed, 42 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/msm/dsi-controller-main.yaml b/Documentation/devicetree/bindings/display/msm/dsi-controller-main.yaml
index e4fd1cbbd..ab39e4c51 100644
--- a/Documentation/devicetree/bindings/display/msm/dsi-controller-main.yaml
+++ b/Documentation/devicetree/bindings/display/msm/dsi-controller-main.yaml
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
@@ -381,6 +378,48 @@ allOf:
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
+      oneOf:
+        - properties:
+            clocks:
+              minItems: 6
+              maxItems: 6
+            clock-names:
+              items:
+                - const: byte
+                - const: byte_intf
+                - const: pixel
+                - const: core
+                - const: iface
+                - const: bus
+          required:
+            - assigned-clocks
+            - assigned-clock-parents
+        - properties:
+            clocks:
+              minItems: 10
+              maxItems: 10
+            clock-names:
+              items:
+                - const: byte
+                - const: byte_intf
+                - const: pixel
+                - const: core
+                - const: iface
+                - const: bus
+                - const: dsi_pll_pixel
+                - const: dsi_pll_byte
+                - const: byte_src
+                - const: pixel_src
+
   - if:
       properties:
         compatible:

-- 
2.56.1


