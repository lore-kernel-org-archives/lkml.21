Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796018426;
	b=brA1IhQaPyVF6twb/DFEjAYgctZHJJXM48YzF76I6zf1jzkd7wxaTYBJFRkaILY8x5Oy
	 HmyCftjIAgVC6Sf7ppmQFbBrXMNtupLLYjPn3gfnz+OkWcTB7lyPCZUEcWHqvq9qrRLdz
	 TogLYzNIB1NqiaP/x22HHxyAwksrx1a53qwxgwNadefLFA8ES3YzQ6/lTXQ6tpEB7d1kt
	 pjcDmYetzJOivuWIbgIDMcgcYc9BTGCM30Ymr+LS8Kk+2Mgm4EyUw+9k4dpPhUij4VZN8
	 wTeDcWIw7lhXSEZ5e4tWebrvENhDtqr3/+tnw7lLF9frqwHeKqqBc7Fe93/k7huAjOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018426;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=XghVaUTNZp/WS+0h0C5awWq065r009N58MJGpOQ/bP4=;
	b=FBcTdMIFZF9pWrUXq1BpO0qKPEuDg9daEJGvNTxDBZPckopRaw4E97ECNCbaq0sabcW3
	 Bqd9+Xq6+ZWpHEki2Ec3BQTCMfILskR7jpNAwQtT0TdBdLJD2UhKspvJdQr9lDZ550v+D
	 01y5g7MGJcC+98H0pTkQroijlG6W5FWx4svPrI6g6m5sLOX5K1nIF4+hMlZH4iwslpW73
	 1ihG4B1/g7Ch+Aqe3ua/vsrmvkd2OgcWmVKPHiM8wz3v5z6f3W7sCH9PFRppUTOuzuGBy
	 cfKK9kvkj8Bbhay667K+dPAwZe47V5/UrydLu/TJMO70e/W7vgEUKfaUcMLG7G3aE8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z4uUeW3l;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 586A6606A325;
	Mon, 30 Nov 2026 06:00:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z4uUeW3l
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796018425;
	b=Ife+Jyl/dFpGc3TmkgpfZ6zmSG5lbyxr8u3TQ5UtfOj27jeKD3NBHIlmUMRdiVouFItb
	 GFvzCfwhWOoPEJLfNmB91lFhbYqeWJJf0A2cnXYQhgXaLpfhhQLQl0q+hH/i2g9MiO2BC
	 iWW3h+oSasKJ1Msv5XXxN8sPdZDIoVLrWTXvLYNestXELKSD9aJo5JhYNr/aqyI3PfWzd
	 SnGa3pthlfySKLVjkrheYJTAS+9c/BFItkujKw+OnszDmEXpDIaWi6Uh51rF0Gerib5Eo
	 yjHx+441N1iLlyFJEjOdUwAMkQnInz4vREFii/zF2CRWrBmr8hxsrJ2dfSklvj+W58g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796018425;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=XghVaUTNZp/WS+0h0C5awWq065r009N58MJGpOQ/bP4=;
	b=1yUpvCMdAdm4HBqJ0FpRWr6g+HX6uTZeVprb1kiAvY0qVqOupDQsgXvoQBF/uss0Gv02
	 MKnEyhTwiYNT9x1JJYVU2cabOvyXBxhxvbwZiZFMghrGMEhJmB68Hmug8e4SRt0l+Yh07
	 NoScuOtoKPery4mp/9/3LFKPwuaxValFUrbMg4LGN9T5e0tSVsOHyEUT57SUP1aBq30dq
	 fpYL5B06tkQj8vj5hnz7a/LHe08KTLxIPX52oWZ9UYEsSmqhWgpe+5aEgg2HQz0QCEyoI
	 Vcl7TBMIFKPhxOmMGnKTXdRVDQuWClrjtyFAr2HY2H11eBuKI7h6ZftEak1Ihb6ALJA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 09B391F000C1;
	Mon, 30 Nov 2026 06:00:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796018425;
	bh=XghVaUTNZp/WS+0h0C5awWq065r009N58MJGpOQ/bP4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Z4uUeW3l3u6IkoD45vQccwTHYwUzR1eeBKbdM/5hIwKpIT6NB4fWI3YqX+xAvjtp/
	 7Ue6SQyhtfjyaEuipBS0zG+d+Gdf0PYwcSXfXxllrZaDkvc/ZO0+a42UbqL34GV/Zv
	 ZPHYa2nWwsAikJvgAQ47GueAV0yfczJ8xr3zuqzIkWkf/bAGpVV6C72aXPZSGwDZ9+
	 3rB859CdRV37+sb4yus3qx7YaEW/SB4CMIivF0t0F3sg9Apd6/kgytc4w1kkM9rqse
	 4amhdK1Xe6LIodSYUnJZlHMw22urC6dckisK7zq4api1xtQ5kyeaTE21DvFIDuZVjq
	 3sRDBb6D3vzog==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8A0164E6C0;
	Mon, 30 Nov 2026 06:00:24 +0000 (UTC)
