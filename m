Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796069489;
	b=C+Sr6PSmj1dRCF6m5obmgHmSQWVr1T8ZlPv7I2lbsX5drbneop9qjvmTRZFxrt/5DCwX
	 g1VYLEjnHYGys5tGCEaKxAH5C0mUBpOVEXvl0CgxQcm6yfZfz9kjT19qxvpJ+kC5e77bu
	 vOKCGNeqP4O7BedD0xtyS6kn3c0AMAf0ca4czxw/hOlbfj/Yx5zu0273AH1ucXTlMfymO
	 qUVXoCktpnLiQSbJqNwWSLKMNUZ/KhzZPQlQv2kmgL80kcESClAAuu8K3Npd2vneVNBXp
	 QtwItNAvbUW039soM9owSzrSV3eOfoj7M56UdsQyJtKsVcm96qpWdg3nVk2u8xic7xg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069489;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=DwQh/e1lZT/jP/dv7xEPlRSap01cZDFskdHRX1EnAao=;
	b=JHqpNkBPWkUIYlAhW0Lf2V4ykzmVlVXFKtDnWJPdFTu44HMYVRl9ujWNIP9oSQL+As4d
	 1UWRP1CSRzqvgiKfYDlPkThZPvdx2kVWtX0Sra7pPLRexMoSqJPnhCLlfNrrrYYCJt7lY
	 BfxtszZs5jj9kY99rmK9HdcVhcjnYzMMiICg4V/2cE4dF3MAu6K1YO98OPHy4DLaqDmhd
	 J5BikPdsEVTKBMMcUVXL5AZWm9TikFqA+MRgyuErdhMo8Cgony1ZZEBcr9EjCNuLd1UQk
	 YZmOqXfaLvcBVo7XObNNy8BDqaYwlmaceh/iniwBBXnMRXmk5QfmWSW/wj/i2B09jHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UlllbaRW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76035606A320;
	Mon, 30 Nov 2026 20:11:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UlllbaRW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796069488;
	b=frmH4/MHmzUOxcdru9BEWg6gdMy8VUM+Q/6MqdOGDdwxXs0qlWz1CDo9nXD7DHZTHCfK
	 Yu6Faq1a/o291UCRZmj7LB0iluB0MxKKqbP8LoPaVdbFJTJnLVtA2TTlAOPOTYU96GDrx
	 rxGQ6bLNbv2bwEw2B37DgfA8nmSVQue5MGRFGNxODVbogUtjOvY/r9J+Osdyc2A9VjY8a
	 jOY+WxlX661IyE8nvvtN4DLgRNhqmLBZXOLO5rW4HpFnbEwjXcmm54hLmROzOCyJJfKqk
	 pm5zKfJ3RFTXK9dJ2MJ2lB+JliurK2oM3S7bFK8avwQgblnijdPasUWObjk/lATcljw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796069488;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=DwQh/e1lZT/jP/dv7xEPlRSap01cZDFskdHRX1EnAao=;
	b=dVldZteOJ3ImerRcp6uaBSBVZw4GR7IdZRL++Z9CbpBfgyJvRG3l5ZzoqUJ7LDFDRyDH
	 yNKwgKKlCpLJFMIH3tRXRqtj1Pdo4zGg+qFraguH+S+FoQB2c78jE2K+wFvr37t+LgEkh
	 +ysbYtaHFAviwMwQKR+iHgGHlz9WJhZ6jBRAzXo1b0pbu4baC9xjopUErujKrdOEkThXK
	 7aGL2C+0cRtRPWqHthyotbXmtPKA2avSNE717D+5RWBahg8bT3wP+oX104q1CTIgMazOl
	 0m8KxRCel7pJKO1FNmo+SzVw+LDuBVsZZiI1rE6nGixEE1HUknKitsv8toLOYEtYz8Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 03CA41F0089C;
	Mon, 30 Nov 2026 20:11:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796069488;
	bh=DwQh/e1lZT/jP/dv7xEPlRSap01cZDFskdHRX1EnAao=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=UlllbaRWXuZbJ7nMpvl8SjWBuHvKrUsWwXjjI+lZTNc/Xh1LyxrozOKs/uM/WAe5G
	 Elel+f9LqpNxBlYP4vpULyNFUBuRitC0yy8HiLuRbqEfhevKmZYiSpFfVoZ/zrqrv5
	 oD6WJM3XY5YtmNUSdOxqBSmHDyL/Zrgd7db+a5CT2d1X5tn9auyGUOP1MfIjonWDKy
	 wLHINeWEpg2IbB3Fk2EorWfP9GUDZ3CwF6CIKN27EmjhFMT7/HGRLLDlGFuCSXfMus
	 SuVkzh8qcKynD7HSR51ND8EpGf6Vfk+Cpjp0Ix+Ow+x2o1Ews/Bm8VbstOlMdLVk0P
	 ff0MvTZgYG1Bg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8EA724E9A5;
	Mon, 30 Nov 2026 20:11:17 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Subject: [PATCH v3 0/2] arm64: dts: qcom: sc8180x: add IMEM and IPA nodes
