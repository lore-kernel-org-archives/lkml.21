Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796598471;
	b=GMt4Iq4u0LZJtItUfGjjuDfuXK7hIxbEJZbzvQClpLga0Gyclj9+zJ5R+X7FPDWdlfOw
	 dWfH9eisCw0Gr+4TfSf3yRBcDe6NetjUJkGnMVdxST8+9I9MpBW7qN16je8BoCDtUsas7
	 rNp5llLzine7St/ZTuziCWDFt1dHv4sy7XWv0R7b+UN+5AHa8l0AVj7ek4W6kvWy2XRq5
	 lAQwFZ/keF9EVEYWBs0aS6Hl3iraiYw4c3Tv9k7vmv7cf9bHcOPeIyEsHAiDECcToJY1C
	 rlglzrMPe2uZVXVIhPeK1mVowvDOyCLgzH9H/76+3ZoXBGvb90v/6/jUoWBxaZ3Qogw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598471;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=njjXkHwiNxGX4V8JsVj0n5oWsSeYmXSyydFbVMihSEw=;
	b=s0uhhEDOntJCZY0rpzpQ/U1bxHPA6CpXhrxj11fb8id4SgSTzYBCCFJ0X63JSEb/vyJp
	 oKteHf6CyBYlgSvQmpCnuH760LJFC6MW+yPbQRDDHzd7W2ctetjbrD5O538Bh86IeBpK5
	 Az6Z0dsMnMmT5IGd0lBdNR6dyVapHyeW63yGK+zMymcREq+kBj2FEgQWMJtuDRTxi8HSH
	 KMpd3VV4bv6taZoG/Vt5t1T1OrZQXaEUIthiTVjHRwGUIr9JgXOf4f4BlmeZGdcaJCrQQ
	 W1Rp1TW6niVqgTO9hWVqAoh6flXg7H8D02fMKSSBgeffyQh3u3a+TvwaYDZ8zBjjiLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nJLcbz2Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85DAB606A333;
	Sun,  6 Dec 2026 23:07:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nJLcbz2Q
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796598471;
	b=Ap8GUiKopq5XjbF8WSgnkzW0gEA3bYpzkbQmHaSx1q3r6aIOH1PCQPJF6+qF8VivCexK
	 mTJSoLSTj9dVS08v0QDAAhFZ249uCxETdFQcmIZFsBf5Hx1GhSFU4tr5xIDW6A5klElUO
	 b/V9Y3YnXwJmA//s5988Ta9Vp9PpsdeobZ5j7uLLwXgLP+nWzOfJZhjfgx3zVLz/smj5l
	 lYCboUGYataCC10+2p+w12nVPeFySO207d/6Mrw8di6QFVNvKWEakKtuq8wnNLLZvm8Gg
	 HSB6GWSLeEZzhk3jEgndtqYf7Ddr+xdM5/zyjypVwDwYNR7LQKMxKFVdgjl90n9jjDg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796598471;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=njjXkHwiNxGX4V8JsVj0n5oWsSeYmXSyydFbVMihSEw=;
	b=b+OTmWi5H9x5gHqmL0sUFXJqXb58EYZZVUjYUp8CM//xOuhKJv/N/HtMksNFnWJqAMa5
	 cNatEGCx0AT5DyQSXb5RfOCLxcLm4qH5EHzr5aRZ/aixq9N0P1V3LcfwByibav3Yrbfrs
	 Q13d3LZ8YePU0kIzhEV/v6bPRe/ufOb5QjE2A09aLbn/7FbQS+Gh10I5ZakcyD1tnEP2m
	 JcAivylEmZcRzSrVeqhwfguVO0N7sHH/P9Xnb3GidltPJpSvoXoiqGE4BzXge7uVEUJbV
	 AIdr5v1uLLCAc1e/HvCsQ2GVp/YZtRFQA0C7kueehHou5D/2Xl+n+GtFrl90j0J4vNg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 543E41F00A12;
	Sun,  6 Dec 2026 23:07:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796598471;
	bh=njjXkHwiNxGX4V8JsVj0n5oWsSeYmXSyydFbVMihSEw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nJLcbz2QlwVpFxVDtESCwTXGfYOny5StxUO3f9q8bWLuVBKh+BpmY/+/UDRxWS3cP
	 Qjs2RFG603UyXNzRPZu9tkLq2Tkv5qr+y/mdxwLlc+5UfadjZtGUrkQvsZsj2zrwOX
	 G0X2LcKvXyB8js7lqjE14Ij2dFKyT2m1TlImla9R3iIE9fPoQ/Fju6OFW76nOy54M5
	 VbvjZikwgGxva48kzayo/3RlOEnXgwlDg1fc8eb9AWifE2ntqF6GSdZw3dQHFZzTaf
	 FEx6xKVwxUQrUQGYf8yqf/BdkX8ht6R+J/CRZDUoQdMmzQT244r1TVju8Sdtp0u9oj
	 nXg3hr6hYvrzA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D19AA50993;
	Sun,  6 Dec 2026 23:07:49 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay <devnull+gollusciolorenzo.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 00:07:47 +0100
Subject: [PATCH v2 1/2] dt-bindings: arm: qcom: Add OnePlus Pad 3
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
Message-Id: <20261207-arm64-dts-sm8750-oneplus-erhai-v2-1-e905e28a1857@gmail.com>
References: <20261207-arm64-dts-sm8750-oneplus-erhai-v2-0-e905e28a1857@gmail.com>
In-Reply-To: <20261207-arm64-dts-sm8750-oneplus-erhai-v2-0-e905e28a1857@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Lorenzo Golluscio <gollusciolorenzo@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796598468; l=778;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=jDw2NlIiSaPmulgRjW+FQtaCLuxlKuHhv22iMapbKl8=;
 b=uf1gZoEl7QHGRwI7qpCHwEZTGJW/Frhf5gRcKUbQpawxA/9k3FFtwvODY4W3Xcm6abdIFTy5V
 UfIFa/s2atiBFjuNA+H5IGLS4RQP49CG3jm84KyJeX6tuFEkq8XN+gg
X-Developer-Key: i=gollusciolorenzo@gmail.com; a=ed25519;
 pk=vjvEHm9EM/iCs/65F4jmg3XrFaZZvYGvZQRkjy5izFE=
X-Endpoint-Received: by B4 Relay for gollusciolorenzo@gmail.com/default
 with auth_id=1767
X-Original-From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Reply-To: gollusciolorenzo@gmail.com
Content-Transfer-Encoding: 7bit

From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

Document the compatible string for the OnePlus Pad 3 (codename erhai),
a tablet based on the Qualcomm Snapdragon 8 Elite (SM8750) SoC.

Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index badf99e92..4aaffa765 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -1270,6 +1270,7 @@ properties:
 
       - items:
           - enum:
+              - oneplus,erhai
               - qcom,sm8750-mtp
               - qcom,sm8750-qrd
           - const: qcom,sm8750

-- 
2.56.1


