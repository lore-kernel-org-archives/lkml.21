Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798194506;
	b=WuK2VRHJ2NWIM1hVip9StcnKudureMbpav+Mbk65591h8ijGxv7MY7Nht7VduWWIzq1U
	 lGsYMpNxt/azMOG2QyuhjD7Meo+kXq6j0hVWGpfubN8tgmhNYaskIWs++zRCSVX2Vyy35
	 qgsfX/xXfaC6huTedpjbJA3XY/dZz6lXWy7n5l1mvavkSrgOmPGHM3naACvtkK1hbQZNj
	 DTHSKbRyIAfWnvD6+WrdpnSLuPdAP57z3ehkuCvX4CCZdVjFBaGZ5cjOTcBeR1y4KVN+Y
	 yY0cqZlF2xbETJiCdFs4gbHBM7gDsQp0Nuhn6WrxN+giofLi/MYwdEIY/4qbCpoDsIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798194506;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=vuqqxXQfp0Xk77GpgaWtzXdQY2dy+fNLJFZSrnLHrZA=;
	b=A39Iw4sVeOknElzwEcB8Pp9Tp/N8nVxrETVaTUMdqVGlmGX92VGHybdi0lRGOzpIGeri
	 xhNDci3sb4roVYgui1dSyLTSIIiPWnyW8jUQBCRcznwltyCkxl76LY6lKBbeMnjggwDrh
	 CsnIRhyhmhzD12dE2usxgcno5r/UY6NtRAZ58bm5S7/T5UuVwAOWWOZ9SqezrMtFMJc3x
	 lT8eJkJXm8OVCOvNP6swbRIuM37cBwrkoAQFQg3CtavwZ4uGbI8PI9xh+0Kx1ePP9heKA
	 dGlZ4wO0sWDtrytxkN1Ny42xw4J7Q0TDydECgOlWfSzq1iqiWDUWR4SDADEVfxePv+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=InKo1NL7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4F0A606A31F;
	Fri, 25 Dec 2026 10:28:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=InKo1NL7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798194506;
	b=hgts5ndD1y2Zsp4VGmgTZ9yt9KjE0xF4N6WEC+RLMP6l5LXUVkqwzJy/NOhJaH5i28Yw
	 eXU59culGeuaDGmmpdj4btioxniybYG0wM9rSl7/1E6CpCjJHFfl8O+VCo8lHMALHvcIQ
	 YiMiqWAfSUISCDEgHIEBojJbQRK5kkskYQxMvx1w1+YBY37OvsWcMnLDEg6vV7XVPEndx
	 3NVLqh/UVXcW1tvFWl7qu1tvrMFvLWWWwMGrS6DwlBhGaDEaGBP5mDXZn6W9Ff3uQmflk
	 rPQjJFQ/K/aGOTGJrTJHrU0hKtyiqDlFU6F0jSFfFe6UbVe//mWOmCKWSxUn7UnbuqQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798194506;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=vuqqxXQfp0Xk77GpgaWtzXdQY2dy+fNLJFZSrnLHrZA=;
	b=dG9yVh7r/kdUHegLaiCr6/liVF20KjMM/HQwAw6DeIsXbSeBC6/XnT3q66s/okwPkDOp
	 vNAD0jLvxY45uSsZ8cumBw9tM6NjuFNQKmbXld2NZ8cdBZnFGo4Wj4ovMzyAMRBR2xpSk
	 uWYPdRLUdpl5ruvRbVtd0s5Oi6aeBCxLth8Q2oAmwUq58396EdiS8FwHGjG6ZAaEvg6Zl
	 0qRlqiKbXFP/pynABslh8lfFav53Bqble+dy52CFucLc+m++f8F56IigUv+GmQGZ/lSBL
	 oK7qf/HQnZyDLHGXkoz8VEbpd9AQbwskRgEgFkOrgssHiSx0gSar2GeXBUfBFM1IdVw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1138A1F000DB;
	Fri, 25 Dec 2026 10:28:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798194506;
	bh=vuqqxXQfp0Xk77GpgaWtzXdQY2dy+fNLJFZSrnLHrZA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=InKo1NL7wSARgzar+VCRE0XhHGxtTUURBiYsDA1oZWAmqN2qCjn1MsaJRQNO186eK
	 so12Wxed+1Xs7VmNeUcVJApH3eWuJE+VAKuEJlZpJJ+n2b6cMVBGbvcZNnjFAymIWp
	 AqH2Zngo2nnng1OdjmS3zQmBmiyAxC/+5FNjVMWSejd2QCZaYDCApCZ1shq/Z7Yh1H
	 Bf9Kx0gi3EHlNdwBNVcsEFH3KqGHdAagNI4OKbY1+aqokQXeUvHCr57B3FOmHbpAp7
	 0tukJ+baZuPM1qQv22rG5xZ3PpASweBog2NSJAV0Nu8QvWn28ZQVRe2uGVV7LFxCF4
	 jx6Xi0TcF8GlA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 628A457912;
	Fri, 25 Dec 2026 10:28:25 +0000 (UTC)