Date: Mon, 30 Nov 2026 21:11:15 +0100
Message-Id: <20261130-sc8180x-dts-ipa-v3-0-141ff9b0d2ef@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNywrCMBBFf6Vk7UiSmj5c+R/iIo+xjdgHSQ2V0
 n83qZuCyKwO3HNmIR6dRU/O2UIcBuvt0EfIDxnRrewbBGsiE055wRgX4HXFKjqDmTzYUQKlFdY
 ohK6VIdEaHd7tvBWvty/7l3qgnlImLVrrp8G9t5eBpd3/emAQj6M46RJZrsSl6aR9HvXQkVQPf
 O8Xvz4HCtKIUjGFpS7p3l/X9QNdoOAfAAEAAA==
X-Change-ID: 20261125-sc8180x-dts-ipa-008e9e55c9bd
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Abel Vesa <abelvesa@kernel.org>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Robert Ijtsma <robertijtsma@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796069476; l=2210;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=V0j68VUikChW4YG+6DfMwTYZ9HaSpa1E5Gb+zRzSjcg=;
 b=72YvOrqmyS4P9M5z4zeizb5eCo33FCWAY46UEfFAl8Pd33/EQ7Z0W/w6VvfbrxVKtCMan6IEQ
 TzdFDWbUsraDCrpFeKDEOLVVup3F5KtW0MedKBrhjbmoR+TD3Ie0mz6
X-Developer-Key: i=robertijtsma@gmail.com; a=ed25519;
 pk=qiDyKVqFicxFIR5sB5m+p9SWPKL2/+mMoiQnUx0C9P0=
X-Endpoint-Received: by B4 Relay for robertijtsma@gmail.com/20261122 with
 auth_id=1604
X-Original-From: Robert Ijtsma <robertijtsma@gmail.com>
Reply-To: robertijtsma@gmail.com

Document the SC8180X on-chip SRAM (IMEM) compatible string under the
generic mmio-sram binding and add the IMEM (sram@14680000) and disabled
IPA v4.1 (ipa@1e40000) nodes to sc8180x.dtsi so board devicetrees can
enable IPA with their board-specific firmware and reserved memory region.

Note: Patch 2/2 references the "qcom,sc8180x-ipa" compatible string
documented in the companion net-next IPA v4.1 series [1].

[1] https://lore.kernel.org/r/20261126-qcom-ipa-sc8180x-v2-0-89eba621da95@gmail.com

Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
Changes in v3:
- Update ipa@1e40000 reg sizes in sc8180x.dtsi to 0x19000 for
  ipa-shared and 0x28000 for gsi (Konrad Dybcio).
- Leave iommus at the two streams allowed by qcom,ipa.yaml (maxItems: 2,
  AP 0x520 and uC 0x522), as upstream drivers/net/ipa does not handle
  the 0x521 IPA<->WLAN stream.
- Link to v2: https://patch.msgid.link/20261126-sc8180x-dts-ipa-v2-0-ad57b1be7c70@gmail.com

Changes in v2:
- Document qcom,sc8180x-imem in Documentation/devicetree/bindings/sram/sram.yaml
  as generic mmio-sram.
- Add sram@14680000 with modem-tables-sram@3d000 to sc8180x.dtsi and
  reference it via sram = <&ipa_modem_tables> from ipa@1e40000 so the
  IPA driver obtains the IMEM slice from Devicetree (Konrad Dybcio).
- Link to v1: https://patch.msgid.link/20261125-sc8180x-dts-ipa-v1-1-12e54c7e13b5@gmail.com

To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
Cc: devicetree@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org

---
Robert Ijtsma (2):
      dt-bindings: sram: document qcom,sc8180x-imem compatible
      arm64: dts: qcom: sc8180x: add IMEM and IPA nodes

 Documentation/devicetree/bindings/sram/sram.yaml |  1 +
 arch/arm64/boot/dts/qcom/sc8180x.dtsi            | 60 ++++++++++++++++++++++++
 2 files changed, 61 insertions(+)
---
base-commit: 4843f6873f7c4835e62f2c73ba0fd538e57a2f22
change-id: 20261125-sc8180x-dts-ipa-008e9e55c9bd

Best regards,
--  
Robert Ijtsma <robertijtsma@gmail.com>


