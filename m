Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.207.22.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918756;
	b=3htBRkG1t8pIUOT1C5a7J4q93ey1rXp+yMCphFEC8mO+S6kwiJ9VJf7jDyaD6EV7Z9mY
	 fIm1tgFPqsTc5xauPBchhYsY+Y2Q9ZN6269APHbnEVGpRw3qF9Yqib26qQEaVQC1D7axT
	 eL8ibWemWzY4GHE7vFGteaJD4T6oS7iIKok9/1gjaUgU15ElORuXnJ0sEpUv3jBBltI8L
	 XL+usnbG3XbrLhINBQKkBoiSYgIE2RPNzo7lUun9GOgaLo6fQIEQpbY+2JTCx7wQTdycR
	 lv9sw26pBnTomsIduEwYZj9MX+/RGLSM/HovWbmYwCKiLk/ZUCtGD6OaBjsERuCY5gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918756;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=e69Ppa9ww8nhl+i2NG6RnySegSZc6mTwbHpmeJdb2vY=;
	b=e162+m13sZOTuHOy0vvTFHGDIYSfjLaJ2+IH6VqwblG48zCJZlHnsBZ8Cuw7faAi5mic
	 ltw5ZBLAf15nPxfeV2LAOK52hVCSacfB3sO67/7phllpY8/oYvvciRv+WjoYlaF0d/Cms
	 uPSIf2ZD2htNm+G2azSnhBozEojAw1dJ1X+WgQwY/7nQA1iy4TJTy6TiSk7l0gGU+TOkj
	 TPsFtDyU1s+o8v1T5j8Yyd9Pj46zgyQXi9Lg5YE4CocmXrFuMnE6WLgavN4uVncyCsmQJ
	 mwhcD/MRnDVFoI6MXSMZj+jvMTwUbnAyld0LEzW9wAAkYQnYGvSSICcJLwmfIsoj3AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.207.22.56
Received: from smtpbgbr2.qq.com (smtpbgbr2.qq.com [54.207.22.56])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAE74606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:05:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAE74606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip2t1796918737t02a56823
X-QQ-Originating-IP: 1udz6OltT/MWGN0UuOv+URHMzkSW9MkIB6b9NwvlXoo=
Received: from [192.168.30.244] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 11 Dec 2026 00:05:35 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 6723373052771824454
EX-QQ-RecipientCnt: 14
From: Xilin Wu <sophon@radxa.com>
Date: Fri, 11 Dec 2026 00:05:14 +0800
Subject: [PATCH v2 08/10] arm64: dts: qcom: qcs6490-radxa-dragon-q6a:
 Correct GPIO_27 label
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
Message-Id: <20261211-dragon-q6a-feat-fixes-v2-8-213d08b9c7df@radxa.com>
References: <20261211-dragon-q6a-feat-fixes-v2-0-213d08b9c7df@radxa.com>
In-Reply-To: <20261211-dragon-q6a-feat-fixes-v2-0-213d08b9c7df@radxa.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=995; i=sophon@radxa.com;
 h=from:subject:message-id; bh=83/FPp5sBcEk0ow9LGcbWNJTuTLI+j+Ez8Em1Jq5YF0=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNlSZ3cpz/jzVXd/klpofH78/6tZb+bN/TolN8nmXxgn/
 wR/h4c6HaUsDGJcDLJiiiwK8Qxz2Stzrz0VK9WDmcPKBDKEgYtTACbSvJqR4TijqYpBrY38lfWX
 m/1unHpxmWEBf33Q2T8vRGRy1vw7xMLwP/xr16R5FRHxglv50n6vvLJR1qnQvsKsKTjJ/xDbNo5
 X3AA=
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: MdEqvkd2kWCgs8JhaeJcPqoIb8mHeUDa0xJL0tK4gKnhh0+ezfBRFGXb
	5grIxdO6xV8nOkR1sIQfYXqRSpsWEnGCu6hnAIetDSFtlTv0Ura5mWn+6ISg/sCvbDES+s+
	IlF1Uwv6LWasUK4noB/tJ+pX+ksugu3ZcQNl/uqUdENID3cF68kjZoMIO+Jd6vThTXOG743
	kF0m7cn8gIA0px1plJCmjXllmh6XkTRal40xFCw3W4aH4qrdYqqRUHUn0zrLfDtd2rfc6Zq
	t9iFNWrPA07e12S9gwkOh3iIVw+CGBkOswd0cF1vDWd8vr7ZwQl57lESZ7jyIdMiE2rDPwK
	kSYAf0ItZzjTMzT+3LpCc7st+70hMmy2/ngpMYzEtfWi9XcX42mdV4e3jIceerMwG34xKNr
	iB/fVFUiBZ3w4t612T/0PDxStq0HeX1qGgTkqBl5jztm1UGpLZZpWEXaAB6Ax2FWnVW8Lxh
	jRLTQSSiRdrfYxnbsvsws3f5+4hMlk6ZDPcwLNjuhgfxYnsALQcZw8tr9A1UoxxWiMucYn5
	vLB2LCofck8dFicHl0gkf85yFh2w2XyfE7sH5mE/3DwQCvIOiUOtD/FV9fobxF3kLaqxSXR
	NnqefRY12vU7muFKRkMEfDZ0nWpIblQ76YD3+bQWP1W8bTtdrHdBJoBYiYt0vz6LjH5h+i3
	AG8bqpusABYoIQQcC8Y3STSmmOIsujqTHYXnBcR0jqGbxuPUsKDhORbW80qqRd/npx12WKa
	0c+KGlOom/N+pa2gcz3e8Jywi5kzYNTjHULXIstYLSROUPwNUtfpGbd7WZNQ61vDwNWe0Jw
	D0+TPfjsrb0a/PvKMut3RvYJWFkDZIB7d0WXBubE5rAkvIswz/rejy4P8yNzksIYIBKL0/1
	bUOk91IrKIf2u5tFdimjAx8N6372rUI5ldFjsV2RJ/PiNCRs0AKDUv2dbPHlOw1PUb4H3rv
	9+HUR5twF0Rxo0Vh5AwJUZzwuYeatoZQrXKmkfZu5lHnNWEkdUb1lHY8eKEngBjOwMDvf1Z
	wsFZMFFmQGrgaJcf+6+wiIGAqgSj77t/8nlWdZwuCSE3bp19qn+8hzgXA/3bQeFqr4yCnzi
	j24aKZUTcE5KA+0E2KTvxc=
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
X-QQ-RECHKSPAM: 0

From: Stephen Chen <stephen@radxa.com>

The label of GPIO_27 is wrong. Fix it.

Fixes: ef254b12ec60 ("arm64: dts: qcom: qcs6490: Introduce Radxa Dragon Q6A")
Signed-off-by: Stephen Chen <stephen@radxa.com>
Signed-off-by: Xilin Wu <sophon@radxa.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts b/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts
index a31daac54c6a..2b7b1a5282a8 100644
--- a/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts
+++ b/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts
@@ -920,7 +920,7 @@ &tlmm {
 		/* GPIO_20 ~ GPIO_23 */
 		"", "", "PIN_8", "PIN_10",
 		/* GPIO_24 ~ GPIO_27 */
-		"PIN_3", "PIN_5", "PIN_16", "PIN_27",
+		"PIN_3", "PIN_5", "PIN_16", "PIN_18",
 		/* GPIO_28 ~ GPIO_31 */
 		"PIN_31", "PIN_11", "PIN_32", "PIN_29",
 		/* GPIO_32 ~ GPIO_35 */

-- 
2.56.1

