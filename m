Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.42.104.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203278;
	b=OmK0z3xWOjnVnye6BEV6ahrbOhLhPvJLNYc3I49F28t7Ul3bMwdttNZ5b8JbYsmFRTHC
	 X5J075DOlAS72tahHYSI9BWzc1hp8Qm+wa6VTxM/O4ZddprC1aYCMmAEFte2c53ks3ciH
	 OLq2OOA5bHggxFo+nbY/a871v3+uxgfll65vut0n2QD7EhmwmHbi5RT6U1kCdfjB91ZOs
	 pHXRt161RJJIc89S0A5FAU0vnjuvsbkVChNiqyYuCNBwbtPv1diKA04vTAllOcHocA0F1
	 EoBlQgDCgxYcPmGS41yH0+epP7GIwvYp5kIFLH5TjuVpu39Gbz9IuCCdAy8pW3sKccg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203278;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-Get-Message-Sender-Via:X-Authenticated-Sender:X-Source:
	 X-Source-Args:X-Source-Dir;
	bh=UMB8/K97wPn40BrzBEjzIuriVbvqCo85QPUfcS5BYbE=;
	b=a7Krl4aNliq/e1ylxkDJk84YLmYx4w5obePuW88G/+udw3/aRxVcpP9t3QPni3vGYWwF
	 l+a3CFUuxHJoJBChRl202dWs7E4ync+tar7bXkJajElRmYpdHcFc8R18UQZqBDt4e3Wy6
	 RMbCUJ/Ya9vaZ3QgVs5YevjR+5Ojqe1FqXUoPSCG0Wz8FCy7mD0b7YAPpMPOtUYSWQ+OO
	 AULu4SC4zub9F8qFxTpt8snU37p7bRlERytS4eqfA2MIzimAs0oDjHuAwh/XyCWvJ/jmk
	 5/ullepAHYKm0N6m6xlcSAuqy7ZMpVYN9v/TDpxOO5pUc3O6nKYcvSUW/hDdUVmv46g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=superkali.me;
	spf=pass smtp.mailfrom=superkali.me;
	dkim=pass header.d=superkali.me header.i=@superkali.me header.a=rsa-sha256 header.s=default header.b=SEuSpzVb;
	arc=none smtp.remote-ip=92.42.104.18
Received: from fr5000-r.dnsiaas.com (fr5000-r.dnsiaas.com [92.42.104.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47FEF606A335;
	Wed,  2 Dec 2026 09:21:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47FEF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=superkali.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=superkali.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=superkali.me header.i=@superkali.me header.a=rsa-sha256 header.s=default header.b=SEuSpzVb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=superkali.me; s=default; h=Cc:To:In-Reply-To:References:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=UMB8/K97wPn40BrzBEjzIuriVbvqCo85QPUfcS5BYbE=; b=SEuSpzVb8Vtd0Tw2ZyiYhpgWpb
	SZxzIzSIJtlMMfexu59XndAYruOKrYwi8IpvVsZH+X//n/oxD1Yys6qi4kWa9A/7BWpW+A5xoJHDF
	SBuPSKFY755n0D3Jc7Q13tOrFolXLbybvxsseIJ3VYoQXATwt9NcOO+SIXHoS0/dlphvxoJe6Z/wh
	Nvkpca4UE8p8zlXTqVUJHc5zrz6hzOCflj5XN1Mr7bP0+lyF/HIsd2fjBIORMHy1yMU+DWrHkGvVh
	ZKmhB/75CPL88k8alSm7WMNjziHPu15kLA3YtB6VTw7AdGHDv4EOGpLHuduNqCy6DoL7eNckVqU1D
	qqfjTbpg==;
Received: from [81.57.40.39] (port=57552 helo=vscode.iliadbox.lan)
	by fr5000-r.dnsiaas.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <hello@superkali.me>)
	id 1xYgWU-00000001LgX-32lL;
	Wed, 02 Dec 2026 10:21:10 +0100
From: Daniele Briguglio <hello@superkali.me>
Date: Wed, 02 Dec 2026 10:21:09 +0100
Subject: [PATCH 1/3] arm64: dts: rockchip: fix LED colors on yy3588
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-yy3588-dts-fixes-v1-1-3a6316af5df3@superkali.me>
References: <20261202-yy3588-dts-fixes-v1-0-3a6316af5df3@superkali.me>
In-Reply-To: <20261202-yy3588-dts-fixes-v1-0-3a6316af5df3@superkali.me>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Daniele Briguglio <hello@superkali.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796203268; l=1436;
 i=hello@superkali.me; h=from:subject:message-id;
 bh=AKAhjA/Cob1RwLnkon3NwtypuHL+80SGbVPEwp0+TaI=;
 b=o3rWIVYIov8wnQnWNy4Z21aG2X9QPukhrzbyuWPNjPWDDcigz9S9DeSjv7w77Qkz5x4CYqoHH
 io6EqarnAi6AR13NSgBuTU/tD6spC3nypajsROtcb8cvqdLvV9nerzx
X-Developer-Key: i=hello@superkali.me; a=ed25519;
 pk=5tynRWQdL93CDcapJ73FkcCRY2PeBOJOIAoIhRig53U=
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - fr5000-r.dnsiaas.com
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - superkali.me
X-Get-Message-Sender-Via: fr5000-r.dnsiaas.com: authenticated_id: hello@superkali.me
X-Authenticated-Sender: fr5000-r.dnsiaas.com: hello@superkali.me
X-Source: 
X-Source-Args: 
X-Source-Dir: 

The two user LEDs are a red/green pair. The schematic is misleading
here: it names the status LED net LED_BLUE, but the fitted part has no
blue LED, and that label is where the blue color came from. The
heartbeat LED had no color at all.

On the board, the heartbeat LED on GPIO1_D7 is red and the status LED
on GPIO1_D6 is green, so describe them that way. This changes their
sysfs names from blue:status and :heartbeat to green:status and
red:heartbeat.

Fixes: 66f407e2c3b9 ("arm64: dts: rockchip: Add Youyeetoo YY3588")
Signed-off-by: Daniele Briguglio <hello@superkali.me>
---
 arch/arm64/boot/dts/rockchip/rk3588-youyeetoo-yy3588.dts | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-youyeetoo-yy3588.dts b/arch/arm64/boot/dts/rockchip/rk3588-youyeetoo-yy3588.dts
index 3f20fa08e1bd..dd1f78a4a3e7 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-youyeetoo-yy3588.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3588-youyeetoo-yy3588.dts
@@ -97,12 +97,13 @@ leds {
 		pinctrl-0 = <&led_pins>;
 
 		led-0 {
-			color = <LED_COLOR_ID_BLUE>;
+			color = <LED_COLOR_ID_GREEN>;
 			function = LED_FUNCTION_STATUS;
 			gpios = <&gpio1 RK_PD6 GPIO_ACTIVE_HIGH>;
 		};
 
 		led-1 {
+			color = <LED_COLOR_ID_RED>;
 			function = LED_FUNCTION_HEARTBEAT;
 			gpios = <&gpio1 RK_PD7 GPIO_ACTIVE_HIGH>;
 			linux,default-trigger = "heartbeat";

-- 
2.47.3

