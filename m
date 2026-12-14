Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797233398;
	b=b7w9OlZc2PNSKBzRh5OIoCgf4+8hX8agFfmXTch9Vhddg92GpisagRHFPYH0NahDRs/J
	 nlw37CkQZoxvFqhodrb1ark+gByd/sTRYjXbMQXrR/fNnSJpwRm2dJDnGQG83fPR/ib0t
	 kccsG0wIPoWmP8RlpBJNtHqMdA8YoKnexPqsMX3jSdcX+hagX006AtjIEWeSoyf5XRumD
	 Yc3mVNnkeoFIQHOEEZO4PQ5NlcsY3oAS8dtF4c3C4YgI0Yjys0RnH9b6B8A1FyjB0sUiJ
	 xN395TWQ+zbp+vLS4E8MMhsrKftsnil7l/6/cx3JF14FN619JXHLdVycTMe+cJM/3Gw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233398;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fwljxjx7nU7Z0oompsaMp8aC7QuCGvOqmxWQvdeoibY=;
	b=AlvvlWlqMK9HTmTf9YcEY4vpyYPDKFa78HHCJOzxVbzxSet6LwDZPEa+8il9EOy63v7a
	 obGvBSoXcbyBpCetVNHo8ulZbpq3zvyaTpHOtLX2zZsWE/FmQMofToFKhAMdIk+5hrnZL
	 0CjPnjF/EjT8g3LLNM26O5F4JvG8ptx9ZwV8advf7qg3upUEk526mdER5dvfonV/Puw1d
	 7gvblCP6YoI6rDFT1rFk3ulELYCtm7mQ13nh04978/h0YYPWUS+sVKlcW7mQNlaTRszFw
	 xMOAUjVfHPxZNqUgCi01hjuAwG/jhuh/e9mNg4LO+qoJN6IJ3RkY1FnBhZfL/F14bVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nHQ0ip2T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 062FB606A334
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:29:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nHQ0ip2T
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797233397;
	b=Q+lDFUAFU9VhzqZIkRkw2NEsyxU3z/0ONJ9deji727ATQIkcUGPSZ1hGLoY4ng4jy+mc
	 wr+0h196BvWxwyuPvJJqs2MLfWcCYcX0f2IoqOkyjwbiXeyBjP4yU/3o3rPyuCwqug61j
	 5Qm+j7ozxLdTy4TPaVNolBXfG/63Wp5No6x5ZkMaugLSkohzjwrlLmjBIbBOroO9m3v05
	 THCGukOEFxYpvIr+XW/1g9xtBbg7ebsJASGRHT8ZOrzEpo81VANgMQSciI6tZ5bMyP8zq
	 TzfWkvTV2BFKl/bzjJoExFy+XeR8qGQw4iN76Ahjj+EifNEek1+37KeoxVV3HAxQeqw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797233397;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fwljxjx7nU7Z0oompsaMp8aC7QuCGvOqmxWQvdeoibY=;
	b=E+PpOghrLKB+cJfQXXKMXsMmULk4H97UlDl1VoQnhkxvqP5BOhd5t2bs65/TolikA71l
	 BbfkN4QoN5zX6U7o6wjTA+N/GH93N19RKBXLARQ9ZiqDS3MzIAknB520z1ULjbZO7kuXH
	 hTqGdh10puPFgGjcU9Mw7Rbn1Iw4fVnuWm4Efiz5LVGUJvhVWcmi3PeAAiFI1sE4pBfjc
	 r7FK6dI/IW/bV5TRH0+TyWSUT6MJ8wyprfAsJvalXFCgI7IUj/Y19gpfxuMVde+NNeoRP
	 boCnZn3EQhgNPxFu/jHGaxqZAlKvTI4TNvrsx5F4yFxrj7Ozvxpi+IRbMnWssXchn9Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9DE111F01565;
	Mon, 14 Dec 2026 07:29:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233397;
	bh=fwljxjx7nU7Z0oompsaMp8aC7QuCGvOqmxWQvdeoibY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nHQ0ip2TKtwt3GcP75ygfAe7Xxp2rMQBI9FqgJDbZWjXlFa3jsqWG0U0xvfFxZrSJ
	 ccZELYP1DrtvLlXYv82/lI4kYVlhFyCwGEHKOxXbTRu7pk1C0kDdV767Npha3qz1M9
	 aFsRUZloMzDQ5z7DOj5IYPj4TfHXbFZQKC3ZraTlphh1lyEK883sHMbVm18NBgjTpT
	 UOvN0m8CIpKVc9Lc8CljfFLTIx+qN5glqjIDs/+Z/ddjnHUy9A+NS1xQw17xgFbB1Q
	 1ok7L+RFf/UZX+MHICFHQpfBK2N7GWmcUqf0GEbnrzEK78pdkM+8obqEDeN0DtSQfY
	 HLDg5DprBduPQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2BD8D53A31;
	Mon, 14 Dec 2026 07:29:56 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Date: Mon, 14 Dec 2026 15:29:51 +0800
Subject: [PATCH v12 1/4] dt-bindings: display/msm: dsi-controller: allow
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
Message-Id: <20261214-rcg-v7-v12-1-215de15749cb@163.com>
References: <20261214-rcg-v7-v12-0-215de15749cb@163.com>
In-Reply-To: <20261214-rcg-v7-v12-0-215de15749cb@163.com>
To: konradybcio@kernel.org
Cc: Yong Zhang <zy349931@163.com>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797233394; l=3036;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=osEsljddmLZVOafRj+KaQGwxCEDU6+kUndRGIuEA2Sw=;
 b=Xa0ug6Vn5REi38F/kM+xLr0WyE+zS56IJ+JwKXEZL7JVWribV3gGAL7UTxn08X+yZmP6EcHSH
 MAzxl84T25xAPbfCJj0Iv1AkPxg/AMGjDZfaNccpWJrtUJjgjkBtJC5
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


