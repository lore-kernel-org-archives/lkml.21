Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796693603;
	b=tK22DefDpirGBoyVRHp+JHo//268ZasxO3cC2AXyiUOvpJCWnAr+Vq5rIS+GbcBEMY7r
	 QpJWNHj1UDpmRYRz5Xw8DyX1pk79kPxx40INK42/gu5XkyLqMUBY1Lj0OBywQ3gubKo/X
	 EHhaVxImo7y6+DDmAYuyK8bHwZzrYNw13JI/tOYw3ZrfGQyNo/tQ/DMPFBH1IL6lIMleh
	 M17vYfUQK6qSu5vrVsN/fob1x2ijeoh11XjQixnyz9h297D6o5CCEGhMlpuAkQCckHkw1
	 Lgjj/7XcO7UK1EVlpYMkTGNeu/zzGrjVf5UTWwkPG9ZcFaeoD8pVeV5fbn1CpRuFzIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693603;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OcvK70HTxDAYwRsU7NI4lWdG2/7MHW1GN4xhcIo8BXg=;
	b=D1ko4QoGZH38q0h7qxPfacIWcH4X00HgTTuk59kJnPPzPdw7nsyiK8o5g2dcMWWeoBRU
	 Sv2mnZhPDH33uF6rGT0TnAdMBaS8f+1myxGEpVhaga02TQS66bEhauJ9FzJmAyQogMLZM
	 8wnlvjiUVoj9yAQui2fNQC5992U12SOjmWauJ35EynBnStiHVzKWK3tBOMnHsLlVnqupl
	 te+hAENbxpBBeR8rh7lO4sDHwXJqJmvbsQpWaoSjjiYeqoB9Xw+QrtKU5fc+kxZIM4WhR
	 DOuZkdnuU8Y6X06VdUVNULuxmAElMoTMy/yskvplG0SUbpb36ccqg7im3VRI/nTySTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OKz0v5Lu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33B8E606A334;
	Tue,  8 Dec 2026 01:33:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OKz0v5Lu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796693602;
	b=Deua+FFfG44FFJBxDzXu8L8jRblEs7DhWSxhml49fNyZZwQWXc8NCxnRBbksxfb0VN8w
	 RDignYiUOqoeyqdo1krm9KcBwKXIE/LH1jE8R3is6in5sYp4/eoyvyqswNBDv23krOVLH
	 4rilt+N+bExJjt5QhM7l4kl7cXQHLBFe00YldGJgYp08B1wYzqFHP2CXE2ARTHiR1kVHN
	 hKiYntNpEceRRmz2QZSWATeLdTdp2serUNv9+8CRRN+UVTBCGxHECbrZlHEqg12cJGm/m
	 5kChLtkNcB5+wDYZB3R4NTsE/RHbxu0XP0LqTYdqkt5igVlUkwqI7/uZDWLcDkalEJQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796693602;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OcvK70HTxDAYwRsU7NI4lWdG2/7MHW1GN4xhcIo8BXg=;
	b=LXioCmP5eyckJcjEAuEO/qp4jcVYe1jKH7FAfC8eEKg6pSEopCY5BfMtGVqrlYflBv+/
	 7/+A8Rteo3ocbTWpmuAM+c1N82Zlo7OWfYDS7Fh9TsxLrxEUKc6++SBsdLvkl0ML2PgZ0
	 XVob81wfpRCDygvzxxj4+STXfNwYZFwn4VECIB81tkMPyrTG/UwCrI4jAlBCK04oQOTrV
	 6sSO0kn4fU/MYIusjQw0o7QgFok/CemWcfdYEaAnuA4PJ0dFA+JNk7FIa7NaSJATqY7pN
	 pT717n7nJPa+xF6D6+5Uno9gTFk1M/Cy5s95B2hndOOc2oGiMZ9mqvAxNGLMXbPugCg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3434C1F00936;
	Tue,  8 Dec 2026 01:33:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796693602;
	bh=OcvK70HTxDAYwRsU7NI4lWdG2/7MHW1GN4xhcIo8BXg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OKz0v5LujayShBUpeA4TtChgh26giref+Jwtoky9N3S+jnghzKp08+6rrMF+MZaZw
	 ntMYtDy+cMP2QtBN3+vI6Fcrha6rzgbPAC6Nw5TDLbK3+o3uNefDE2oRyYFnX3kmui
	 1pxQMjgkHeTe0rRsdIpagaPUsQDmuRe3KIh2mw14cNTyQ1RrlrTHhK71jfeowGwheL
	 xLA7LpvkS2bRaQwAyGFCVpsoHQHUpMeeL+3cmziCMVpUSHHSL1muxqHFQUYoNQpF0z
	 6eKUa7/7PQTklRddy2r7mssps5sORLfRamJIDkLmgBCNGrZcf7d9a+z9PSCrgMMbON
	 vo9IBHt4Hw0Jw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B96CB5106A;
	Tue,  8 Dec 2026 01:33:21 +0000 (UTC)
