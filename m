Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797235432;
	b=pBVCLytrVqPh+uy7rttiz6K6R0owaqLOsxLVGjdLyeLvEHupXSoiO2PCSwg0Zh2IfOUA
	 tJ0HT1qwmth+Z3YsDaLhQ8bmH83x09EfAlWuf4CtqkKzJ6T4RmZgFUmZ2NYLVE2uzWQju
	 tXM4yZrn+4ZYHMjwncNibG1bE/q6xzyaKIrCULX+x1pslyQoFoZtGnAAA5LQlnGhZddXV
	 S85FVBFmw4tNOwYsarSDUgvqbVBIflKiHSdeHAm2wXFmt/quLkrl1qmkBu+Ibsg39/FmX
	 v83uQ9rFn5dmUk6ltAMs5f9FrinXm5ij/blgELcbFLGOQ7fO35vUFXH3S7pQfC7LZLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235432;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fwljxjx7nU7Z0oompsaMp8aC7QuCGvOqmxWQvdeoibY=;
	b=YR23Zc0W8Fs7+JT7DfvhN1PX9CdppgXxB23JiVKlvL18/zstSVdvtDdjj8/FbQLrSdls
	 XjH5WwZWOnkk7RylV1U6R+w/WwTrQQeGMcOcDNKWso4J8R4aaX60mRMa/Vj2belwb5kIr
	 6B9CGhrCtXVjeZXpcyFxG12VFJHsSQ8EXs2j7nv8L91NsAfN7j7SBZR+HJY1xs42KugbX
	 +ex/QDeH+2YH50aspYNIlhqk8mPo9Z0UpsR4VpuNM/FJZCvDYa6Jxp5sA6QYBQnfwmSwy
	 B7RyGTeWD+8tQF49Ye5i3zt1f4K6UoOm6yD8aIcvRl0n2uMxWn/2rMQg+UPKlNGwcVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ao1V6IF1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD775606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:03:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ao1V6IF1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797235432;
	b=U6V/6Jw3my3ZwgDpMnvj7uRnFde8QXWhW5uocT8CTWMnl3WKHl0vNw/2EpVAsHrgccSF
	 4tDmzn9thGghyJsD/0/sL7WMyYSqW48HAnkrX0lmmTA9KV9EbY8lfknZ4UgGuOcXSeR7J
	 Rp+1AFGbEbLIkZhu9A1xuUMKilwUM5h6ugjX8dUflHtKHeM0dZ27gmIqFpXAXCOdkp6uh
	 5C5n2R5ev+sRUmiParbHv28fVNaFYRuSTzq7FRT0AF5BBGh0wB2NQS1yrKyZs747J0ZfY
	 a1uID5TGq+kFxPqpqWVGfAuyCwEPfTVazisB5Np3k6t5eQuxCnIVS7y5k31OIYeFlcw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797235432;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fwljxjx7nU7Z0oompsaMp8aC7QuCGvOqmxWQvdeoibY=;
	b=qcpsxvXOcY235MUjMEwsOVF/uoHA5iFCuoh5m606PVEWgYDk1zBEEb6NKbXMODDpQg0z
	 1WPvMqc5p5CpE5QdqEerGtjoPkqAC3XMSY8fs+4oTSfIJtxhUxEu1bz6dNlBvONi5AZfL
	 lILxe6gvIpB6Ji909P0hH5ryMfgvWtV4TqaQOSQmgtk4BF2snWulR3wmkXEb1vAYwxvew
	 0JAVD5Br9jzoup+2ZBEyFdC+oxmn/5PoGCDtfUmlo489KyU1qkSFD1BaCVJrIav2GLlq5
	 1rpGTFGPwTCR4Ky0VdhI6SogXnEPDX059mdlcsxDPtHlNmDfLU4PQO0Qx0bwiZMNuXQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 13F021F01563;
	Mon, 14 Dec 2026 08:03:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797235432;
	bh=fwljxjx7nU7Z0oompsaMp8aC7QuCGvOqmxWQvdeoibY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ao1V6IF1s7wc9nhY48tqAScsPzby9wyCVV/UHq1aF28yJ/+pCDeSSstCw+zSW7gQx
	 20kou1waeatXU/oq/jlu5eQ3wIT+nCMrVS1mL6+WlNiacluLAzZFQxVDC7ARY41veL
	 0IpWgWX9OWr2fwSDceD2PRNJkNeeAHyV/fD2P5GRKJxZaYEs/d5xdDaGuhPsjWZdHh
	 CaWOQRoNGTDLcR2tsTM1YBezVoSccUeU0Da4opmayPMMWi4LjfwquDnnNSrcHD03Je
	 zNbXOd3yEcXJvNDXhXL/8mriIoguHjNnWbkLPO6eHYXIvLxbWfSK9UZbc4zaqXWyD+
	 kl+BYfvR227tA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9830753A55;
	Mon, 14 Dec 2026 08:03:51 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Date: Mon, 14 Dec 2026 16:03:48 +0800
Subject: [PATCH v13 1/3] dt-bindings: display/msm: dsi-controller: allow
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
Message-Id: <20261214-rcg-v7-v13-1-be20967942fe@163.com>
References: <20261214-rcg-v7-v13-0-be20967942fe@163.com>
In-Reply-To: <20261214-rcg-v7-v13-0-be20967942fe@163.com>
To: konradybcio@kernel.org
Cc: Yong Zhang <zy349931@163.com>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797235429; l=3036;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=osEsljddmLZVOafRj+KaQGwxCEDU6+kUndRGIuEA2Sw=;
 b=lD8eOPqk66ZevBdhcRtlDPVxLN9XNOOAYXUvpOEgKtE//vrM8J/DDsIOf4VwOGZxTkqSYS3Vz
 3bCgrrB0K7yCKyaTb8LIODPRrITZRnwPnWI1L/SMyb/ZCMFutBA9Enp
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


