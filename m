Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.207.19.206
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797155394;
	b=MG3EdADmTECqOrnCZk+PuB7ShnVd8QWkfDv41pSFOpbZIthXIRtEQKIXt+Fo3DyUsGkY
	 0l5u4qOgdQ2zJTYV9rHA722Y/4FEdnKixJm0r8cIJNGGgKKhBPSCXLlSt90M9Nz1ZPUQ/
	 ezp3D/QW7Q+1GpJk0tvP7Uh3HN5bmPpr4S5mIOLr+zGMq3VamMKyA5bpGKWRJeD6CGNuG
	 KYKYdqbWnnVaHvhTP//fnEbJSCTFcXpkKtIMaq77dAv0zkW2ugz/LXHJo+FkGHK2ZFlwv
	 mB3bF3P5mIRv0X3vsvtL53DPzWenfMV199mWkbGwKwgxpqldjLTmVScG3a21JyhhVsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797155394;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=t5IOtqMzUKg/xFauST5B0Szg3ZH1vg7zowh6DVM79Vo=;
	b=VtxrxkhxC2IEnL8hs4HA8sLafe1S7+RMl5QoThvS6LCbcCVXJJZb+OEQdhS/CUpMXpD+
	 FcjQbN2FcZQaz7wjyTeK9WygMdDpH827HSdmTNd1YhrwT3MGo7h2bE06XfP1Zadj8mWow
	 zhaQg6LFWGr3r2/7HvT0B4zTsJgvy2uVR29DVRbt0qr+rHu5vuUOKWGgRUgzDgebSGqpR
	 A/vsrQ3aggMC/A44mAvBQPPUXtuaHULKUPnhm10h3TvPq1XWzH54RGf/0tfKr+KWtXUus
	 mWxknUZ2OVciqiqPdSHvtW8HSKfnaIXZpi+maEP7xO+3mvrif//p/yAJDjgVp9rA7Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.207.19.206
Received: from smtpbgbr1.qq.com (smtpbgbr1.qq.com [54.207.19.206])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32D96606A32E;
	Sun, 13 Dec 2026 09:49:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32D96606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip2t1797155377ta87b83ac
X-QQ-Originating-IP: +SBOYftSbnEj0DxlDWdEPKOikonAhCkMjU7gKEsCFVA=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sun, 13 Dec 2026 17:49:35 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 6695276397238513567
EX-QQ-RecipientCnt: 16
From: Xilin Wu <sophon@radxa.com>
Date: Sun, 13 Dec 2026 17:49:03 +0800
Subject: [PATCH v3 05/10] arm64: dts: qcom: kodiak: Add I2C aliases for CCI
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
Message-Id: <20261213-dragon-q6a-feat-fixes-v3-5-d8bd3ca545bf@radxa.com>
References: <20261213-dragon-q6a-feat-fixes-v3-0-d8bd3ca545bf@radxa.com>
In-Reply-To: <20261213-dragon-q6a-feat-fixes-v3-0-d8bd3ca545bf@radxa.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=820; i=sophon@radxa.com;
 h=from:subject:message-id; bh=N4QOa2Gch9X6lWJUop42ZXD9rtaqpdu7Y4Ep+TBnAmA=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNlyWQr/kvMust1oSZd4sfd45Y0tfGo3LWdI/P0767r0p
 KxXL31zO0pZGMS4GGTFFFkU4hnmslfmXnsqVqoHM4eVCWQIAxenAEzkxClGhtWLg3ST1y85/pa7
 ceLeP0vWcb8NOrQl8kX1tILSS42JRz4y/E+6kjt/6eTGJPNldk6ONnuvLVdzWXDnzCkukcunefl
 zrnACAA==
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: N9NPDBT3mqrZFFLJTW/P9aBUplaKBRS3RDxMbZ4ZgzRsLW9ehzXx/6Ew
	zaaEsmd3J+eI8J07L26Pmz/ZiziVY+nScSKM6sKwFkrPUM4vk3YGhfV8KxLRUQHKkAB7g9/
	9cNTJodQQOQBDcZ0xeREzJ/8BcsK17igTDT0VB9fzIwRUC6OfFHd4uIub3fSht6sZ3hbx7K
	sc00xvm/atXJEjwhy+HoP+dtUvFBSC4uY34OHHarj7PmUypWTmfxud7xHvEkBiDl9G3xRwf
	EqGukrhCCZcDjZ76aig65QJlJM4E/fy0ZcNST85jfSxeQHqUy2mYrazYIfdU5INO3jtb4Qs
	O1/d10OGmbb2DH67dUGOQEbCBKGtLVfv5Quh+gClncxrc+3iu5UTVuPvO+AJmBiRvx6KrQV
	pTFsnSDiCrF0++r1uOFAo49uwtfz4OFGiWeuUpLX52+g/IJWiqQQ0Vqm3VZMYUrXT94o+/1
	p6kl3HbwppiAbTGB0zifqrGwiqeq7UQUqWaVXiQ382APZJD6Ct47eRo96q+g+dTEciZ7EEe
	aLA9lVMQykcG2C0dGARv2bN/X5Fi7FaOEt7Yc4G+AJRyKBNZ3+u/lW3i/IGjFOGFeKRy65j
	Ci8RldyBit6m0RDMCU4hHKhNg12kuBoRZLl6LFkAZNSN35i0QHGHW3LbfepiN1a0Qmf2Lgy
	1yOaWcTtkQ2OhfGClUj2DfVXbjoUogTLyAaMJFRwwRLw+9v0QspXGZScWKmaWXQNMqwWB7B
	OQd2EQMzNPBWhLsN9X6H/0j5CBWgdmMQKBeQjHpCkWrLXMQwrpdZVHSh6v1/p5OVTvfPiII
	c6EmlKruoT0mOm4MqkApw6h58dPTClD8B1T1XW/rrY3Wqd2Yg87xQiSUfOaRNpMJ58ZKk2y
	lrIkagpTef+zBUWB0tKxZs4V7xPU5+Nm1iPQCkfTIx8YtWIAfGIwJ82ZWQp2ni6rEdDGq/C
	Wx431MCLQBymgmTNrXP3HrBTcfHcd9B+HOIhKg1RqP0o1yCaeGBUO7Y2yed2m6DuoFtu5++
	DNY3fIIC/UlgtMgNIEN3WL3qAtlNyGwiD/zwashh6pDGWS59cF57NJ38B6OXU=
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-RECHKSPAM: 0

From: Stephen Chen <stephen@radxa.com>

Add I2C bus aliases (i2c16-i2c19) for the CCI (Camera Control Interface)
I2C buses, allowing a stable numbering of these buses independent of
probe order.

Signed-off-by: Stephen Chen <stephen@radxa.com>
Signed-off-by: Xilin Wu <sophon@radxa.com>
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index b1d56f0b04bc..5ebaf63312f5 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -58,6 +58,10 @@ aliases {
 		i2c13 = &i2c13;
 		i2c14 = &i2c14;
 		i2c15 = &i2c15;
+		i2c16 = &cci0_i2c0;
+		i2c17 = &cci0_i2c1;
+		i2c18 = &cci1_i2c0;
+		i2c19 = &cci1_i2c1;
 		mmc1 = &sdhc_1;
 		mmc2 = &sdhc_2;
 		spi0 = &spi0;

-- 
2.56.1

