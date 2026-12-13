Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.59.177.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797155394;
	b=UNeiJLff6TnP1EoRaBY+17gj1iOXnY2Py13MC/DICMHpJ7fgBv8fLY8jtgbq79KGxBd8
	 cAALTiLkt8g1aMpigXL1lqgHbd+d1Fbkk0P6SNuGfPMIqW88aPj+cxImhM/jkbuILBAGI
	 KwoKdj87CYYv3gwidyNoFRcUkPuvuWMgFFFY4snl7lQ0TpJj8dGc1nIGeReYXMdDomCq1
	 XZMZ1RjEQTLMyO9CO3LaeXI5Ba6EccVY66C57lGbXajGbqi7Uj/G/B5XSFY6WGe1iQ6U4
	 7Pf3K33/TGHOPvaUlINzwK4GeIbtuADuCDKSlH5SSPwh6XjaUtUaXbybAxJPmRkHPHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797155394;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=f3xqJx49lkbS/MrD8EN/qpVm6jIjeL5Y3iyf+2WUNAo=;
	b=NnwG265wBVjw1XJ/13AS3lbvVF+WiwiA6YlehmiAo08kKGG2rgilosduD3zcuIssvi45
	 wNln8lwrgKBG73XZL5Xf48kDnSuVeQkwD7rJtGz/DjEfy2Xv7SvlxdYLFUCLofsnhCKgu
	 wTt322z22hLYn2yheEUq2KEeSV72QGs8mZCCPXae91w9pFEZfb32UtBYe+Q8ok8byFUrn
	 J1hkyYygKoqcum7XMoF7GIWQpIzJrYJCK2Va4tIDpJ69px2lhcWEU8GHwAXIhjPv3CLUt
	 trxrWQvmg5ePhgvfayWVwju1xBgJjZj+5KEU2LyMWLYI15BeZAp9LiJhfhuK6JJPcCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=52.59.177.22
Received: from smtpbgeu1.qq.com (smtpbgeu1.qq.com [52.59.177.22])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7354D606A681;
	Sun, 13 Dec 2026 09:49:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7354D606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip2t1797155379t56941c0f
X-QQ-Originating-IP: OmcK6oo5hbp4L0BJ77ZTy9ow7z1Tg//L2a1TUtOZZVg=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sun, 13 Dec 2026 17:49:38 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 11048324872804735562
EX-QQ-RecipientCnt: 15
From: Xilin Wu <sophon@radxa.com>
Date: Sun, 13 Dec 2026 17:49:04 +0800
Subject: [PATCH v3 06/10] arm64: dts: qcom: qcs6490-radxa-dragon-q6a: Use
 board-specific CDSP firmware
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
Message-Id: <20261213-dragon-q6a-feat-fixes-v3-6-d8bd3ca545bf@radxa.com>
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
 dragon@radxa.com, Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1212; i=sophon@radxa.com;
 h=from:subject:message-id; bh=F3oGXOU2soY0wgIiLqWcuNB5Xx5vLsM3OXI/n2Uvr8k=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNlyWQptzTOFZov2zm270PLxOv+V6uSK76fcDxXVvtwxx
 9FSc9HbjlIWBjEuBlkxRRaFeIa57JW5156KlerBzGFlAhnCwMUpABNhu87IsD0sJe+kQ/S5vcV2
 W7dXr4l4Ll7/cy1jxY4pHtyTL7ZUHWX4754fOLFr5bUJUjfLveZ7b45/f8HHYt6S13//T5jCF8u
 tywQA
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: N42p3T2RvIR9l6/FeF6k2DeoJXSnv6J54Dtz3cMo2YpHNZuCZJliU7zx
	t3IAbPuqFmyu1TM1H3/e8+Wiz0buuhc+tDIcoBEuVNbA2qk618TjWjy/y2a/Dmxls2XVH0y
	Pa5BOdaFpmIOFpcQvqR7LUKovBS11e2W0PxKnFjU0KTv5gkLonHe4bUwTF3rX/B+t4yO3Ni
	TumEfrvN/SAcA6tnu7PNvG2kh2nBmeIgdRXuRgEaZ8KHtBXfyyoDyV88zJGRymcyAbHOUfe
	PxkoQZwOZF8BLQdHR6eN2vsW8jtDuByDGOIYu7P+/L4kchhYzbEWjgvysoBuGFzL5/wLaRV
	Pv9ZpmqeFWRTTH62se0oUJfk7UtEE4RjVkFkmUnCIoOPlVqFGCLDWbVZth5js+KAWoitlaC
	au7i0K9ydSY3iecQfsdOIZfYnuVbAZoGJibnQXTw50D/RveCx7Q1lCzEAS9fT05xxOCuQSJ
	jMIkM+Wt4pdnPTy6AC0hJ14GUjhNggN2hupZsIy1QdtR0WKC0mFtRgMdRAAV9uogQR2p6dY
	KMo5E7JhvtYPqT6MLiBAL+8fslPT/s/Yu2mc3fRG91mwyB12pULFneM2YzIZBj/4ovFOHD3
	lodu12FpqK8gFIqr48m8UNExpyhqF5OXAD8LfWo2j+USP+MY7BXboVza8xl0B5vqfXwAbsW
	EPSQ35jc6WxC8itLrN0OpJFvp6rnC+GBytqpEUc7RpvANlDaHBHfH5CGH+i7eyt/gTiLUyk
	bkRcdmCukDcFmhAMf/+TWhkzuFF0WI1Dc9ct3T+xDmrv4FC0fZdraD/D56O/wnHjvEck38S
	hIptVijaDCID+ZL84X2dq0VPbiTgm5NMFYf+YsbtOEcNJNuK1GxCye+N/Jm7dWyEuKR5hd8
	qiANBs/MpM4oaFCcTgxUyoui330Gq4NHlZJKATusn/PvPAX2Oph6A+IZ02d+hlOSi4WKfNt
	2pGTP7oPaLR48ULJWjteSYjoPCNFxxuiK4JVmdYFIvfqtQNLdF3X91Xob6zuju4vWkxgfch
	q8hKGtRxlvqB4htWhC8p3jFkSf9NlxRS2ujZdKxqFNyIvVWztFgeP4Zb/LIiq3QgiOxujXp
	f/rBqqbVXnat2+Y7ZB+kobo+jkHwNspAw==
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-RECHKSPAM: 0

The official boot firmware for Dragon Q6A has been switched to the
Qualcomm WP (Windows) boot firmware, which is the firmware Radxa ships
and supports for this board going forward. The generic
qcom/qcs6490/cdsp.mbn does not match this boot firmware, so use the
board-specific CDSP firmware, as is already done for the ADSP.

The firmware has been merged into linux-firmware:
https://gitlab.com/kernel-firmware/linux-firmware/-/commit/a7bd257ea49692c97699dddda8646d9949a46d3b

Signed-off-by: Xilin Wu <sophon@radxa.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts b/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts
index 56de1d1c7f04..b0c07cb4d7dd 100644
--- a/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts
+++ b/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts
@@ -798,7 +798,7 @@ &remoteproc_adsp {
 };
 
 &remoteproc_cdsp {
-	firmware-name = "qcom/qcs6490/cdsp.mbn";
+	firmware-name = "qcom/qcs6490/radxa/dragon-q6a/cdsp.mbn";
 	status = "okay";
 };
 

-- 
2.56.1

