Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479783;
	b=JudWAIksdlJAIX4o9b3U+iPTVNAMDp2B9ByV3LKDgtOAyDt4W56fgFg09D7SuV1lRkmN
	 KKFdQDxz8TJ/tDbCce6NLaa97yeO07oij2bcA5w5OgAIXqCFxfE20pVBBQMx4aOSZdNhc
	 0X21kUcxqHLb5yvbpLFKHqQdoW2Is6iwOZWJz8rcjKyOus2hdsdNwWaA7IpsL18hkaV16
	 /RmgvPupXLCH0VEtKjbMUw7KGql3YBrK8zOTG79VPsS7YbSTcrxfrBpMJipqCljPDsjhl
	 i1kQTKdLwrY3HzU27nHM2lIeynAHAE1tMtPUneB9hUKoSJE3ngi/r+mBbVX89psAKPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479783;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Z79wkktouViRH/XF8Tu+73n+KMlEINptCvxfj/7xJA8=;
	b=MUIAQdgEd3VyIrCGhvV6EdN2DRYH0FwiU9S4F06zgBPcMO3jDmR1X9+EHMDFtQpUh59W
	 P/u2k7gT9HCniw4V0uQv3rbHhF6Buzh/NTGKFJCZ+MR2D+qaJeXBhBTagpxb/UGCpWI/j
	 w6enaVY06FSOHnfCh8Y0lPBcRrVrJcQ9V/Lki7AQKhL6w7GUbM6RcIrYz5Mf34TZS+J19
	 nEFzBwAVP4r2UcEEG0jxESqLNMocMRNTYmtXsuiLTBuDYgueTbFv6w/7MMemgKTrilUkn
	 ggPYl1IeM5icOJjWhR7+W/LeYc2EbDG1VZ7OsQjCmCcr7L0eFMsJ/GWhV+PwWlVg8pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cyzxWW39;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FxL2ll6K;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38C12606A321
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:56:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38C12606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cyzxWW39;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FxL2ll6K
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bNfI2230300
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:56:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Z79wkktouViRH/XF8Tu+73
	n+KMlEINptCvxfj/7xJA8=; b=cyzxWW39tM7W8qTFb+MadjS7/9Gc0IS4m3oSQL
	/rSdB48dQ/pbAvv38JvgvJXUrmBhuPHJjVs1Z8DiBx/v4iajHVDonJt0anyAMBEr
	AN7nA+1isY1JYooiCklWyk2eykCY2IeauK8LWHnr3LddAoo7Iy7v8NKUMtNps+jE
	GcFiIuBbeATxziGvGKMIR50YWRMbtqqqU6Nj0geeKVwTPa0HQ9C/E8qUIWbGmKtm
	Od9S00emmumUM8D7MmULiBAD/OnyyEx4NJuAjQHdnQVhEMx2SDSyjzWXfSH2Ltb7
	8vJ2ZOPFedrP6yHLvelu3n7YzGtau8y4VNlJr3eUO9YZ5d6A==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e1xek-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:56:21 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e119cacab1so234331b3a.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:56:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797479780; x=1798084580; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Z79wkktouViRH/XF8Tu+73n+KMlEINptCvxfj/7xJA8=;
        b=FxL2ll6KIzQvUbPVORwPKpuEZfhoEJdZLz0H1W/rgicB/1mDYKI7ajWd4RjiW+64vT
         wgMNqW9KhD1seNg55uFSW/mQxsSo8SlW3Q/NnjQYo34UCMlLQIDn/DoNbs0/oJWdBQd1
         xug5HvoBTQ9HATlTyo70upqZ4l9wQvGPavdEpI+xmx+hm9KfLoWnf7boIugM7dmCtWTL
         JIWMAZyqUCwcE17dVcvr5TCFent2n42FlEiKqdAp1UMNNSejZmOW4xmkjkNUTWWltIW/
         COUC+p4ImfVLcjnFSBAsdGwSi0d+SToHRxXnRsRSh2AgAcSmMW6Wn+05Jut9vs3MT+px
         2nbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479780; x=1798084580;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z79wkktouViRH/XF8Tu+73n+KMlEINptCvxfj/7xJA8=;
        b=QqIcO5dzYYXWTccJvIOhH3wuS+wlMhrbVq9xhnD5DG8zgWz5Az/JGY80IVGNH8BCjZ
         g+Sa6W6fqyoTbvDeRVMkkXfbLr7KtduwKivBN0DfpH50bielROE1uoTj1wwQHaWVjGNz
         n+uqKA3VyKC1AoQegsd8A4NFEj81xtCNyuSojR0/3V4CF6/USII7Xd+aFe3AJoWwE/ww
         TbfpwO0SekRajEh8d7A8qdC7voeBMeXbfXw4Y6W/190K7iRxEY5DKEA1+/g4Hgk1PrKq
         PNfGkqEOjE1WRHZI+TPOLXoeoHbXSFvqgHa0FHH48esV6xjX4lW7fB+o3ijkKe5/viwh
         qNLw==