From: Haipeng Lin via B4 Relay <devnull+jimmie.lin.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 20:33:00 -0500
Subject: [PATCH 1/2] dt-bindings: arm: qcom: Document Surface Pro 11 5G
 variants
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
Message-Id: <20261207-sp11-5g-dt-v1-1-d42a76be08b5@gmail.com>
References: <20261207-sp11-5g-dt-v1-0-d42a76be08b5@gmail.com>
In-Reply-To: <20261207-sp11-5g-dt-v1-0-d42a76be08b5@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Dale Whinham <daleyo@gmail.com>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Haipeng Lin <jimmie.lin@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796693601; l=1476;
 i=jimmie.lin@gmail.com; s=20261011; h=from:subject:message-id;
 bh=lE4HqOFtSyBHZYJaSEnafJlUurp3rCmMkG59J26x8NU=;
 b=XQPt/8VlvXFt7/+WLoSTtiEDFdpb79xJX9tR6b/lbJP5gqPajMj/Ya6D+GJoBEyr1Xy/NC60I
 p0VpDfMBBHEAolLYIeA4MBfC1qSLn93S3ENJp7T3kkYpU8ZfeOHh9QN
X-Developer-Key: i=jimmie.lin@gmail.com; a=ed25519;
 pk=3KDRF1RQ/9A7ZUVTdRVEZnVrGltdmq1bRocsOYeXezI=
X-Endpoint-Received: by B4 Relay for jimmie.lin@gmail.com/20261011 with
 auth_id=1164
X-Original-From: Haipeng Lin <jimmie.lin@gmail.com>
Reply-To: jimmie.lin@gmail.com
Content-Transfer-Encoding: 7bit

From: Haipeng Lin <jimmie.lin@gmail.com>

Document compatibles for the 5G variants of the Microsoft Surface Pro
11 (LCD X1P-64-100 and OLED X1E-80-100) with a Snapdragon X65 modem on
pcie5.

Use separate compatibles so only the 5G variants enable pcie5 and the
modem power rail.

Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index 23d12e07e20f..ed33560a3b0b 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -1304,6 +1304,13 @@ properties:
           - const: qcom,x1p64100
           - const: qcom,x1e80100
 
+      - items:
+          - const: microsoft,denali-lcd-5g
+          - const: microsoft,denali-lcd
+          - const: microsoft,denali
+          - const: qcom,x1p64100
+          - const: qcom,x1e80100
+
       - items:
           - enum:
               - asus,vivobook-s15
@@ -1347,6 +1354,12 @@ properties:
           - const: microsoft,denali
           - const: qcom,x1e80100
 
+      - items:
+          - const: microsoft,denali-oled-5g
+          - const: microsoft,denali-oled
+          - const: microsoft,denali
+          - const: qcom,x1e80100
+
       - items:
           - const: microsoft,surface-pro-12in
           - const: qcom,x1p42100

-- 
2.56.1


