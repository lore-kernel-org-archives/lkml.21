Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797420255;
	b=wIC+8M1wWW0LkgEjvTMip0DXDfImvJXCW+nvNwmBmKuQ8u2qH73vQCdkghJRcjRqxWxd
	 LaOxWB8VUMv9//zNRu5fP2/WJOrqDL0M+GN21UR8JgY0hYTf4e1hA41Vkh+2EWVdyXIF+
	 j7NdsS8g309OmN+2Ff6lbAAlt+jVB74aMsTJpEqAGipy7VgInjuLOm/6edQHw9sH4zDqw
	 qBJpLqrlk2j9fWDq/MdfKQOGY0fh51A25f5yPYlTZT8qKq5cjOkLEhwMvAsgKZMDoHpFn
	 4PLOrwPjxGXUOrvElV9ee22t76mTgD1n4ybgmNj94UPvY55pwnxUp6vbxhlFE+oq5SA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420255;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pygASc2B2ilww8wMrm9f9K69HkiWVgyYGv8PCNlgN98=;
	b=ZsQyk6BSfXH08isBS5MmaD13UYhv985COsB/f/UNEvCwpINMqO1aMext0JPgUdi3G4JV
	 /ubhhsrK1zPkLRqnhKE5u0dxaZ+gi2udKpZb8dyHAiEzXyXTYxuDJq9o4PkiUnvQLdzCD
	 xcKp7oms2CoOpGraOZSzjKpsAAuCfmVawoTMCeB/Ux6642LGnpjh6siZ7RvcgnpVv/q+I
	 pGVpW+PCHxFC2N6gMK5P1hnbzEUarjkS9rAZT6mnyYWz9wLuShtTdDmessI7hDOR9krva
	 8r9SqKE4ph62YBS+rpMAxdeA9o6nZoJQTxNO2V4RhPNX/FgkXVEi5mN44tZ1SyWhCyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hw8JFOEX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D62D2606A33B;
	Wed, 16 Dec 2026 11:24:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hw8JFOEX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797420255;
	b=mOglgPCBrQVuJRTebNdRkkXbqWAX8R+RJ4YUY6+xnW5x++kNLRECRIwx9guZ05IVimG4
	 cKLrFUnGge9EyQKuh8X4uBLTY05nPKXcLX0M+eHgRgpVynCloYSmHHeMxukLmon9UhZgw
	 TlliNKnC+3bGVy2CTMRWTqaCQj+eTqY+SGiZq/NohiggmbkMTYAezb9I+JYfVkkp+9Kwd
	 0DHN29XbomqfX2rqHL0hBDeWqhQ69Rd4widezTYPE3VkoWlrsTVORwsJdkUpYcSajFIL3
	 Ph0T1cZ2hm4V3/MDtCi8V5qbXYxiGFMxb8w8GIi0k1glj4bGguLOtJYBaVCOx4j351A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420255;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pygASc2B2ilww8wMrm9f9K69HkiWVgyYGv8PCNlgN98=;
	b=KJigITcr1j4RPkAMLrPPjsGG1ZQQLJO+3UbEQhUgSIlh515/fIx4Yj4v5DBqqaUS8wnI
	 c+vSFiP4RY2aZEk3ZPff1OZDo+z1h1UZ9pco4SH1F6SzrHwTiGl6rVusf0B8ROvOsAkti
	 vbiRIpW+AJ5iOYr3pZ9y0iJOnS0u7O5whr1GKCKTeJ4p94Ton3Op51z+4nc0MNB79oqjV
	 mLpOzj9T8PHValpgckMWXFFZrPw2t3pdeFJENkUtC/1mxbZnHpZ35ogvNMX+5JlwV7vqq
	 qVa9oRrt9pW2h5dwEpN8HSf652mNu7W9t7i/x7GUeiS+AJyIyFpCR3O7R2THjWmDCeg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3A2B41F01567;
	Wed, 16 Dec 2026 11:24:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797420255;
	bh=pygASc2B2ilww8wMrm9f9K69HkiWVgyYGv8PCNlgN98=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Hw8JFOEXHIMMtRzBm0kkhOrS3Ds4U/6Ae4upripeITUcS05pHiW6WXU4zvzwtmAAQ
	 ZIqmY1bFYso+YWYN2VGo90w1Rz+QCdjm/jbRbN7kJs7otcByJdHnjBMYY9xn/Rbjga
	 +LLSXat0fZ/H/geWmbPqBbhnrBBW0bjnhBw6FuoZPZ7yyPnQ/5rJaYgH5MWwR8TwAx
	 weBdrrzx7xFRRUWEzWEbmkWnkyheoIQg1P67JW7OFQilNFFTJWzelciGdV7DPAgGu9
	 WAsBgyi0VOWlafOKZMBdkBvtOZG4/KFqIkXcnAX/NGLroqQ9qBId0wnuB2/iBCpHw9
	 nke5DYhqvhy0g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B7FA45465B;
	Wed, 16 Dec 2026 11:24:13 +0000 (UTC)