X-Forwarded-Encrypted: i=1; AL+hErHjvo2j7vA/qn2AxuC0pdttuV1G5fmyTNoWq5kI6Cb9DSuONV0UiAUOf11cP9lAZJgC7vjH3abAofoqOYk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6tL0vdMYr1oDwkj5adcoV/DEjCaA1lm5S0N6tyK7Xjw5ZfT5N
	uto8LIm+0df5++Mwbn52nFc0x6kt/qwuU4ITE6YMwYxWVEff5Xqs0UJ31FS6aiarzrbAd+6dz5Z
	HFI1YlgIZ0HSGelKlpFwLZkL/mpKH8Ea/yvwCocvn0p1w7OzK7X9CAcyAenUitjCDeZk=
X-Gm-Gg: AZFdTZetCc3OyNx/h6aUXuIY7k67oy3BQukvJRdaYvlsAGj3E1h9dei6qrhEVc2tEvN
	jyKs39HL6ie18vh3sSIaRtZ/pSShNWKjhHp+6L/U8BoGERdhyzmLzFy16CCHO4GT75RSxMXKx+o
	h7bMJcUpa6ArXuHUM6PpM8yhHOFXWwEdAfoiBy/k8LQKO9IttnJ6MQFojoXYDEhxO1zNeZA7jkn
	+76FHm2+x4p/8jCjSwOHFlWQY8TgT+hOS/QaLKUXya0chx/a3LQwKxkLgQg02V52q6zDQ0rM9CE
	UzwY6OzbZvht4zG8FBTQV5N63vVJ03EndRqXjFAAnavESHeyzuL843mczVjQJUCnmoYkaoWADGH
	cr7lWkWr2x2kSNrdCYkpfTQn1b9hd70nyC6XsporhTwPbQIDvaz8R0C7KEYZ6UQ7HKJALnpk5BZ
	LamRhYKR+8
X-Received: by 2002:a05:6a00:2e25:b0:8e0:6d07:f113 with SMTP id d2e1a72fcca58-8f210eeb203mr364980b3a.56.1797479780488;
        Wed, 16 Dec 2026 19:56:20 -0800 (PST)
X-Received: by 2002:a05:6a00:2e25:b0:8e0:6d07:f113 with SMTP id d2e1a72fcca58-8f210eeb203mr364958b3a.56.1797479780003;
        Wed, 16 Dec 2026 19:56:20 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm6852982b3a.38.2026.12.16.19.56.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:56:19 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Subject: [PATCH 00/12] Add support for the clock controllers on Seca
Date: Thu, 17 Dec 2026 09:26:02 +0530
Message-Id: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAFNdI2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0MT3eLU5MT45Jz85OxiXSOjZEsLIwOTRDPLRCWgjoKi1LTMCrBp0bG
 1tQA3o9cpXQAAAA==
