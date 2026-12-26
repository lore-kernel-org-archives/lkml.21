Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798317139;
	b=qQVWLKxKG13vw5eZyUdiFdqkr3KxhssLg88Wtfg0tpw8JyfL41X+3gjz5siGq/RZf7oZ
	 UMfsgv1dfSHmHGrB1Mvongi3psQjJs0vKZ13DH0LRQeJFJ6UxSzP+Wad6rQ/YgJx9V4F0
	 2mg7mUv8PFdr5efnLdSXw7BwfVstOLWPeouwOxm7UxLkn1QHmQO9XD2+LCERHtzmoLyT1
	 FfUfG06b+l3dAUvaGbUKT5L0wWs4EWMv8wyitHkf/+PoEzfZuSLKNAPf431Ai2ZgR/qLQ
	 aj0tR5j6/xKj9jvyCXOxwdefZjuS5k/SgIFBiOqY4BErhD6nbifOUVkyNQkyaxiX8WA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798317139;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=g/R4YDHPwmjG0LnbuGpe568yA5Mo7tXrVNXVE0xbOOo=;
	b=haOVCkNeY5bjQ8DFOU30gkhwoq3YLvYDMQaPTTYqmzAiQxB632+Bq6NodIrnopEK08vL
	 9ukKVUXFtqr35Ld1v2lUQrti+NxOi+g0buPgLPS8tH/taOx5SSRaK615bMwEBkV3JrdEG
	 Q+94Nrp8LeRajaqsPNhRrSlNFjEY1SkEeJxRtMNHv9VwfUtVU3ah8MtIQBaR94PACBCh9
	 v2XyStalqrOuq7lzNu4U+tXLeosvGtRE+1rfhfu1jqHMF02TWry7LwSvh3lFcta2on0aB
	 Jl+ULZwvZYOg0xU/s7xqL6CXwnazmmbAenBbZyZ8IzhflqJWoEaPPImRYJIwFhtvTaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XtWkCjHH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8517E606A329;
	Sat, 26 Dec 2026 20:32:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XtWkCjHH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798317139;
	b=zBoqfvyiZQpaEln4D18Cx7EOl9i/zLRCNmJlqfzvDKJI/5RkivSJXDYesyOmWWInSXFu
	 Xq3BYr6TioQSololmlYlAmFZ3zpsU8UA5tcvjwZNC+bj4QcmiysKnAaoX3Q5tFu1ttese
	 TWL2SK257h7Kae4XylPOSuU57TSx1WoAZZriglKOnQDmF6CS4EUTzuc1mvhkNkf7KJvup
	 +H7DfzIkSMl/sKAYjINPiUbLePZ8FG533BAydicQP941JJa0XMoT7GxHrttsgvx+RI27o
	 49kAE+XcQXtplFvFhr2DRi3/N2KHZTHE0U77B9YalcFA7Emp5zB5rVVtlG6pvz9Krsg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798317139;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=g/R4YDHPwmjG0LnbuGpe568yA5Mo7tXrVNXVE0xbOOo=;
	b=NSXZ7/FbbHOg7jWAiL8uuQ9qyq9OOS+fv56P6NCtxSi1RDC6KdwOOipDq5QOyXaokIHR
	 K7MwIxL98jlRS+fWwacBy1WdRvi0txw1K5I9mg8dsw9VYWfiWkU1JZA/jkWqg7CkxGLSG
	 OUIrLmUOQ0RAtJk6u8bLDmelkqiUpO9rHQTGKwtFy20PfQEa3nDn8cuQGOKONnFqZrs8F
	 o1gUuxB6/3bTdoYJdNdDKFa7gNOfnR6bkrDlcShUOIT266cTBSfGRUo9hG+g9T2UPuwSs
	 5AsD7StY+EYVfk31fprEAPK300bU7597vC4JWaUcXjeLCjnAUUu1aUnIwPJi/f/xvfg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 920901F000DC;
	Sat, 26 Dec 2026 20:32:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798317139;
	bh=g/R4YDHPwmjG0LnbuGpe568yA5Mo7tXrVNXVE0xbOOo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XtWkCjHH1fbq/vAhu+N7gEJ6nL58KNTJj4a+xVJMVcoDpxyb3IGUwRPxc3dx/XZ8B
	 hI6oWlitf4ioIgPuQinxnMYqvbq++fS0E+dhcTR1QtOwQhSVphcQZeQh6OLFY7JObJ
	 0GbM2OgymmUpvNK/ar9lxulSeWMsIHt/uvFGRvAduPoaxZu4zNWBPgP3OAYbTur/A+
	 cp6aI1TXwLzBBhn9hw9rhDvS/jwBPwz5CLKBK1nclHgAjxIw6saYDZLc5R+Uffgq6Y
	 pSG4EjhjG2d2vG8R0Gw/AWS5ES3UKXvdGG9VPMvGVBnpv4pQTpDOemQ4yHyHwRF7Pm
	 g98ydTiUoMk2A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 14ACE57E59;
	Sat, 26 Dec 2026 20:32:18 +0000 (UTC)
From: Vladlen Grachev via B4 Relay <devnull+webholt.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 20:32:07 +0000
Subject: [PATCH 2/3] arm64: dts: qcom: msm8996-oneplus-common: Set USB to
 peripheral mode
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
Message-Id: <20261226-op3t-boot-usb-v1-2-e1592444dcf2@gmail.com>
References: <20261226-op3t-boot-usb-v1-0-e1592444dcf2@gmail.com>
In-Reply-To: <20261226-op3t-boot-usb-v1-0-e1592444dcf2@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Vladlen Grachev <webholt@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798317136; l=862;
 i=webholt@gmail.com; s=20261029; h=from:subject:message-id;
 bh=OuqVw8iugm4Few5PZRuTwFEPm2tYYwxBZ6tiI8kgDGY=;
 b=rV7NPeMCuHcwOtI/z2q6k4wUSSanGLx56XAJ9iucgs9bKb+Qmf26IMExiHBWUmzGZGO8PbvGB
 8rLRoWxwjL6DN+KhcRifHxqx7p6cJTMnxLSRoZUpzNz0XdSIZ46jGia
X-Developer-Key: i=webholt@gmail.com; a=ed25519;
 pk=8kq937AiLEx3pRQ9J+BUXm28cQqT4RyMTPY5dyb04kc=
X-Endpoint-Received: by B4 Relay for webholt@gmail.com/20261029 with
 auth_id=1356
X-Original-From: Vladlen Grachev <webholt@gmail.com>
Reply-To: webholt@gmail.com
Content-Transfer-Encoding: 7bit

From: Vladlen Grachev <webholt@gmail.com>

There is no upstream driver for the FUSB301 Type-C controller, so nothing
reports the USB role to the DWC3. Left in OTG mode it comes up as a host
and the phone never shows up as a USB device. Set it to peripheral mode,
as other Qualcomm phones without a role switch do.

Signed-off-by: Vladlen Grachev <webholt@gmail.com>
---
 arch/arm64/boot/dts/qcom/msm8996-oneplus-common.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8996-oneplus-common.dtsi b/arch/arm64/boot/dts/qcom/msm8996-oneplus-common.dtsi
index 546ca9fcd9af..d6613cce5a50 100644
--- a/arch/arm64/boot/dts/qcom/msm8996-oneplus-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8996-oneplus-common.dtsi
@@ -791,6 +791,7 @@ &usb3 {
 };
 
 &usb3_dwc3 {
+	dr_mode = "peripheral";
 	phys = <&hsusb_phy1>;
 	phy-names = "usb2-phy";
 

-- 
2.56.1