From: Demeter Barna via B4 Relay <devnull+me.fromdisposition.org@kernel.org>
Subject: [PATCH 0/4] arm64: dts: qcom: Add Razer Edge
Date: Mon, 30 Nov 2026 05:59:41 +0000
Message-Id: <20261130-razer-edge-v1-0-7cc9274057ab@fromdisposition.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw5AMBCF4VeRWWti6hLxKmLR1mAskCkixLsrl
 l9Ozn+BJ2HyUEUXCO3seZ4CMI7ADWbqSXEbDDrRBWKaKDEniaI2LNpinpWY2cJYCIdFqOPji9X
 Nb7/Zkdz6FuC+H8xTi9xuAAAA
X-Change-ID: 20261130-razer-edge-2b154814b6ab
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Demeter Barna <me@fromdisposition.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796018424; l=2243;
 i=me@fromdisposition.org; s=20261012; h=from:subject:message-id;
 bh=PStyseM7+zJ7w93VOqqeRB9gZuBmCdptaBGO4kDwKN4=;
 b=50tmWbU/T7ojW1CCpyhMaNZseyN5LhRlEUiVtoS6y2baQC/vcjevBjwtN2hHadriSboxgUnZE
 /Ej0lylg3sqATrKyDXALwARNVba54VTTQUMpSz3ZqxPKcBbZhX8IBFT
X-Developer-Key: i=me@fromdisposition.org; a=ed25519;
 pk=S0QFlGq1BQEaAtPPdAH8YKEOXMeRuSkTgctXuvtU+1Y=
X-Endpoint-Received: by B4 Relay for me@fromdisposition.org/20261012 with
 auth_id=1163
X-Original-From: Demeter Barna <me@fromdisposition.org>
Reply-To: me@fromdisposition.org

The Razer Edge is a handheld game console on the Snapdragon G3x Gen 1
(SM8350) with a 1080x2400 Visionox VTDR6130 AMOLED panel and a WCN6855
for Wi-Fi and Bluetooth. It comes as a Wi-Fi model and a 5G model; the
5G model adds a Quectel RM510Q-GL on PCIe1.

This series adds the vendor prefix, the board compatibles and the
devicetrees for both models.

Tested on the 5G model with next-20261127 plus [1] and [2]: display,
GPU, UFS, Wi-Fi, Bluetooth, USB-C in device mode with role switching,
battery, the ADSP, CDSP and SLPI, thermal, the keys and the microSD
slot. Sound, the fan, the touchscreen and the haptics will follow in
separate series.

The device boots through U-Boot, so there is no qcom,msm-id or
qcom,board-id.

The series has no build or apply dependencies. Two patches still under
review are needed at run time for the full feature set:
- display: "iommu/arm-smmu-qcom: Add SM8350 MDSS compatible" [1]
- Wi-Fi: "wifi: ath11k: enable support for WCN6851" (2/7) [2]

Razer's downstream kernel has one devicetree for both models, but the
boards differ: the 5G model adds the modem on PCIe1. The common part is
a dtsi that both models include.

[1] https://lore.kernel.org/all/20261127-arm-smmu-qcom-sm8350-mdss-v2-1-dad015f87aa2@fromdisposition.org/
[2] https://lore.kernel.org/all/20260608-sm8350-wifi-v2-0-efb68f1ff04c@oss.qualcomm.com/

Signed-off-by: Demeter Barna <me@fromdisposition.org>
---
Demeter Barna (4):
      dt-bindings: vendor-prefixes: Add Razer
      dt-bindings: arm: qcom: Document Razer Edge
      arm64: dts: qcom: Add Razer Edge 5G
      arm64: dts: qcom: Add Razer Edge Wi-Fi

 Documentation/devicetree/bindings/arm/qcom.yaml    |   2 +
 .../devicetree/bindings/vendor-prefixes.yaml       |   2 +
 arch/arm64/boot/dts/qcom/Makefile                  |   2 +
 .../arm64/boot/dts/qcom/sm8350-razer-nicole-5g.dts |  57 ++
 .../boot/dts/qcom/sm8350-razer-nicole-wifi.dts     |  13 +
 arch/arm64/boot/dts/qcom/sm8350-razer-nicole.dtsi  | 922 +++++++++++++++++++++
 6 files changed, 998 insertions(+)
---
base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
change-id: 20261130-razer-edge-2b154814b6ab

Best regards,
--  
Demeter Barna <me@fromdisposition.org>


