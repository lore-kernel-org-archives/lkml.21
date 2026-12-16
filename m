Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797420255;
	b=TaPqNmUYEFej79OhjkH0CdJ+FZfvh/8u83uiO4ADSzTPlYf69ya+CJX0bFxpBTewsxIH
	 zl6j/5JoloMz76rFu2poCWlmcIJTp3mnWOsD2/jGluTbRKpF6UOPnTTbDBrUQqYMUUcsr
	 3spHa3OyiMOTqYRnS3URNa/c8xqUTPiTzutHQqxj3DtnN1pqceZCUjHFVuSOKcz1z28yX
	 1VpU+h7GT0RmrcxppmGUq5W60tIb/87am1i1xaTfN1RZpWYCQQJ5Gqdj43QykPLKsX5x+
	 tTpLpx9wOpV0+50pTUa4uf6Cd80VFGHU5JMlOQSV8mS8VAWk3kk7Bp2hciR5Ex0mo7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420255;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CON3Ag41YRrh/2cg2xMMuor3TXnevOHj03ZB6ipoF+8=;
	b=XKI1jLcSQbCrDLOn7ICTA3JJMitN/3auXGpHp4/LbP8Xq103WZLtC+93wMAtscfa4XSb
	 iPULZSHaf0EgjKtQZGJrWkaob9fKLTHHoSWxl8i+rwc0s69RgrVdzv/PF/hz2OIkNbe3/
	 xZlIWenOlNzqvX5mG2m6lAiixWMp5sAa+7HC42BUkA8uQ4dKnyPTa2R8oB/cIGz7w10ec
	 oA9W+a9B9O2gsgfVhqE/mg4XOC84x25CKyrkAJDOwWWAzhCpeiJm9mbePohI/kr2Da8ej
	 VDcZQAorSpcZ9TxIt0G5ZPSi2MP3fNcknf9Xb8wa1lP3l7Z6B39gkiY4CHG8YnlgyrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gLmITTue;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2747B606A32F;
	Wed, 16 Dec 2026 11:24:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gLmITTue
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797420254;
	b=FHM1jdYgpfzo6wzVpzAGHFNv+mDO1EfwotZxBni/woLgYO6CC/jq6Qx6ml9iBMGxKpnU
	 7QFg9OzNA1T2A0Z2bv/r0KRV0xwXFYfL8H0+rCF7Xt1j7/2cimhzpw47J86jVTsQYynjY
	 u3iacPHtd1S3B0eY5k/3dwTk/79XuSmNsJDHhvIL4Cgyu6k5WEPJ+S+aPdQC/35f5itty
	 AOViMHBTXPYyIJJDHVQ7jLN0O2U+uf8N7Myuv+Ao4gH/LcCBeFgrWkB4hEW0HvwOBKGUl
	 qKEJkBsq9NlDY78tk/PintKa2y36K2Vul+1w5bo3/wZ8MyswibiCq6evaL1UltiTV4Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420254;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CON3Ag41YRrh/2cg2xMMuor3TXnevOHj03ZB6ipoF+8=;
	b=xM20ZGh0+u6UJxpELdlwryM4M4HoseUpnAi+L0RsYv4hZXyceiPLwi7KfcgDQcbDBn8V
	 7p+kSvU5QQPRiC3nJ/dupP0DZdHfkWOOFDZ2oRVBUAzOyHcMWJErZBdMoZSkkGpxc1NAk
	 Hfye8LTrZIosqzQgp6V+pk2eaf2a0/Ic8Q37CgfO0F62+Fj7XV7WWwJGKcTokAYzVL5uV
	 uzLsQmI7mpyjAqFDQUnb6vRvD7USaJz1yFkFry+N3yYT2mIObUu8R4vNaT4mJ2zMOzePY
	 7i8jlLcpNzZoKJWnNeG3Wbyeha+5a6GG95BVUkTsuTafWp3hTdO+eXuueWQOsld44OA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8D52C1F01562;
	Wed, 16 Dec 2026 11:24:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797420254;
	bh=CON3Ag41YRrh/2cg2xMMuor3TXnevOHj03ZB6ipoF+8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gLmITTuecwNy8LT9BMsXiqWOwc5alOpbSdcxfBiWtUGZzRAWHs82sUWFKYOgSBiKP
	 jdh0GwMZWIfwD2QRTjqXAVYnLqrGqx4yl/wSAKQUHx6gw1O4eIVVbpAtpgxqsh2JBE
	 ysOFkw5jVsUrSCU2/4cntlBP2dG/+RIpWhsN+MpIP4f+NAPJeb0QvbCw1hsmmWuyTE
	 QO251Y/UUC+S0t/un+b76cCljwi/VCcHabkKO8GSsVKRC8NcOWxYjXyBvthb6fifQf
	 ek1SEMxYMsDQ9vWDGquxzcLSJQNnGMWg7BOPZWcE2qZPcoHg9m1JvwnOfO+X5mlNQx
	 9UaaXQm82nbGA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 158305464B;
	Wed, 16 Dec 2026 11:24:13 +0000 (UTC)
