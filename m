Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797465171;
	b=inNiucThuBOIM6aV7EL5p2DIh0AZ98wI9KumqzcW0JbdmeLTvvDh2OJ7677E7yAGV+l4
	 Mf/rmLGloraPBH2RWF2jVttEWiLxDaIrQ7PfneTPGfgiEJ1XyemalxGP0Ys3VBKNr54/Y
	 FhomT1gU95QlXm5zntzzMUYlB14sVdCfvE+IBRgWcPaDoVRqzeW7toJOY0saZ/ydfLbV2
	 p7nbHdO0HCE1Vx5WUWPIAwJoidnvEF47FGaxDDbs2ikAph0zu/+UVGGoQNhjLo5UUMZ4X
	 RliFcGSqaKXYRxazIK671l9XD5YfPOJyuj77KuywEqbpmj76Kp9OT0MqLoEuokcZlGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465171;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=l+3Kn/Dreh3GzSC8h7XQiaDim84RlJg5nGcCpzK4B74=;
	b=ez7O0HuQlyRX95G6KLjKXQeflDPyecteh6lpt00/qX6KwluyEJ+rMJ6fh8424gWGloPd
	 itLMTgPwjL3r11gQt6s0bTkPg0lcobukzwnVEUDdFhm0dZ0QDkkKqBBJPsvyeSvQddHYi
	 RX6/Eywfg0gV1AcQ1YR8QQhXuQJj56UIo85iSCcHL1VFnbtx57nMo8jZwSag3wRCTsYsR
	 N73asgnFUdbZfrYNXoYddTZexpccYtaX22R1ZySRmDNl3r3FjP2WhgHMSwGOJ3bLSNC0r
	 /QFEWKiIKESsKv26vwRvZI2m3DU2xFOZRU7IQYP145T0kI1+Wt+rUFfS6EVmv+E7WEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NuOh1v7A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8AF0606A321;
	Wed, 16 Dec 2026 23:52:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NuOh1v7A
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797465171;
	b=whZfihxe6pVB7fcBcYnLHwsgev59U81EEPxKzclKEMR/j290PZ2stQor5rFf6/dWO+fL
	 ZaeJuLFOnbAiejvk3M665BaXqOjX3i/jp2BTOdlaVa1xAZHPNc8dhvJmmrKUdN452lwvV
	 dxc7aEgpyQN0GD/bNmc/x1McjXFn9liSwsC8Q/aGDEHI8Apkyk5uvQWYygxELva/R+OTI
	 5YurOMhr/PRJQc8hV7wtHsf79AwRKJbTugXIGWdyX1CDiopN2dpNqBS1YlYhtfvZcJiM5
	 s+p3doYzxs8UKSUXiv9y/kXmykGojAS1uYslqao2V9HHpWFdqOcDCdjUecr8QylvISg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797465171;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=l+3Kn/Dreh3GzSC8h7XQiaDim84RlJg5nGcCpzK4B74=;
	b=c0XDeoXoLkLq/mLCpHBQhN1gp6U6XDQZeCAkL0qkiSA1FNKxuMwVZbg69cqCyGYzAt28
	 UbYjUEkLQcjD+eONY05UyijjUDChedRJZKbaEga03loKgd0HdYrf3ogRmo9iiR0gsTiUV
	 2k4HfK5z5RaC3t04tbID0gexWILgjvhefDpEy3Fo2R6vPhU7Xj/BK0Rq4abmZvpQCeD1D
	 bcav82t/Het7in7jVBuiiU6kcHh+xGJUaRj9Tz2zJaULDfyhxIqd8kMhOSrO2xY9e8785
	 C+4zeTMXBbgYgnmHzmQYIwtovAmFLlcxib8+Md9qOhjsAezDAQZUF2mYwxBWrBN+eQg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D4F641F00936;
	Wed, 16 Dec 2026 23:52:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797465171;
	bh=l+3Kn/Dreh3GzSC8h7XQiaDim84RlJg5nGcCpzK4B74=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NuOh1v7Aw2G/bCE6ZlfqAt8iJ0juvpZfZAK2HPjiwrb1+jeFO86BRVqAZIbshq/5C
	 A/dykLyXMidoOueIrFwYEw4kID/wB864itPv4RSahE1YTPYKT0P2LpL5bA78d5LikX
	 jM8AVhdHHejczSYYcAkDO9UZfz1TKj47SlSj0sjyXy3qOPFaJCe5aDdVgf8X8l0xo1
	 5E9/d5MTFrMn5RcGoUo7uprZ11FSNN03jFpAJIamsv5IckqACqhvboc31pyEdYvlfi
	 FoSCNVbwLLEuecnxEwOGwLA+FCrTYP/Af8QvmkIlCewHuUQUvbfg0vKTmjeiEq9N/v
	 DC7qXBiAr/1nw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6799E54976;
	Wed, 16 Dec 2026 23:52:50 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay <devnull+gollusciolorenzo.gmail.com@kernel.org>
Date: Thu, 17 Dec 2026 00:52:48 +0100
Subject: [PATCH v3 1/2] dt-bindings: arm: qcom: Add OnePlus Pad 3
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
Message-Id: <20261217-arm64-dts-sm8750-oneplus-erhai-v3-1-c98051420bc8@gmail.com>
References: <20261217-arm64-dts-sm8750-oneplus-erhai-v3-0-c98051420bc8@gmail.com>
In-Reply-To: <20261217-arm64-dts-sm8750-oneplus-erhai-v3-0-c98051420bc8@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Lorenzo Golluscio <gollusciolorenzo@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797465167; l=876;
 i=gollusciolorenzo@gmail.com; h=from:subject:message-id;
 bh=3fVCx3t795WobxZ/vQBk6TOhwxf//D1hFfKtHJGwPq0=;
 b=WijU+VTeVgaMJtz5uFTaTEc4eUSMoe49SGD+2FTwOss7PcYbM3EnWAnhBzZh4JmZP46TVQ07k
 OeB77iUZS73C878F7DY07YseOW8Gl5y6zlIbRO2/Ngrxzt3hHfGEwdS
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

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index d659fb000..6f660a17f 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -1273,6 +1273,7 @@ properties:
       - items:
           - enum:
               - lenovo,elden
+              - oneplus,erhai
               - qcom,sm8750-mtp
               - qcom,sm8750-qrd
           - const: qcom,sm8750

-- 
2.56.1


