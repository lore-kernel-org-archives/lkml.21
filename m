Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278446;
	b=bazq3B62vPdIKL0fPDDwiroRX5Y4SKErtDcZvLITaNDs5gmg4kSXtmcDJW5P8pO+3YoL
	 OVPsAsd5LItXs+pLRwafz6cxGF7evGZB7fw0mpFfO0JkW1ClisE2iv+0ZWQs8DLU8airJ
	 8XnZuEsLKSvnLibL0aUa0kONRqYjVOoEu5AVX2xRtplmqpsm8TTezGNP3uJirfRygBwWM
	 c/Z3u6b4MasyR86jtmieKUnO6fH21JUrjIc0hEnOc19FXUnUfpq/0N0poooz3+WbRNQxD
	 gm7tEJ/J2P9cliYofVB96CiQQenwKGY569im9NOJjZzSbLL/2mD4t8vK2HS+9bkCKpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:From:Date:Subject:To:CC:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5Yf77yGZOHNJAbSkKyNgQPT9HssNNpCQor1jilmSaW4=;
	b=StdgM0GnjN8drvGxeszKA3W43Q2j7P1eBlFL+rvSHw9qPlZTyMo4BgIhqG09ruKD7QeM
	 Ux/cz5O5Z/JknG891cfZN8+er9oShz/6IGNsB3cbM+PnQQjHzDYFsju15Ie2T5e2W3XDr
	 ygXTP0X3hhe6XVlYJDjEp3R6igkhSjQMdKnu5ROaWoGKt2rvf1cYX91ZEKKY/v/XJXSaW
	 93x+P4rJD/R3Yjlq1wvbfgpkLUSwgGfYpVhnB0gDACLiLMN2jN/9EwaZLIf1Mrak3i+dR
	 2jf0bNDjWhe5ZHNimvZe7FGCr2uBElVMdyNy2m8pRQ2ONZKP3oxUXrlpmxO6CA+X8pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nmKgo3AB;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C63B5606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:00:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C63B5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nmKgo3AB
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c51c54a17eso1697500e87.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:00:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797278444; x=1797883244; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:cc:to:subject
         :date:from:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5Yf77yGZOHNJAbSkKyNgQPT9HssNNpCQor1jilmSaW4=;
        b=nmKgo3ABPqft04sVByWqUIR3E2g2GAjdPhkDTKx2BGchfXzxE1GFAvpaCUuEMNC8hk
         VVnjkcjCeiG7Mm3f6pCc9Z0GBRLIpy/bWu79EMbU9WU50Tf+gWbgFWGuj5rG60FYxa+b
         J7UOYoYaMw5MYD/fEqjfcdBxGiq1VMu8MFdGHZau+zMkX8gP9dzHXzqHOcGdaiecIbkC
         LcFkh0g6F/RS/5QeuD9KsuXX8qAyo1EdzzXn/Pqg74JzpzgNsAFSwQ3+ltOaIi7iBCjN
         IG+Y67pXSSK5QFAkluNR8tsavk6zoKiDGvczj01+2Vr0JBZBsQeyQR1Nc+3H8Q0qGe9o
         bIMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797278444; x=1797883244;
        h=content-transfer-encoding:content-type:mime-version:cc:to:subject
         :date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5Yf77yGZOHNJAbSkKyNgQPT9HssNNpCQor1jilmSaW4=;
        b=NZfCY4dB95cGP0n0B3TPaPJSOcsQ3ZEkpR7jHOKDnSza343Q8lpm4H7PZBO7gH8G9f
         eZS95L3c4UGWIpxop5EJBJK2yPd656rVtcNvbyl2ErqPk6F1UnS+xM8wKGEFoWbg7Wlo
         5bVozU7nhwB2lCjK4toZ37iQPazdUS4ZDm06VbnHy3iKk/xJmx3nCsxZoGLSjBcRXytf
         N+w4iiW5WL7822isuRnRMlDWr+l8eZqi3Mm4yZRlPJLx/fNm73JKHIAIjWKztSU2jXxQ
         +dXZMuo/w0NM9mjuVIEAq32+FozOWOF0fjLrgDkrMTG8mFCgBQVaR7y+6lZZK1hxaPJa
         r5yA==
X-Forwarded-Encrypted: i=1; AL+hErEHca4LElcXGJMkHhTDMn7QIPsS/SH/SUZ07lCCfK4jOetWIZsKeW7huM+pH0MdJT43sf6rqPWge38MGHY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGytS6Gb/5yC6yMSdc4VV8Pv71zeVjODZBBRo2ClKTAklMtc6W2
	IxzClUzdgdCvGdx0c0+oAp16a0XK5nwuHp4FWUbB3pz9yCAGCNkvqol6