From: Jens Glathe via B4 Relay <devnull+jens.glathe.oldschoolsolutions.biz@kernel.org>
Date: Wed, 16 Dec 2026 12:23:46 +0100
Subject: [PATCH v2 1/7] dt-bindings: arm: qcom: Distinguish IdeaCentre Mini
 01Q8X10 SKUs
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
Message-Id: <20261216-x1-ideacentre-mini-prettify-v2-1-83980f537640@oldschoolsolutions.biz>
References: <20261216-x1-ideacentre-mini-prettify-v2-0-83980f537640@oldschoolsolutions.biz>
In-Reply-To: <20261216-x1-ideacentre-mini-prettify-v2-0-83980f537640@oldschoolsolutions.biz>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Mostafa Saleh <smostafa@google.com>, 
 Jens Glathe <jens.glathe@oldschoolsolutions.biz>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797420251; l=2028;
 i=jens.glathe@oldschoolsolutions.biz; s=20240919;
 h=from:subject:message-id;
 bh=5RZ/jFW20B7x0VK+VabBY6EzvYSL6uK97ERF83DrxO0=;
 b=Wr9Qzybkk02DML8AYbigMzy57fVreYPiHicIRosPxV6keaCYp3r4tVVh+VC7gLScOFJsOAKv5
 ykwrrOoqO7YAdBerqksJgjsvgXKssxOEpyG+nAI05YjgsPZmBQwlnbf
X-Developer-Key: i=jens.glathe@oldschoolsolutions.biz; a=ed25519;
 pk=JcRJqJc/y8LsxOlPakALD3juGfOKmFBWtO+GfELMJVg=
X-Endpoint-Received: by B4 Relay for
 jens.glathe@oldschoolsolutions.biz/20240919 with auth_id=216
X-Original-From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
Reply-To: jens.glathe@oldschoolsolutions.biz
Content-Transfer-Encoding: 7bit

From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>

The Lenovo IdeaCentre Mini 01Q8X10 exists on both X1E80100 (Hamoa) and
X1P42100 (Purwa). A single two-entry compatible cannot tell those
device trees apart.

Move the board out of the generic X1E80100 enum and document two
three-entry lists:

  lenovo,hamoa-ideacentre-mini-01q8x10, lenovo,ideacentre-mini-01q8x10,
  qcom,x1e80100

  lenovo,purwa-ideacentre-mini-01q8x10, lenovo,ideacentre-mini-01q8x10,
  qcom,x1p42100

Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index d659fb0000365..d66c07c9c55d1 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -1283,6 +1283,11 @@ properties:
           - const: qcom,x1e001de
           - const: qcom,x1e80100
 
+      - items:
+          - const: lenovo,hamoa-ideacentre-mini-01q8x10
+          - const: lenovo,ideacentre-mini-01q8x10
+          - const: qcom,x1e80100
+
       - items:
           - enum:
               - lenovo,thinkpad-t14s-lcd
@@ -1315,7 +1320,6 @@ properties:
               - honor,magicbook-art-14-snapdragon
               - hp,elitebook-ultra-g1q
               - hp,omnibook-x14
-              - lenovo,ideacentre-mini-01q8x10
               - lenovo,yoga-slim7x
               - microsoft,romulus13
               - microsoft,romulus15
@@ -1348,6 +1352,11 @@ properties:
           - const: microsoft,denali
           - const: qcom,x1e80100
 
+      - items:
+          - const: lenovo,purwa-ideacentre-mini-01q8x10
+          - const: lenovo,ideacentre-mini-01q8x10
+          - const: qcom,x1p42100
+
       - items:
           - const: microsoft,surface-pro-12in
           - const: qcom,x1p42100

-- 
2.53.0


