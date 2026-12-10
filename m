Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918734;
	b=bvmMzEc29JyYBcSyAayJ5uJILdQfPWmv2bIUyOPEV9KQu/BeAIf1TNTsRFeAqiZXxlhS
	 nkeGceYKDb8e6WzGQhGgG7ImEphc5TFVYHUdoDVT9KtbNFDEEn+0mVmq05y8vTD8Fmzm5
	 1ZRjbAezj+0LbtQGS8+grdjKzKdJqbkXMfxAvGF40tpAnT5L/VFm3mHSXdkapaELoNM4+
	 wU0Ho2IEVJfcwUqyfc3sNIsT9VbASlV3EiTjDW8su5Xl1v8u3MthJTCYhqyMmj14ekYIR
	 2dJpqvwB9gAH+ODGNuxVsdSa+X2QrLOGJSepStI/V6ImE/Sb31JSwqHStrE9jnt58mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918734;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=lbu9A1/IujytDSAOf4zrVeU/+5pcxdcnd5nC/EyVuF0=;
	b=aWlcxjRbmUPdU7VlyknS9DkwSjd461ukxJduOhYfNTbpEILh/GNtv8KEPB3F84laP+il
	 1dos/y0VQVKEP7YhpqVgVEVRsHiISkmFndIAxzkz/G69viDiiybCHO3B4VNOCrXLpc1Qj
	 qySRbTFYspGpER7oX3izwlq/FfJMyQvXjpfybJvMj8YocJ2C1ZPcPbVJFdB/UPnxcAUzO
	 +42GmoL87fLpxlslBTpZi8BU97PlKpyGAqj55NojaSNXY+eRBQ7ubHhx+DaXKNuUDD7Nd
	 cFJm+sZjDvOkXWzBAX8OaO/FEJokGpnLP3/h1UdPITW6e+c4RaQba226Zp9qVRRaLPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.204.34.129
Received: from smtpbguseast1.qq.com (smtpbguseast1.qq.com [54.204.34.129])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B3BC606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:05:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B3BC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip2t1796918716t8ba984b2
X-QQ-Originating-IP: 8Nu/j63m/5cSjlwvT9gdSuZVVWiUlJS2T1H8HK/eRDs=
Received: from [192.168.30.244] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 11 Dec 2026 00:05:12 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 11325395449424411734
EX-QQ-RecipientCnt: 14
From: Xilin Wu <sophon@radxa.com>
Subject: [PATCH v2 00/10] arm64: dts: qcom: qcs6490: Radxa Dragon Q6A
 feature enablement and fixes
Date: Fri, 11 Dec 2026 00:05:06 +0800
Message-Id: <20261211-dragon-q6a-feat-fixes-v2-0-213d08b9c7df@radxa.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNQQ6CMBBFr0Jm7ZgWmoquvIdhMW0HqIlUWyQYw
 t0teACXL/+//xdIHD0nuBQLRJ588mHIUB4KsD0NHaN3maEUpRZKnNBF6sKAL03YMo3Y+pkTaqp
 Eqw3VRtaQ3WfkPcjqrflxeps723Eb2xq9T2OIn/14klvv38ckUaBUZEmdnePKXSO5mY42PKBZ1
 /ULHCpHvswAAAA=
X-Change-ID: 20260407-dragon-q6a-feat-fixes-6a30f6ba8b18
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 dragon@radxa.com, Xilin Wu <sophon@radxa.com>, 
 Stephen Chen <stephen@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3381; i=sophon@radxa.com;
 h=from:subject:message-id; bh=9YqL5+FQgGUWxqj4idEahKo6YsA9pA4FI1O0/6IktmI=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNlSZ3cozS/Ja/kcvtLxuNuE+p8vD/zwcXt/7oPD8Z8bM
 q9uevxqV0cpC4MYF4OsmCKLQjzDXPbK3GtPxUr1YOawMoEMYeDiFICJTLnF8N9pmnPlkbOrT83o
 d7t/SGNp29/adw8OTcxTXnzPXUPmxLwVDH+lv7/23P/iberv6RuvXuWdqHJ/t+ppVvu/H6MdDl9
 YtXUODwA=
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: OTUHZG7Ulf3ms4jT5wxTEjWyxgLNCRFZDe8NgZHHyLFGJNS9r2JnNueV
	3ppKG7qJxxOJ41D8ZtCVg90RoQHLIV6thVK0U1nrBBFhH3jnztqOo3wBYY3fHYsnhuSxsQ3
	9q19SwmQ9Nprp2oZOQwZg9QsbszG15KelnM9VNa27GdhkTd2hxiOAoK0RVuRDFZxJNzgaRj
	MZbZZoe5MKJfJ3EgY3bF58jO28cJOTdDpLGt3N+nsqIKjZZsVQX7CKWpOHNXmMJyByPQH7b
	+fy+XEfndiJEv5kTXjV5gr9sqLEA2Eq83scD5bLJgQpTOKd37zCYku/6L8Vjlr4qMvhu8ic
	4iEDzTqd9cbtsBaspUpr7xRrWbV3G0nmdKYjCok1U6M18zJbZpCY68jZEbL/SYmDKpSry6B
	c3bFBahO+MBxFT6XUYgNeBmZdbJO0C+3cgtXqHc8jpdqApWBB8FYyXqf4ZqXi7baimHqiD7
	J/C8WUcVjXtzYmWgJ0LNeEMWXbLYUUNcBTY70s7H3BfXUQdGUIpLa1EP1cyBjUpPk1yXBsz
	qIFPPY2YjkmMoheXAtR9CT0N1n+XHGdLmrkG8MFIra0MZng4QlJkY1wODqja+zjjmhWF9mf
	ZlpLfQBAlrrikuaDcczSFZOEW18eO7D9UUBcnE8l+dHlky+WgpzarSgGfEU6kQYEMwwrZM6
	bI/LP84+50wN6H7e+Xmzea15EeehOKaVSI2nU9MhgW6LmaPQfQ1N3C98EBL9b2DQEK8EO9J
	atUiuuhjIInQGkHnI7LCxfupAp/9DVU0QoZ/D7N+ZH0DH7Ms4PMDiNxxUdhFuiRLX8RwJ9H
	bpIrkQxz5guIL/UfIJ2BjZdAhdUjf6MdjHIl9ARAdicnVNyAvY+hYwsdpVSYra4SMMmI5PG
	gKTkLWOCDLdjnce4m+xDkOxIffA0X6PtwwF4Jq6p8f8bZgd6EeU/edKXAtP8h8AO20Je2ZD
	lSCGMIiI7bt+IvxJ6UFqbbYG8zUlgfCUud9Mkd5oBTXQQ9O7sRHMMmFGtxGxYyRnQQHoOpO
	IwSz5gtHV+8/qkuGtWf51M/dhZYeGvO90f7s5+Z8nitLx1tPwZ
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-RECHKSPAM: 0

