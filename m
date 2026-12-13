Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.243.244.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797155381;
	b=3BwaJAu7NhcjbI6apJCRTfaC2YDy5Er2lMMEufw2RkEFqYuKaHqh8fI71uT9nySbr1SN
	 ptVAhReXNY6k7MrOMQKAFDUt47cT+bKFeXhhqGe8ZIy8m0LT57dadCmP58EBnmAxnPYjT
	 Lsbku2hviQEXf+MHqfhNTrExIHqZK80x7kBuSD/6mQbUENYoyLSiRbCfpHZMissCeTfji
	 ealfVhdcXJOAlYEQG2PfbYjMr7TxsJlobu92WgSnKSn47yzozRxW2FxfQW09OVcStdwid
	 pDjmMYl102P85NTuLx3m2rk9hGaKTk6fNE8IgXXi5TmwDwkGp4HzN9u4To7EDJFGGCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797155381;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=amGuWYEKIxqNQL5OT0Dyx/cei0wfpysSnbcEjLO8UHk=;
	b=4yPg0H/9ufjiI+SV7kwCw8yRZBuRfood0g2IYEn+hPdyZXizXFx2Z4OjaZ+fqnDpw6tn
	 u6e+vn7gbyIjcq/tqZi3jVbhYLTOEu28P6xwkKw9qhYXjUgy7CMo1cx529Ghsz1/OJjRK
	 UJikyRGy378VQRZ899jYTmDKDBx2LJQ9LLWo1cLwo2k7HL8n8c7X5Onuk8Rl5hPjosSQV
	 XLg/8yigsYGrjY4b9mgRw+5J/ot+CgnkWnn2mZDp5ySeXRY5yZQ+hMmk3RgaMG0cD0Ysi
	 KKe0wZgH6c/5NwFh4H/FMSOiFvQmd220LjU+xd4JTqHGy64TpYlJWZR8aH2z1bcfEzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.243.244.52
Received: from smtpbguseast3.qq.com (smtpbguseast3.qq.com [54.243.244.52])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F75D606A31D;
	Sun, 13 Dec 2026 09:49:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F75D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip2t1797155363t9a9675e1
X-QQ-Originating-IP: 5Iz7nTDvpTxN4FHYzR+K6qHGs32bKx6eQRJw4Pjqhto=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sun, 13 Dec 2026 17:49:15 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 3341302399119034913
EX-QQ-RecipientCnt: 16
From: Xilin Wu <sophon@radxa.com>
Subject: [PATCH v3 00/10] arm64: dts: qcom: qcs6490: Radxa Dragon Q6A
 feature enablement and fixes
Date: Sun, 13 Dec 2026 17:48:58 +0800
Message-Id: <20261213-dragon-q6a-feat-fixes-v3-0-d8bd3ca545bf@radxa.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNywrCMBREf6VkbSSP0ocr/0Nc3OTethFsNamhU
 vrvphXEjbg8zMyZmQXyjgI7ZDPzFF1wQ59A7zJmO+hb4g4TMyVUIXJRcvTQDj2/F8AbgpE3bqL
 AC9CiKQxURlYsbW+etiBNT+c3h4e5kB1X2droXBgH/9yOo1x7/z6i5ILLHCzkNSJpPHrACfZ2u
 LL1I6qPRSopf1lUsiipUVSmtiU235ZlWV47qkY6EgEAAA==
X-Change-ID: 20260407-dragon-q6a-feat-fixes-6a30f6ba8b18
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Shigeaki Asai <asai.6265@gmail.com>, Kel Modderman <kelvmod@gmail.com>, 
 dragon@radxa.com, Xilin Wu <sophon@radxa.com>, 
 Stephen Chen <stephen@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3724; i=sophon@radxa.com;
 h=from:subject:message-id; bh=swRFmJiJSPfZXebU7/5cNCNoMlLigYr6NmFg4efZSU0=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNlyWTKZO5UUs/tWFUtHb1z5pcPNtdPQQW/2W5U91z3uL
 1pzYemUjlIWBjEuBlkxRRaFeIa57JW5156KlerBzGFlAhnCwMUpABMJr2f4X18qt3rRO+ukNHn1
 uKK9scwvXi4KeNMX1S68Kug/u+rsvwz/3f5fmJqncL189QmnmxtqOW60BMse3PJzlqVw+u5PU/d
 v4wIA
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: OQwM5IT+lN6MZK53hT/yrBm4zTfaXbxkT9uSSwLLTJDNClip9K5NOSIt
	iim8RkCbMDh6CXV+SG64YKjveLesS0KiHL6nzi2SQ7eBpSiZW79HUYSJb/JeU3cbTcxDZa8
	EnsgFjQNJAPaOel6krm7GKPMEgyi38LnCipqpHDhyoWKmpzuusa+3TJoswi412/mWLyOK5g
	MPFEZhtWxeyEBfD+bX0FgusZDoZMnXaAMJKUF/XIRpqyC11Vx2bXNgZc8BSyE8QST2DXN5d
	neBS3WiSK5Q/GKICl6/UF74lfnI0OwWJFqMSIxfyY9Vq3f/0kgvKZr4uHPrxkVtAkHYbtn9
	EA0DssoleMCX3KbTL4Cb0mE2Ne08seMppvKbcsXnoVzkxBP/GQEJqWqIpv3p7ZWMmy/qEtj
	bz2bdLkdVlNQDwhRDlrhyczyikKQTXSh6/X22Is1vOi5BC1gZVjnTEWNZKQFY3fIYc15x8q
	rQdqUk1ZpYohcacRuMhLqeFGTTCa6Rtlzw/pdnT1qMEbu66E3e9gaow0I2quH/JRWLcENW9
	6Ww8vxb2eRNHz9rGyCLejwcMNyYU/W73792BamvND0NlJxGLWN19LakEk/9rqhQ6FkQ/WlR
	thZ0C6CjnAnO7A6J7gL5J33B9BwcuLj2M+sDG50C1ZwSOCxAwpHAzF9T1c01EgDouAm8LFn
	tho2/N9esD/I9mQcDgZcXvmPVWSUfL+QjvDemczCp/zIXQQZiEdYkRCo6RcYZsI4SRSan4G
	X4GMtk86kdCBASGNoTu1pNiYhsnVJIvjr2mvr2T5drT7pzBVc9bxrZR38DKC6xmK1S6m4ad
	eS7PELQ6zwCsx0afB9WNXeI+Sl1r/aWmS3vkUqkBBlsvtTXGqk0QApDgYr5g0urgGnMMMvr
	sQ7deYcFO9BuicvyqrE+aYujFtFG/8ONmbf3pRvNdvPwI9htOLw/BMmi0dnmbcxaQPhae/H
	uueelYmVVm1InxCfJYnsuuXJyWJr0QrRPhCaWdTI0bP8HHTz6jD2LwU+t6/wlKr0RWPjoZY
	uz4LJSz8LFkqQunAJ8qzi4p4Tpn55xiVSQevuW+Fk7Ht8Z94lRvq0vGHtxDo0tRzITdrd+w
	g==
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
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
Changes in v3:
- Patch 4: Fix the swapped vdda-phy and vdda-pll supplies of
  usb_1_qmpphy (Sashiko)
- Patch 10: Keep video_mem at 7 MiB (now at 0x85b00000), so that the
  Iris HFI gen2 firmware still fits (Shigeaki Asai, Kel Modderman)
- Link to v2: https://patch.msgid.link/20261211-dragon-q6a-feat-fixes-v2-0-213d08b9c7df@radxa.com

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