X-Change-ID: 20261214-seca_clocks-22c98204a69a
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b235d65 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=_lMsuQ49BlvBWuxhxV4A:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-GUID: QogTw6SchhIGvdRrkcTJ6tkwbWp6E_64
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX3L4Gl12sEX0b
 NrCwl5ckJrJof4c4ho8MpOxoqui42gLCW6fMk8HV6e0dNbiM9oqoBklXDdkgZZdDAuK2MxCJ8Kq
 buqgV0Fw9uhe4wMcQR3VlbqmDzg/Q84=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfXyVBiWWWRxKEh
 aEJ05NxaADvqMRYYKvtb/fdwnh6XWEgzoFmprySwqxZagPghLuoEuoBsdI6uPAmeI44j3IO2WkE
 +vWwfkK7mXFHxisELNe/O0FpMWswKrxZGmyBQeOEeQlVYaZW2TxFzG0Mn7oBmbkMPiqDz7SFh6i
 w5c0uTl7i5HLESWw6OkVvaxWy2FaNGNHiZkSj1O090cftRzfNNHtPkU8tzJp9m4cFCa2TZQVvlj
 kOStXVmkkAGGQNWrkplWb8C35FbszmGYuL1T6UPWNzfhz1WE/KNOcEVRXFa8NANZQSsSX1gLF+G
 XXptgeP0bVyOJctjEcyisMWWbP6WDpjCJapxq8o0S4WXKIj/m3H+finwHYLtVC+HIVEhd2IbmuH
 SnWb5/JY7ZsvgQHvnuVZmClpoVL1Zig0B9jXd87x8LubG08md/dGKFVDX7OQJ9JZ+LoghffUZas
 oRj4zCYL4/AXoAyNNtQ==
X-Proofpoint-ORIG-GUID: QogTw6SchhIGvdRrkcTJ6tkwbWp6E_64
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170015

Add support for the clock controllers on the Qualcomm Seca SoC.

This series adds the DisplayPort RX, display, graphics (GPU and GX power
domain), video and camera clock controllers for the Qualcomm Seca
platform.

The Seca clock controllers are largely compatible with the existing
Qualcomm families: the DisplayPort RX and display controllers reuse the
Nord drivers, while the GPU, GX power domain and video controllers reuse
the Glymur/Kaanapali drivers by adding the Seca compatible and patching
the few differing data fields at probe. The camera clock controller is
added as a new driver.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
Taniya Das (12):
      dt-bindings: clock: qcom: nord: Add Seca DPRX support
      clk: qcom: dprxcc: Add support for Seca DPRX
      dt-bindings: clock: qcom: Add Seca display clock controllers
      clk: qcom: dispcc0/1-nord: Add support for Seca
      dt-bindings: clock: qcom: Add Seca graphics clock controller
      clk: qcom: gpucc-glymur: Add support for Seca
      dt-bindings: clock: qcom: Add Seca graphics GX power domain controller
      clk: qcom: gxclkctl-kaanapali: Add support for Seca
      dt-bindings: clock: qcom: Add Seca video clock controller
      clk: qcom: videocc-glymur: Add support for Seca
      dt-bindings: clock: qcom: Add Seca camera clock controller
      clk: qcom: camcc-seca: Add Seca camera clock controller

 .../bindings/clock/qcom,kaanapali-gxclkctl.yaml    |    1 +
 .../bindings/clock/qcom,nord-dprxcc.yaml           |    5 +-
 .../bindings/clock/qcom,sm8450-camcc.yaml          |    2 +
 .../bindings/clock/qcom,sm8450-gpucc.yaml          |    1 +
 .../bindings/clock/qcom,sm8450-videocc.yaml        |    2 +
 .../bindings/clock/qcom,sm8550-dispcc.yaml         |    2 +
 drivers/clk/qcom/Kconfig                           |   19 +-
 drivers/clk/qcom/Makefile                          |    1 +
 drivers/clk/qcom/camcc-seca.c                      | 2595 ++++++++++++++++++++
 drivers/clk/qcom/dispcc0-nord.c                    |    1 +
 drivers/clk/qcom/dispcc1-nord.c                    |    1 +
 drivers/clk/qcom/dprxcc0-nord.c                    |    1 +
 drivers/clk/qcom/gpucc-glymur.c                    |   47 +
 drivers/clk/qcom/gxclkctl-kaanapali.c              |    1 +
 drivers/clk/qcom/videocc-glymur.c                  |   60 +-
 include/dt-bindings/clock/qcom,glymur-videocc.h    |    1 +
 include/dt-bindings/clock/qcom,seca-camcc.h        |  149 ++
 17 files changed, 2883 insertions(+), 6 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261214-seca_clocks-22c98204a69a

Best regards,
-- 
Taniya Das <taniya.das@oss.qualcomm.com>

