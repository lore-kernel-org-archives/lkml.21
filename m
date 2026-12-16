Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797427900;
	b=HApWnFn33iR8TJI2nzFV5Bj7JO41cC2e1TMe0N7/OCImVQkMMhnlouStESXTdc2xPiBJ
	 YDPqxiafJb0+HuZuUgEXWFTtg4lJgs4jAyRFJ3scD/kviCdI5EujwFNbDsx3SAxuX6lH9
	 1dBV7OloXRtmhs0wDqp5SQB3bg1uZ1PtCWjDtR3/OsUi8Wh580EBxm1BSlo/TkSroapjQ
	 Qxq/J/95uT5bal7VFT3zXw9GFRNnt9Q2jCMQF6YFnivBauwfAZthxpVdb90lJNZXclQYP
	 8c7l+Jb9gE2QyP3ejzkJupWcET1sMazJqv3UirBFHMnxdcGQA4oiZNKxtHIrH4tY31A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427900;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wH8uxItoWMb8docNg4iKVPsDcHnycyZLvAq7Hapif64=;
	b=Tl6IJ/a3BGhiUTcC05bv+0h4L99ToKRFfnvkObboXBrfd5GXDOa0TlsIVjHMFy2H9Ifm
	 8YVEH8x10NU2vZ9OV0tpeVnFodM+wn7UboPku4+Ezv8EhxOaDV1JX/QLpL1yDLY5J/e8r
	 egMNezEwC8XyoYrrdj8sVrNajfkv3LHFJfyRFRdRwtzsPJiCREVGFmNc7QJt5o6ktVFCP
	 05SnDFC/DQV3cplPHJVXj/+XWZr4Q8Stb4WwdtH7VCC6AmeBtWXlQtcc55Vp6nZ382rQh
	 gGyPFxV0ROUEH3dfqWxvG2BF5G6G8L8IIyRQtU+x2G1ZCxq40mXP9h9TTQVIxEv4MUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bgBuaq8n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C54606A337;
	Wed, 16 Dec 2026 13:31:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bgBuaq8n
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797427899;
	b=zKMA11EizZV0WW/7UHEXUnbnX+hdF13hMm9IbPs5WJJVfKKDVFznLuATesRJ+3MK7RNx
	 k4uOK2fINQYanpGJIe2Db1q7DBIwijvoUhulVnI1l+R0UuQmU1t3gvu1YJju3Jw+Yf713
	 u2Ilfeqy4+J5u9g85prEvI0p5OEq+zr3M9E4miyOyvNg03vDdUR6u7FW0XBDsPtIDHkQB
	 yek5KzaFIB3/e4aii/KUZv1w9GdO8G/uVvk4hzFW6EJ2dO9l0rAtcguO6WsXrCvK5FypE
	 jRQLq5GQHHX7Ov1aA8CNZ6S1n752MUPGtE7o8zoBzgXuBME2lTWohcCHlGBhoPNUErw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797427899;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wH8uxItoWMb8docNg4iKVPsDcHnycyZLvAq7Hapif64=;
	b=pvbJi8uV3L5FiEAebIxbXdplGIgxsm+64jYX11u2yIirs7sbJYczcYYiUrQFxf8kijEk
	 y9qddRtJOgANFCg1vjy5M3uxSLwDhYSfd4jVPO8KqlbzI3bxSWShJIkyiIFiu9Djf9PVb
	 6TeBCsznMcSNhRRc9ebzn+ew41DnP7mbl7YXDDBEEEvTaO3gGcbL9Tf2SkBhWlOBuXd36
	 RPBXyFXk4d6AbJuvnfiH1ta8ujohKYD3pJ5FA8/+CNToY2Tc7/J7aYxHO/WxwRIB54/Pa
	 P6iKG6fk6V4wdx3g3a2+bsAfpEIBeK9WlvWksbMcxXjaI70L7GqGrIKdGCd1LAc82OQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 389DF1F01565;
	Wed, 16 Dec 2026 13:31:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797427899;
	bh=wH8uxItoWMb8docNg4iKVPsDcHnycyZLvAq7Hapif64=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bgBuaq8nxAgkHjLbWaUg9fpIoljYpG1iIQuCrbNqk1T+1S/uyibZVBwD641yvvgTF
	 4oE2OHOkKIRP7MyQA24DAVAe1b+7ose2twnmKJwRzSwm6/rNxZINrRvtdMOxp3sjeE
	 CgGI8xhdJKDQrz6QM2r6ZjFLlTp6smnM6ZMaKhG+c9Q5POQGH6w4igCm90xwBZmdwH
	 jnm8Jjz2GcA+IZma1j5WUjnxMwwxXAQPyv8YIfl+bK71dnuK7IlhqgzrvpJf7lBhFu
	 XaXaHhmS970cEUPjpohvN+tiPWL5RCt5XK2yCVfmPhqAtCSSKwdy4cFdd6U8YG3asx
	 W2MxgjsaeG24w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B7CF554712;
	Wed, 16 Dec 2026 13:31:38 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Wed, 16 Dec 2026 14:31:27 +0100
Subject: [PATCH v4 2/3] arm64: dts: qcom: msm8937: add usb-role-switch to
 usb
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
Message-Id: <20261216-b4-montana-dts-v4-2-b2dfef9bcbf0@proton.me>
References: <20261216-b4-montana-dts-v4-0-b2dfef9bcbf0@proton.me>
In-Reply-To: <20261216-b4-montana-dts-v4-0-b2dfef9bcbf0@proton.me>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797427894; l=780;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=16J/Krhn5dXD/VCZ3UaKgyoDl79JryF32pWmsKmNUUE=;
 b=oEYpU8hoQsxUtqndW2/ocky9QAfOI/JZiizOZDGUwf4NoasTHih268+UwYn38p/SYIyxqC6P1
 Yk9f2gMXJUiCjIp1K7X44Hwnm38v0blcm/kv0B/IOUrZ+dZpes4ZStt
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me
Content-Transfer-Encoding: 7bit

From: Devon Openheim <devopenm@proton.me>

Add usb-role-switch to the USB controller node in msm8937.dtsi so that
boards using OF graph connector bindings can reference it without
duplicating the SoC capability property in board devicetrees.

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 arch/arm64/boot/dts/qcom/msm8937.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8937.dtsi b/arch/arm64/boot/dts/qcom/msm8937.dtsi
index 7de6447de..eb73e3c67 100644
--- a/arch/arm64/boot/dts/qcom/msm8937.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8937.dtsi
@@ -1684,6 +1684,7 @@ usb: usb@78db000 {
 			ahb-burst-config = <0>;
 			phy-names = "usb-phy";
 			phys = <&usb_hs_phy>;
+			usb-role-switch;
 			status = "disabled";
 			#reset-cells = <1>;
 		};

-- 
2.56.1


