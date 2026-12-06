Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796585444;
	b=5fLPttnCFUpLKpewuciAcnNGrBd7++S5fYMuz7mBdQvAdy3GhXyf4nEx+qhnyZKAnxMS
	 TGnnlYstbjV+4yVvt0RrGeVswVUeSZdA7npGNSibewoOEjvKaoBsGGO70/qjapYrySWIe
	 LymM/zFLDOdXE5bna1pUEWEAOrrktFsEv6Dt3KEuc16hE1T9YOkgCmIpUDX175DwPkDEe
	 FjRm//wBRA9cK9wuu5ET2mFoubr6dxjG6k8HCDaZO8UElvQiY1QPzAFiqSZMER8cCP3gc
	 KrLO4XwI+XKjHzEpnNmQFngAhs+6S5SDLEocv9KhHVE7WDQLs8B1G1E3CEuGpGe661g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585444;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=pcNViiMGQNEUsdb73E5vVreo+rjqaZIiA6YjnK41SYc=;
	b=Ngks6JoH5U9BfKa02E5wtOdhwOTLwxWMi4kP61xgpzeCYRd2sn5v7XFTYsQXX/kyPD2s
	 FrcB0pxw8Xewn3MDZ8IvmFlNk7Om+vVOhRw777+8LGjTK4D+S6VLXu3egGyUPS8XS1QJG
	 wWp5aG5TCuL51t7pId+6yNMeAn7e+/ubh2E0JIS9rcjak4kzJUx6qNrjkIMDUY16jirk4
	 zPu22vdVOIcqyTP4NpaSqjdPWMoKD4o3pH3eMdpPJO2g+UJm47iBI4dEEIdDo1McAHMee
	 nqhA1XzdmrI6NJsYx1dgDMs4IlmpwxRFI73uhRThPmDlIMS7bNiLi7egLzou5IGkprQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g36h7cyd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DEAF606A31F;
	Sun,  6 Dec 2026 19:30:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g36h7cyd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796585444;
	b=LzQ4hopw+EqRCEsg/y6BzI2F6aKmgeBGvIq5NK3UPTafvRdtOCAsstaIfIf69XvI1Cbf
	 IqZkNnuKZOKK1+YK5JKuotEq9IiT+8S1U+u+nnZktVpYUovaU7ynlzotgtSvXt1iGvpq9
	 qhQIwq3/ToZu4q6dwMg2x8Uba0hb5lEHaYgvIfNdnV7ZTR/Gh/zPQMe6swqNN9Iln9sFN
	 6infl50JpXqDP9uBxN9ZT3k84GvtSGzwMyHDu5gCNUjZQd9WiEnpL+G4MuFsT8mO6dw2i
	 rUnqOM6nJ9C1ROPggHFIrePtmaBbYut0fL/U89MbbVE7gnt/5btFjN3tqIzpsFDSwIg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796585444;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=pcNViiMGQNEUsdb73E5vVreo+rjqaZIiA6YjnK41SYc=;
	b=jW8PRe1DOA0WEFQoc/3if07JD3MntPURbev2NQe7y9CWDl3bN84lIargV2QrE7QO6DKC
	 4AO5Kk2axMw5McalOAgZPBUnzuJ+lLynzkTYOjY6v3V362W21A/WXme9q0NE5jY2jUsxq
	 43n071c5UymSQwQ7yokFP4J7M29UcRzGz8x/CgdVbOZeW8qLLdcjByH6mLM19NTb5smmr
	 mS8yrBKwma6HkSqp7LNKhiMPLGiGsSqUa9QSCnHqAYjhm0qE6SYXpTZzpo86nvCAfz+Ju
	 q9MhrnU0VybHqKoQssTKdTQh2B7zOnMvYzH/fO9idQvq6Dka3AjnY3kbhpZH2YogDxw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7ABE91F0092B;
	Sun,  6 Dec 2026 19:30:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796585443;
	bh=pcNViiMGQNEUsdb73E5vVreo+rjqaZIiA6YjnK41SYc=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=g36h7cyd3LsvMkMz5dZ3xEHQItuM/PJhTTbS8xGCxJS13bAKYIUO8DDRhqF8LNC6d
	 4a1QC9XQYiSyjxtlQ9yGam59ms2mxllgfhZYFobc4BjIL7izKUOkxGtWbWzIFhWZvH
	 tYWh4v9Rek4Wfy0mTDirM02eYoBWuDMSUZPwcvsJAMh7EFMMscKiRiBxK248qooYFp
	 KTipuc8Iy1wAJ2d6Zk70K00K6YoW0ruHpd8uRuK1UQgCMgNN+JPIlyGw5DIYbDWKhG
	 cNa+L5sJH47UsOvCTIGiKc8EfKaubIltu7IOAUc5EZb2H9xKEPcZ0tNNjvNYp+bm5U
	 aSjTG0/BBkt5g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0EBFD50897;
	Sun,  6 Dec 2026 19:30:43 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Subject: [PATCH v4 0/3] arm64: dts: qcom: sc8180x: add IMEM and IPA nodes
