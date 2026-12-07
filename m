Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796686496;
	b=LJohAGCV2ZBVj0YIOw7SpA3/h57tcVNjHWWbw/yzQbI7NGEBL4ZtqYQQHUH/Nlb66GJu
	 l5v4wH3F3tanIgDy0A51noeXpa35ezvLbImNcJsJOllPPUtv7Yomk3vP9tJBQA3c53Qd/
	 yoG1PbzMig7Mq3dib+zqhBCYo7FLfAz6yjOFf4GC7AdC2rz5dc5gRLK7FreqJlcEMTk2o
	 29tT4FBXnvN7ppylGYLiVQkHPqwxKPclOOJFSX/BXptqLDfIJ+8QafVQ7onGaQ4PgnETc
	 KQ21uVa90SYPwjwZJJMJ+31lcdI7DEDg74HnCJ8DcdffJOdBgdkJqzTGYx64NvYMD9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686496;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=OS6kP0lmVl11d5NhIj2x77PvdD4BccWHVvttLlq90mM=;
	b=M30N/r1olmhFfgIyxRRSP6Zgdl/BX+Zu6wy/F93eNzoKnltWg7lPP3wnyYnSU3d29hSL
	 su9LfkMRAhBc+LxA+S0VSwKJc7jxFC66/O3XMrZJnNDPhVn6cKPkzvIX1mlpbzQIAkmmU
	 7Yi4lT9Tyb3/sP21tV1bzoxjFwjkMYAyeM7nuV5pbBIjof6zM8QNlXVuOY8A52r/XdBgh
	 ynPD1tsm0DHerNAvpWAmuVZ4Xuc/hTNZh0+N8uTcxdhsPqPl9tLyi8KW/HqlahIr1UOMa
	 5CUmpZOqMHqrUL8TWDuyOavMx6nd7zag57FhmvydvyJ5Ce9DMAhb6u81r85falyFksw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ai2U2PTY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEDDC606A31D;
	Mon,  7 Dec 2026 23:34:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ai2U2PTY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796686496;
	b=jY88gObOt/9lXaqgPXlljf1RX09EbbSwJH1Cfg38WhnSGyvEGGK1j01/KqTZrq3MnzPN
	 iyfb6qNl0I9GvkK0g3NFJTHT+a5xjqRBq6TcSEBL3ah0WoucqctLpv8i+P+UymBvUhZly
	 kXnG3oNQ8ppBBQY/n6BRA4g5MwlKjoCxY47GX6elNYUI2XWe94Ea7zpB+5B5uU6R9koZE
	 IqT/UbtxMplNHTq2gNBMceLdw7TI1oh6LtUjy+Wm38rG0tBHvEsr/Cm8tB1oH0PPpbIz0
	 pdHunSdcRZzUyuhm/mlRWq51hhdzTifB4NLprp4tSodQ3b5966f5P4JUqOce9hLlBCQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796686496;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=OS6kP0lmVl11d5NhIj2x77PvdD4BccWHVvttLlq90mM=;
	b=QArjIJwKYT6STEpTCgmDqgPaMcwbeQyGUyNCHhwVi9DgKzWZDRr2F7qVWy6GQmDLDaOW
	 Q5Qk3w6urETmy379027THvxzmRdIZ6TbuZm0znz/leNnmx2A64U4md2AXG0r2hasvG5X6
	 ucjVLQ1XtcgAEEHx7yi2LE2dqm8BGnhj+g2/O6Cxxx3EcXKPwEgJj/eD82U6wcMSIvCz/
	 jequHkJ8UQ7SYf+Fxve2VN4EEqqtYD1I3JA8/i6LFY1Lf3tInlLjBzPKRQvcNiO2iRaOY
	 0aEh+5+BKKD+/aSUk2V+yXhhYe+s7vwH05O/JVqidKUjbcTK+Gg9Gq52X7jbFjhlNAQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DE4991F0093B;
	Mon,  7 Dec 2026 23:34:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796686496;
	bh=OS6kP0lmVl11d5NhIj2x77PvdD4BccWHVvttLlq90mM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Ai2U2PTYAYR/M9W7p4tnDO2pc9jR+dWwiM4bXGJRJTjNln8evWi69R5OE5bF0Ke40
	 jjNdmta1JTI/U5VF1QGhGwx5dhVzAsbcRNI3bgcDrwsLgJKjDJB2Ph9njlp3C80ODJ
	 ecFILLXh9plyvLke0cLBtk/v+f+9XF31pdWbjk1APVRdhHY5bAE1h59ZY0AfhXATAu
	 ytA8vX7AO0kDhdDWVjnoiJnFvl3R6RUccNKnZw0B2pQFePcwSSZoUawvG1fbmT71aw
	 YuivokMRKMmafflrMSHpLsOmymVt/xgTM/xlZvySRrqi1omNImTLWBGk06l7Z0fBub
	 LkzzVQJ9mWLOg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 423F250FAF;
	Mon,  7 Dec 2026 23:34:55 +0000 (UTC)
From: Demeter Barna via B4 Relay <devnull+me.fromdisposition.org@kernel.org>
Subject: [PATCH v2 0/4] arm64: dts: qcom: Add Razer Edge
Date: Mon, 07 Dec 2026 23:34:27 +0000
Message-Id: <20261207-razer-edge-v2-0-f45990f9d4f9@fromdisposition.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22Oyw6CMBBFf8XM2pq28lBX/odh0ZYBxkRKZpCoh
 H+34Nblydw5984gyIQCl90MjBMJxT6B3e8gdK5vUVGdGKy2hTFHrdh9kBXW6WK9ybOTyXzhPKS
 HgbGh1ya7VT+Wp79jGFfDmuhIxsjvrW0ya+6veDJKqzKEsy0znZfOXxuOj5pkiEJjWniI3EK1L
 MsXhxUPc8AAAAA=
X-Change-ID: 20261130-razer-edge-2b154814b6ab
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Demeter Barna <me@fromdisposition.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796686499; l=2793;
 i=me@fromdisposition.org; s=20261012; h=from:subject:message-id;
 bh=f54J8rncWN1BxfyJujnbPjKPPq8Hqro8qBq5J24a+H4=;
 b=5OL5KMOJIJG0JbEAcJSGy3bRw4MGCp1SwdC6osubV99+ihOCtvC52Xql0yf3IUCb38NW3qmbw
 YwutEIlLLwqDp+Iz+uk3FPjtHef2HJSA9G9ISDIhtdaAs4QFtln9g6+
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

Tested on the 5G model with next-20261207 plus [1] and [2]: display,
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
Changes in v2:
- 3/4: Extend &thermal_zones and &reserved_memory by label instead of
  redefining the nodes
- 3/4: Drop the RTC offset cell in PMK8350 SDAM 2
- 3/4: Fix the comment on the reserved GPIOs 56-59
- 3/4: Use memory-region for the simple-framebuffer
- 3/4: Sort the TLMM states by pin
- 3/4: Move usb-role-switch to &usb_1 after the SM8350 USB flattening
- 4/4: Set the model to "Razer Edge Wi-Fi"
- Rebase on next-20261207
- Link to v1: https://patch.msgid.link/20261130-razer-edge-v1-0-7cc9274057ab@fromdisposition.org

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
 arch/arm64/boot/dts/qcom/sm8350-razer-nicole.dtsi  | 911 +++++++++++++++++++++
 6 files changed, 987 insertions(+)
---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20261130-razer-edge-2b154814b6ab

Best regards,
--  
Demeter Barna <me@fromdisposition.org>


