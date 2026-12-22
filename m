Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797908131;
	b=aNjsG7yRxn2bleLLTGTB3siyQ6C0Tbe8HNKUApGetA1cM/bkKfLSvjxHedrUE2vYpPIY
	 o60/jXsDEPdJz7LiiJrK45oaK0+Fb+hWwPyHYEmA6Rwm7fjmlK+3kgJkDTkWpQ8u0LSPk
	 ransVp0ZEZYDgCEhfYT+AA27NEa+TQ72wZFdko7iKD2vXR0XU7CwKxoDDt3GQscFW6qof
	 B7M0oyhl/UBHJ2pHuSsl8rVJW9nSQ1JLz8TIQhyeaG/VXkhH/HeYdWulFwfWJEdf6Nu6h
	 PZMNSruUXPap8KGqilMGoUeiLm6V5Pnf6bn9YG8UFnGZl3ze0OZEaQBcRivXF1QS7nA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908131;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SHKX7GUYxqiJKCuRFQQYBnJvWljwes93+Z/B3sGIb88=;
	b=UyR8zaYgMJPHy0WcRZqB1iiIaNsIUckS6rxg8orHH2IJ/TjsJBnZJaQn/JHfNw7S9uUK
	 mZ90uNCuLY4aEuvBNN4SZNpkU2MAxOgSXBYV19OTYLEQ6/4uBZ71b8aVJW9s0I14P+EB2
	 0rAgK9pPtkOuuvcn6vfRNg1NBYHq4CkA7vRQDxT1DHj9ym1DNbwo6IyfmepihrVA+dCpl
	 HUDA0xn6IeKO3+Y+3v496pjGoo0Mnw5JmGAWMGnxqcRMdhgjw+Fl7Ek0kjCzhY84T94gM
	 /zt72Xcdvxm4KNMjoKyA4q/nvHDNIIk5v3xiK6ui97oi6oL71inaUEVr3E8k6mC239w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LFzB82c4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E19E606A337;
	Tue, 22 Dec 2026 02:55:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LFzB82c4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797908131;
	b=YQBU43VjaIf39GDirXii36RpnPy8Y3WO4QKG3MhOzZxu/7QV0vzetLvEmSsbOdJUieM1
	 /R/IO6ksrXAyTuo31ICnZ78f0Qg3AfpZ7XoQpURLGRGXFwHmQKyYZPvZ0J6sC1jr3aAn+
	 AH3CeCEsS4NipuRxMm5aJZs+EMbUhGExASNCfYtK9O1z6gLQHIq4iZIp+d++3/wvocfoE
	 1FQECUzGC6VJoAquxKIMLtEBmStKgGg7oDxT+hySZSB+mRR77K6iuSO8EZb/uk5ji1Ybl
	 DW8ywGQB9KYkQP+LON6e+m3On8ElPuLaa2rUEuJNIZ0yoKfI2phun16nMSSeaOK1xFg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797908131;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SHKX7GUYxqiJKCuRFQQYBnJvWljwes93+Z/B3sGIb88=;
	b=N8TDDk06U86Bro7iu5GGTgIPC54iMTtoV2yURR3Vxl0EACPnggmErMQf5a5QJ1YP6mYp
	 7iZAMiA0cVZ/BFG4ejZQDLP4F29MxsH0lD/NpJSEDihi75FQytl0hfikotUJA+LN9ijsj
	 MScEJCWk/LDocersorLIfCaGr2WXdF1wTaYmLCTlXoc/JPBEKajDhuCc2cQxRk83NACXH
	 KGye1mAJ7rm2rf3t0YECMqKgkY9drLjBbmrQhQE9Yrc6cd/zCoTN/BN8XX3akNeFB2/WO
	 5n7XbpR4Y5oa/g2YhxIHN5NjlazLPZUMJyQ6KSRe+zkC+34lvGSPm2r2jOR+02OI/lA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 207541F000DB;
	Tue, 22 Dec 2026 02:55:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797908131;
	bh=SHKX7GUYxqiJKCuRFQQYBnJvWljwes93+Z/B3sGIb88=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LFzB82c4QuzHfcJj6zZh5UvBXPjUGYj3X9gsZoyRMIUj/UEKd3BKkLQt/tX5wVD6C
	 Mrwd3958PH/+q5Cux/p90dlfqEspUWL+QYG9EWYVl5aJ4Tl2s9M748rvP6NuMWtYXI
	 yZW2NSI/YAtbfUdT2aq3SZgEhv2zneKPqz5jOr6LeBshv3VXo0uyJOmtBluLJo//p+
	 /Elbh2gbNrkZkJAqW0gudKeMUpe5Gpr5Y3ZzDr1FB/CrYiS4lVSOKbKGfE/+WWpfS3
	 Mmk/jRoumNAOKJ3L/5UCPDu30QY/ILuPxuqG7gyz9GP8wA17f0dr+/cDQYqI0TakYf
	 FvADAXhGqJlEw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A1399565DF;
	Tue, 22 Dec 2026 02:55:29 +0000 (UTC)
From: Haipeng Lin via B4 Relay <devnull+jimmie.lin.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 21:54:44 -0500
Subject: [PATCH v2 1/2] dt-bindings: arm: qcom: Document Surface Pro 11 5G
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
Message-Id: <20261221-sp11-5g-dt-v2-1-88a5dc3ecf74@gmail.com>
References: <20261221-sp11-5g-dt-v2-0-88a5dc3ecf74@gmail.com>
In-Reply-To: <20261221-sp11-5g-dt-v2-0-88a5dc3ecf74@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Dale Whinham <daleyo@gmail.com>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Haipeng Lin <jimmie.lin@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797908129; l=1549;
 i=jimmie.lin@gmail.com; s=20261011; h=from:subject:message-id;
 bh=khABAwWLQ3xPGIUT23Sa/d/X8IKuhs3e/JOa4upgKtI=;
 b=zA5XvqATsZFI+NUAz4OWN3jGnsDK840UjabHzQB1/wIQYCu+IlStQLwzK4pXRQCfN60S+R58R
 R4Qesjw9027Di2tNMeoCRXWbPWIwF9BUx5I+6zhAuPCpRbHKbUslLJd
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
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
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