This series brings the Radxa Dragon Q6A (QCS6490) board support up to
date with the latest official firmware and enables additional hardware.

Fixes and alignment with latest firmware:

- Allow QSEECOM for UEFI/efivars support
- Align reserved-memory with the latest firmware memory map
- Drop QSPI node now restricted by TrustZone
- Switch to board-specific CDSP firmware matching new WP boot firmware
- Correct GPIO_27 label

Hardware enablement:

- Enable UFS controller (Gear-4 Rate-A)
- Enable USB 3.0 and HDMI (via DP-to-HDMI bridge)
- Mark secondary USB controller as wakeup source
- Add I2C aliases for CCI buses
- Add the DisplayPort0 sound DAI prefix to the Kodiak DP controller

Signed-off-by: Xilin Wu <sophon@radxa.com>
---
Changes in v2:
- Rebase on next-20261126
- Drop the LPASS CPU audio variant, its sound card binding and the
  common dtsi split (patches 10-12 in v1), as the variant is not useful
  enough to justify carrying it upstream
- Patch 2: Merge the two single-line comments into one (Konrad)
- Patch 3 (new): Add the DisplayPort0 sound DAI prefix in kodiak.dtsi
  (Konrad)
- Patch 4: Drop the unused connector label, add vbus-supply, and drop
  the "Display Port0" prefix in favour of patch 3 (Konrad)
- Patch 6: Reference the linux-firmware commit and state that the WP boot
  firmware is the supported firmware going forward (Konrad)
- Patch 7: State that the TrustZone restriction is permanent (Konrad)
- Patch 10: Mention that the ADSP remote heap is a fixed carveout
  reserved by the firmware (Konrad)
- Pick up review tags
- Link to v1: https://patch.msgid.link/20260407-dragon-q6a-feat-fixes-v1-0-14aca49dde3d@radxa.com

To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Xilin Wu <sophon@radxa.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

---
Stephen Chen (3):
      arm64: dts: qcom: kodiak: Add I2C aliases for CCI
      arm64: dts: qcom: qcs6490-radxa-dragon-q6a: Correct GPIO_27 label
      arm64: dts: qcom: kodiak: Mark secondary USB controller as wakeup source

Xilin Wu (7):
      firmware: qcom: scm: Allow QSEECOM for Radxa Dragon Q6A
      arm64: dts: qcom: qcs6490-radxa-dragon-q6a: Enable UFS controller
      arm64: dts: qcom: kodiak: Add sound DAI prefix for DP
      arm64: dts: qcom: qcs6490-radxa-dragon-q6a: Enable USB 3.0 and HDMI ports
      arm64: dts: qcom: qcs6490-radxa-dragon-q6a: Use board-specific CDSP firmware
      arm64: dts: qcom: qcs6490-radxa-dragon-q6a: Drop QSPI node and reserve its pins
      arm64: dts: qcom: qcs6490-radxa-dragon-q6a: Align reserved-memory with latest firmware map

 arch/arm64/boot/dts/qcom/kodiak.dtsi               |   6 +
 .../boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts     | 280 +++++++++++++++------
 drivers/firmware/qcom/qcom_scm.c                   |   1 +
 3 files changed, 206 insertions(+), 81 deletions(-)
---
base-commit: a9c48428cbd8d96b26f92631d0db6f8519c5fcc5
change-id: 20260407-dragon-q6a-feat-fixes-6a30f6ba8b18

Best regards,
--  
Xilin Wu <sophon@radxa.com>