X-Gm-Gg: AZFdTZeBEZcQNHJdpR6/7CUYKhv3fymO7/PHi+0Fg0bHdroemIsP+OvOgVpJpqTP4vC
	yFURxa3WqLTCLn0CykPV9E+pqPJ+8CvY1thl0ITDu9YJOTmJb6agieOlnW9JqFu/lX7pNChzTPw
	w9LLbS/6+r3ODGLerWY6PL2X3Zam1lo4Uway2iHIFz0PGfAl7Uehdxe2++SCStsK59GPnhhv2Ur
	cfB5C5rI89vZrE9BpncYU64OX24UUAsXduHtUUaU0ZiQFaaYyrfhcJZupYk9m29Xj1BggoJP5PT
	p8/JB3vbsTmk/lTu/hDPGLKveB3bOl4xenvlSzeUS7IzKOvtTopOYp6cW5er+9FORAoEHPS6ndY
	e23AS9TM2RHsX38IwlV/KL6YBaUXGvjt1RuY6mxvihkwOabFLEelw5XsWrTOc0OsNZacWve9K51
	hus/T2Kyn5onsIRBT/9XSSK55Jg/jtBs7MtygCInNnW+p92z8hq6XaoVntSREwVbrkOboSNRqMx
	7nw65Kgv3FAvHWl87dgys90LTeYpTPibEbPvesIbBLuyOv58+dN+vOiOEvNu6+uwpqKCHx2FTsC
	/wMFhdsdcOQndnlV3wyCGhFMgkGZaclSbSzq
X-Received: by 2002:a05:6512:2214:b0:5bf:ce24:b1a with SMTP id 2adb3069b0e04-5c515f571fbmr2003255e87.12.1797278443622;
        Mon, 14 Dec 2026 12:00:43 -0800 (PST)
Received: from ACME.lan ([178.184.250.4])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51aff244bsm1539643e87.78.2026.12.14.12.00.41
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 12:00:43 -0800 (PST)
Message-ID: <6b204aeb.f2bb4143.1bef7e.878e@mx.google.com>
From: Nikolay Vostrikov <anergo@gmail.com>
Date: Mon, 14 Dec 2026 23:59:54 +0800
Subject: [PATCH] arm64: dts: rockchip: Fix USB Type-A wiring on NanoPi NEO3
 Plus
To: Heiko Stuebner <heiko@sntech.de>
CC: Jonas Karlman <jonas@kwiboo.se>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

The USB1 Type-A connector on the NanoPi NEO3 Plus is wired to OTG0.
Its USB 2.0 data lines go to the OTG port of the USB2 PHY used by
DWC3. R3922 pulls the ID pin low for host operation.

The USB_HOST_5V switch supplies this connector, but its regulator
is assigned to the separate host port used by EHCI and OHCI.
This ties VBUS to the wrong PHY. Move phy-supply to usb2phy_otg
and configure DWC3 as a fixed host without the extcon reference.

Fixes: 6782665f70d6 ("arm64: dts: rockchip: Add FriendlyElec NanoPi NEO3 Plus board")
Link: https://wiki.friendlyelec.com/wiki/images/a/ae/NanoPi_NEO3_Plus_2601_SCH.pdf#page=15
Signed-off-by: Nikolay Vostrikov <anergo@gmail.com>
---
Hi Heiko and Jonas,

I based this change on the Rockchip v7.5-armsoc/dts64 branch.
The schematic for PCB 2601 shows the SoC connections on page 7,
GPIO4_B5 on page 9 and the connector and power switch on page 15.

I tested the Type-A port on a NanoPi NEO3 Plus (RK3528A, PCB 2601)
with OpenWrt on Linux 6.18.67 and with Linux v7.4-rc7. Both kernels
used the standard USB2 PHY driver. A DN2101 enumerated at 480 Mbit/s
and an RTL9201 USB-to-SATA bridge at 5000 Mbit/s. I tested hotplug,
SSD reads and a reboot with the SSD attached. I did not test the
Type-C data path.

For these tests I kept the VO bus active to work around an early
boot failure. The separate RFC is titled "pmdomain: rockchip: Keep
the RK3528 VO bus active". This DTS change applies independently.

I built the DTB on the Rockchip branch and ran dt-validate on it.
The only W=1 dtc warning concerns /soc in rk3528.dtsi and is
present with and without this change.

I used OpenAI Codex to help compare the schematic with the DTS,
draft the change and commit message, and check the UART logs.

Thanks,
Nikolay

 arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts b/arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts
index 26f7aa4fe1ae..24bd7ce98760 100644
--- a/arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts
@@ -78,7 +78,7 @@
 };
 
 &usb_host0_xhci {
-	extcon = <&usb2phy>;
+	dr_mode = "host";
 	status = "okay";
 };
 
@@ -87,10 +87,10 @@
 };
 
 &usb2phy_host {
-	phy-supply = <&usb_host_5v>;
 	status = "okay";
 };
 
 &usb2phy_otg {
+	phy-supply = <&usb_host_5v>;
 	status = "okay";
 };

base-commit: 3130811628a9e030116ea98c9802da48f3a0ba19

