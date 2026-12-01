Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796125021;
	b=oUinBJ70XGLB1a0f0nvnz43e/8R1b7b1Avgw3IVHNiKZYkpq7EVcbUKRFeTvtQ9RsR+G
	 b1ppGBXktwugcKwScG5t0J5m+/eitz7nb+5pvI08T5yyA5Pk5LyvNmqqzrFE9zhIwCELC
	 waAK094FXEaRT9DBFt2+dLWe1ZXbm7O8vD9kgxoS/lMvPk1HcyhZKgULGF+zWiyDkrjLj
	 9hX1Zu+TY1tjgp37gI9G0uLbRQ/N+z9JwTYnhFyeHIZxnt5ULJBRWzaUeGe1Efmq3Lsdx
	 BxoSrPqOx5uZJxRwu2VfQnj5mUyB1CUfecOPyeT0oY3iyZqUq+EbrxgOEDkdXQpZbuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125021;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nsBVxVNPQLu/NGbi+O2nxGnqSUK8rgi+DshqJL23rJU=;
	b=tb5tiZ/q2u89uUbSJFZ3CzGDZfM6qjEWB2m+l/1RbgAnZy3ga4qr9c0/6hTUGMhNkUcp
	 Kp7GkfQuAoVk75Z0Iig0s0GsKvBt3VLJ8xCTn9FIR0IxVhyXxo7gXC7rszeRqJ2SJDzQe
	 bPW5NTUT8pzLNdvZg7aoB8d6fYlFGuqImu8Kkn2fydN3SpW3KoZD3LeZaC32AMvrb98a2
	 4hqemBdEZRNduWXuTFw3s+15Igi+c2Vanzy4d6hazGYuNh6mNA1epcW2LqralyJ3+dVwz
	 i5EE3gdTYO757LmoTKOJyEIiP6LC0lrzGi1Xu/64E3gMBQs1GE89zZ20yYGIL8z8UFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TusjygoE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53138606A32D;
	Tue,  1 Dec 2026 11:37:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TusjygoE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796125021;
	b=vMcyn2o7V0mmWqShhO0WqCmCguRJGHmTZdRzCbLlyZ7xCTMNWW5AMxHvNPsrAnPOQxwb
	 J+BFglcibsNZSFe/L58IcMN4XWFZToCVg9Z/FipKtheliQLbwZQW7fSOhKbgMOGNerHaZ
	 QBZ5g8gQsqXRYAkVxPvU/XJtTA1pY+QEUOlL4uXuZD4sysKr3nj5gLIMFTB8c+PLIGtok
	 5qMQb8t+9KujH2j6Toga+iAYiVVrfkFpJ08RTNi7RkCs+OSWyzI7FxSt17iiGkoUMeCbI
	 cMZ4wsf4ksy4AFhH1a1ni10qlPqJoppkIT7P4GrBoTQWkpF2mwHJ9zSnMkBORKVvpBg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796125021;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nsBVxVNPQLu/NGbi+O2nxGnqSUK8rgi+DshqJL23rJU=;
	b=KBFobwWPpkC9q6W/nbxjA0F0l3P679lgnlFe8MYOsbbz+6ZsfvVMDZjQog6cfCnVzSnv
	 7ia5KNm3Bvb7sqoVZN89QqlzlfsUWxgcaczPmQ+MG6Pn/F2gO1QsAVhyUGDhep+wW/XdP
	 ut8HH6n5+4r6LwrhLpngPOFqdc5mA27Abb+JwX4O8w1li53IQqjmIT3LBn7vkJULYxWP4
	 UDRjeTNeCRAhvA59tuEg00snsPDnygSdd+u2T2UaBz/7pID31tEmWAqDIyvXyuqycTktH
	 uueeaLF30/cQ5gJqN5G8s9SgixL/R0EpF8ULK+iiIBIJutoouDsK3jHiFBjPoxc0nmw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 771E51F00899;
	Tue,  1 Dec 2026 11:36:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796125021;
	bh=nsBVxVNPQLu/NGbi+O2nxGnqSUK8rgi+DshqJL23rJU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TusjygoE+ZM16jO2C0X23LLkt8yvLJN2aAIJLA7EMJ8ikv82jlU8Y4WOOoUkyjKbf
	 x9m28mD3PtgjBH5PkD2/JHPS4T12TY25AnTmgP1jMOaxJnZMjUaTP6OY1kwweBCRTl
	 5hpACnh0jHsu/pd2RpxNyuchI6a1+Sb1Rr+bF5j8DdkzHGEkKKk0ZxVuIIoEL9+BE5
	 HLOa0iWitfd6OR2XdTPQwJvthsGI2HbZbAP4CIz5b3wIP+mR1RmnsokO6U8/CWw8gu
	 JfspASK/TxqRtxgzqsK+O0i0DPquAlCMQVmgV1XgmmoRVik8eco4eEvWtMAv+Juxvx
	 bkM9BJaa197NA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EDF064ED88;
	Tue,  1 Dec 2026 11:36:44 +0000 (UTC)
From: Birk Skyum via B4 Relay <devnull+birk.skyum.pm.me@kernel.org>
Date: Tue, 01 Dec 2026 12:36:44 +0100
Subject: [PATCH 1/2] dt-bindings: arm: qcom: Add the ASUS ProArt PZ14
 (HT7407NA)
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
Message-Id: <20261201-qcom-asus-proart-pz14-v1-1-84d98e88d8d2@pm.me>
References: <20261201-qcom-asus-proart-pz14-v1-0-84d98e88d8d2@pm.me>
In-Reply-To: <20261201-qcom-asus-proart-pz14-v1-0-84d98e88d8d2@pm.me>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Birk Skyum <birk.skyum@pm.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796125004; l=863;
 i=birk.skyum@pm.me; s=20261201; h=from:subject:message-id;
 bh=Su3W4hrlsM1VyvzGyae1ZCfaYi5g5EQli4NtXUsR6+A=;
 b=7D+lahaQSMd4GaJ/1Xr/yws1yChRR8TgtXCuCDmO9AbI8HEuNT5a5TVYtR6cLFxKM8U5Mchgw
 xCCnRpiCNYRCXcA1fkDph3g3SYWTGhecEnjnLVs7+RsriUyzsRym/Z8
X-Developer-Key: i=birk.skyum@pm.me; a=ed25519;
 pk=larBsKApouuUWo4r/sm8B5rrJR9lnlpxuR0Cc29nYu8=
X-Endpoint-Received: by B4 Relay for birk.skyum@pm.me/20261201 with
 auth_id=1710
X-Original-From: Birk Skyum <birk.skyum@pm.me>
Reply-To: birk.skyum@pm.me
Content-Transfer-Encoding: 7bit

From: Birk Skyum <birk.skyum@pm.me>

The ASUS ProArt PZ14 (HT7407NA) is a 14 inch tablet with a detachable
keyboard cover, built on the Snapdragon X2 Elite X2E-88-100. Add its
compatible to the Glymur boards.

Signed-off-by: Birk Skyum <birk.skyum@pm.me>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index a71577958..caf6db480 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -97,6 +97,7 @@ properties:
       - items:
           - enum:
               - asus,ascent-qn10
+              - asus,proart-pz14-ht7407na
               - asus,zenbook-a14-ux3407na
               - asus,zenbook-a16-ux3607oa
               - hp,elitebook-x-g2q

-- 
2.56.0