From: Jens Glathe via B4 Relay <devnull+jens.glathe.oldschoolsolutions.biz@kernel.org>
Date: Wed, 16 Dec 2026 12:23:49 +0100
Subject: [PATCH v2 4/7] arm64: dts: qcom: ideacentre-mini: Build the Hamoa
 EL2 DTB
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
Message-Id: <20261216-x1-ideacentre-mini-prettify-v2-4-83980f537640@oldschoolsolutions.biz>
References: <20261216-x1-ideacentre-mini-prettify-v2-0-83980f537640@oldschoolsolutions.biz>
In-Reply-To: <20261216-x1-ideacentre-mini-prettify-v2-0-83980f537640@oldschoolsolutions.biz>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Mostafa Saleh <smostafa@google.com>, 
 Jens Glathe <jens.glathe@oldschoolsolutions.biz>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797420251; l=1193;
 i=jens.glathe@oldschoolsolutions.biz; s=20240919;
 h=from:subject:message-id;
 bh=G1y0/OXE0wUSbj4Gw0kws/jjK4C9ud777dOaKpqHzvc=;
 b=rDc9j4EPp9OFRc9wcXZhkEOCHKuuCQSJQ1ZwYTXuUUaEo9VVYcIlnMRw8YpfzetdwPvEqAuYX
 uoT7D1AaofeADuT8oZQlnSLDRc6iffWoYpIKNibf5Tn6zF8+ImDv5rI
X-Developer-Key: i=jens.glathe@oldschoolsolutions.biz; a=ed25519;
 pk=JcRJqJc/y8LsxOlPakALD3juGfOKmFBWtO+GfELMJVg=
X-Endpoint-Received: by B4 Relay for
 jens.glathe@oldschoolsolutions.biz/20240919 with auth_id=216
X-Original-From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
Reply-To: jens.glathe@oldschoolsolutions.biz
Content-Transfer-Encoding: 7bit

From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>

Other Hamoa boards combine the board DTB with x1-el2.dtbo. Do the same
for the IdeaCentre Mini so the EL2 overlay is produced alongside the
normal image.

Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 5451d4f00c96d..658d1c1418607 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -40,7 +40,12 @@ dtb-$(CONFIG_ARCH_QCOM)	+= hamoa-iot-evk-edp.dtb
 hamoa-iot-evk-el2-dtbs	:= hamoa-iot-evk.dtb x1-el2.dtbo x1-el2-pas.dtbo
 
 dtb-$(CONFIG_ARCH_QCOM)	+= hamoa-iot-evk-el2.dtb
+
+hamoa-lenovo-ideacentre-mini-01q8x10-el2-dtbs	:= hamoa-lenovo-ideacentre-mini-01q8x10.dtb x1-el2.dtbo
+
 dtb-$(CONFIG_ARCH_QCOM)	+= hamoa-lenovo-ideacentre-mini-01q8x10.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= hamoa-lenovo-ideacentre-mini-01q8x10-el2.dtb
+
 dtb-$(CONFIG_ARCH_QCOM)	+= hamoa-som-db5830.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= hawi-mtp.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= ipq5018-rdp432-c2.dtb

-- 
2.53.0