From: Nizat Mikayilli via B4 Relay <devnull+nacht.dxdmail.cc@kernel.org>
Subject: [PATCH 0/3] arm64: dts: qcom: sm8550-samsung-gts9wifi: Fix
 microphones
Date: Fri, 25 Dec 2026 11:28:15 +0100
Message-Id: <20261225-gts9wifi-microphones-v1-0-eb9857ca21d5@dxdmail.cc>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MQQqAIBBA0avErBPSUqqrRIuw0WaRhhMVSHdPW
 r7F/xkYEyHDWGVIeBFTDAWyrsBuS/AoaC0G1SgjldLCnzzc5EjsZFM8thiQhbG6dX0nuxUNlPR
 I6Oj5t9P8vh9eNTPmZgAAAA==
X-Change-ID: 20261225-gts9wifi-microphones-6c53f8414de6
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Nizat Mikayilli <nacht@dxdmail.cc>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798194504; l=1013;
 i=nacht@dxdmail.cc; s=20261004; h=from:subject:message-id;
 bh=cK5gxoKXFvgMps0RI/cTj8FV08zKEH1HMejEZuCsZnE=;
 b=UMBGVo82tHC2IRglG6nTsC/Ip7qZe4mJFt9Er0q4ApZX6Pssiacl4NgxP/5D6svvDyTH/83JN
 XJP2YjAdmklA8BYe7dc3IzM6zFcmpd4MuxzX68QNQwuMsKCvPkUTSuw
X-Developer-Key: i=nacht@dxdmail.cc; a=ed25519;
 pk=Kay3P3pOJq5klUD+0/I8QX8JGOh0CeQXEwRVv7CMm4k=
X-Endpoint-Received: by B4 Relay for nacht@dxdmail.cc/20261004 with
 auth_id=1111
X-Original-From: Nizat Mikayilli <nacht@dxdmail.cc>
Reply-To: nacht@dxdmail.cc

Fix the microphone setup of the Samsung Galaxy Tab S9 Wi-Fi, and build
the driver of its speaker amplifiers.

Tested on the tablet, playback and recording work.

The display series changes the lines next to patch 1, so git am needs -3
if that goes in first:
https://lore.kernel.org/r/20261224-gts9wifi-enable-display-v1-0-59c9ce2acecd@dxdmail.cc

Signed-off-by: Nizat Mikayilli <nacht@dxdmail.cc>
---
Nizat Mikayilli (3):
      arm64: dts: qcom: sm8550-samsung-gts9wifi: Fix DMIC clock and pins
      arm64: dts: qcom: sm8550-samsung-gts9wifi: Switch DMIC supply on demand
      arm64: defconfig: Enable CS35L45 amplifier driver

 .../boot/dts/qcom/sm8550-samsung-gts9wifi.dts      | 40 ++++++++++------------
 arch/arm64/configs/defconfig                       |  1 +
 2 files changed, 19 insertions(+), 22 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261225-gts9wifi-microphones-6c53f8414de6

Best regards,
-- 
Nizat Mikayilli <nacht@dxdmail.cc>