Date: Sun, 06 Dec 2026 20:30:40 +0100
Message-Id: <20261206-sc8180x-dts-ipa-v4-0-ec706490b5bc@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XNyw6CMBAF0F8hXVvTKZSHK//DuKDtFGrkEYoEQ
 /h3W9wQiZnVTe65sxCHg0VHLtFCBpyss13rQ3KKiKrLtkJqtc+EM54CcEGdyiFnM9Wjo7YvKWM
 5FiiEKqQmXvUDGjtvi7f7N7uXfKAaw0xo1NaN3fDeXk4Qev/XJ6D+OIpEZQixFNeqKe3zrLqGh
 PWJ73169JwyWmqRSZCYqYz9+njnY3b0sfeQgDGFZJqj2ft1XT8hO3I1QAEAAA==
X-Change-ID: 20261125-sc8180x-dts-ipa-008e9e55c9bd
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Abel Vesa <abelvesa@kernel.org>
Cc: Alex Elder <elder@kernel.org>, devicetree@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Robert Ijtsma <robertijtsma@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796585442; l=2789;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=O64wKMNbdaYeJswIwtfVpwPbx5Q2VyVGHMAx4Wwsf7M=;
 b=RMS+hX75EMJpgsYiCOk5NDVSkhkGrofPuDhLn7xuNJvztlk5mM70o49wn/H4A4K4+hYROCYsc
 2MVmHgbNlYMCsrw3DuqTrtmOBNsVIvxc13ouLatw2OJZcg9tHTiuKYV
X-Developer-Key: i=robertijtsma@gmail.com; a=ed25519;
 pk=qiDyKVqFicxFIR5sB5m+p9SWPKL2/+mMoiQnUx0C9P0=
X-Endpoint-Received: by B4 Relay for robertijtsma@gmail.com/20261122 with
 auth_id=1604
X-Original-From: Robert Ijtsma <robertijtsma@gmail.com>
Reply-To: robertijtsma@gmail.com

Document the SC8180X on-chip SRAM (IMEM) compatible string under the
generic mmio-sram binding and add the IMEM (sram@14680000) and disabled
IPA v4.1 (ipa@1e40000) nodes to sc8180x.dtsi so board devicetrees can
enable IPA with their board-specific firmware.

Note: Patch 3/3 references the "qcom,sc8180x-ipa" compatible string,
which landed in net-next commit 46cc04db0cb0 ("dt-bindings: net:
qcom,ipa: add qcom,sc8180x-ipa compatible") [1].

[1] https://lore.kernel.org/r/20261126-qcom-ipa-sc8180x-v2-0-89eba621da95@gmail.com

Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
Changes in v4:
- Split the IMEM (sram@14680000) and IPA (ipa@1e40000) additions into
  separate patches (2/3 and 3/3) and collect Konrad Dybcio's Reviewed-by
  on the IMEM patch.
- Incorporate commit 2279111cca4b ("arm64: dts: qcom: kodiak: consolidate
  IPA properties"): add ipa_fw_mem (0x98700000, 0x10000) and default
  qcom,gsi-loader = "self" + memory-region = <&ipa_fw_mem> to sc8180x.dtsi,
  and delete ipa_fw_mem / memory-region in sc8180x-primus.dts where
  adsp_mem overlaps the default PIL region (Konrad Dybcio).
- Leave Konrad Dybcio's Reviewed-by off patch 3/3 so the newly added
  ipa_fw_mem and sc8180x-primus.dts hunks can be double-checked.
- Link to v3: https://patch.msgid.link/20261130-sc8180x-dts-ipa-v3-0-141ff9b0d2ef@gmail.com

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

---
Robert Ijtsma (3):
      dt-bindings: sram: document qcom,sc8180x-imem compatible
      arm64: dts: qcom: sc8180x: add IMEM node
      arm64: dts: qcom: sc8180x: add IPA node

 Documentation/devicetree/bindings/sram/sram.yaml |  1 +
 arch/arm64/boot/dts/qcom/sc8180x-primus.dts      |  5 ++
 arch/arm64/boot/dts/qcom/sc8180x.dtsi            | 68 ++++++++++++++++++++++++
 3 files changed, 74 insertions(+)
---
base-commit: 4843f6873f7c4835e62f2c73ba0fd538e57a2f22
change-id: 20261125-sc8180x-dts-ipa-008e9e55c9bd

Best regards,
--  
Robert Ijtsma <robertijtsma@gmail.com>


