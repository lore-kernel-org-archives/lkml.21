Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797216453;
	b=5Zm2iqiG4aC4GQW1JZlHJEbLGNZJtSkxcmk7YIstTegJ0VVk2tr5Gyup7KeQs4H4IXqe
	 EWWwhuPWxGspujcSBnu0poy+gp54YFYqhFymwapjHxAUJq5IgPbOq8BXfWRk/wCT67zVL
	 DmywJ7QJWbVItfMsyOZeJKpv/Et6CK4T7AzW946zBjsp4lvqy3dW1QE+2kLAKM4gc4CYB
	 5gi8shN3bh/79ELf2n9NvF80NP6kPf9lGEGX+6flgRIEyRqFlGEHtqX8oZTjwcELRobAQ
	 jqYy+RKXv7YzdlPojI0UIoALKEA+GM8LXFV3u0DOiJDNM1jKzxrKRHFTM1xtOOPacew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216453;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fwljxjx7nU7Z0oompsaMp8aC7QuCGvOqmxWQvdeoibY=;
	b=bPZ2ivyfGr68YApHZoKTiMv5nRU4HszVS1PeYETmYWqBeWdgq9fpEqql0wzAHJm8QOw3
	 yJ1EcQLGyFLAA0X6/LX96FMLEZVl+1fwTS8oYr86ZXDbuGT/C7TpbDC0cTcHOsYnkPvr0
	 ooSfwS5lbHWtTof5p1pv4VtrEpMp+NVidcueX1E8Z/lYuXRV3k8Uhy0XBumObgvjwy0TV
	 oFSFjTbZhxjjOD2r900nrqCCQ5uZqgpV8TmLkA4f6FZi0pZ4E7df/EZl7eVgPBNUxyBQE
	 8sD6w90/kcbOvnFrblCQQNQgxpKUkkqvNyj5Vu+0sLYiyJPDWMHTybDcSJiDdNb4K2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QS3fNz0L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03DAF606A33E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:47:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QS3fNz0L
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797216452;
	b=iDDjeHWLrEZA/5UNa8EAQ1FRrRSCKTPnH5mENtCJquys5kQUPiRvzTrj1w7xxGt6lm18
	 nKnznsQe+6j1dFvmwiHrTsxdCeOryQoJqLP4JD9Omh63bcd6NggVPfZsptBF7a7KkDAF/
	 SBmDznRbvDfSwYzM8Q7fERTlzg2kwtgNnpZ2ErTppVF8WCIGibeaf35PN9Hfl4ykBCii1
	 bx4DhZpw7rGckHaeAyIZAnxVv+UD8vuZd8r1lD3Vfeu/TfsGgUBI5j85Svfw176CxXMLS
	 11ARhm34a839zqVXdXrB7JnEYF23TkgOuEps7NwToOkHlxhEQJlcMO7Hd+F2mcXQW7g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797216452;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fwljxjx7nU7Z0oompsaMp8aC7QuCGvOqmxWQvdeoibY=;
	b=20ve/aHxwNJmaIlSGrs6R0DvIHoThgsPvyeQrAEdBy6/UZDCeWeHssIs2CVhAO4ylA4s
	 uarPl8J37s4FYNKI5ZjYYXkcUzrkuzsfnC6jbkOQh5lJOBctfKBAApAYwhe53qip+tF3Y
	 iAj/nfINCtWb9n22JNi/5wtfWH/6Nt4rbJ3eWC46vCedKkdrCqmBaKzl9oi+wN5Ol0f5q
	 Be5/bHzWym26rdwEgnDBkww87kv7GfFMXC87UDjQ+nqxpV8e1dRzQfXojRf2v+Uo7LgIO
	 ZWzPixWuCKLcIOOJvDDukMUb62uHbP341f4L34IdPBly/zQoZ8/0l5DXtqYhQ9V/bDQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 098271F01568;
	Mon, 14 Dec 2026 02:47:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216452;
	bh=fwljxjx7nU7Z0oompsaMp8aC7QuCGvOqmxWQvdeoibY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QS3fNz0LzWKP2HpVXHqw3TegLyABxYnTHIYqdHxXrMeF38xs8VAqeuB/UxIQJZIWW
	 tIiYQmyWJAl0jXZ0LK+hOJj6JhbhzrzmGx3AwyKHE7jspO6qdoP+Vq7OVcFFyftwMX
	 1o2q/gzi4LkCgpdA/ijOO2xxYNuC4Rct6mVi5hs0FCZUIRiUskGZvNI+d0Fg0k8d/H
	 yLYU853aXw236ssPEjI/VHF/fQww7QAtkPCnmhONApWXjn4g6rSqcH3MU/FmNJ9jxh
	 1Ab/4UrID+3tNDWL5bDbE9nPWIzp6s6ojKievUJgB0Idr/P0yadqMzZEgZTZuHYE8T
	 LZ+B94GJLHcFA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8B7EF53875;
	Mon, 14 Dec 2026 02:47:31 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Date: Mon, 14 Dec 2026 10:47:29 +0800
Subject: [PATCH v9 4/7] dt-bindings: display/msm: dsi-controller: allow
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
Message-Id: <20261214-rcg-v7-v9-4-43a04ed7c811@163.com>
References: <20261214-rcg-v7-v9-0-43a04ed7c811@163.com>
In-Reply-To: <20261214-rcg-v7-v9-0-43a04ed7c811@163.com>
To: konradybcio@kernel.org
Cc: Yong Zhang <zy349931@163.com>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797216448; l=3036;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=osEsljddmLZVOafRj+KaQGwxCEDU6+kUndRGIuEA2Sw=;
 b=hBPX80/3BQ5OFSEi84bmAQI2UvSbUyjifyLHTIo2GCFfSCj9iOT16+pUlwFB5gUUKz8T04qSI
 0KLnWjXh94bDXIES7N+xTY3FbKawnLcx6Sgu1cjilu6Mb2dZW8CM56M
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


