Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815728;
	b=dYQgm6A/EtNlWjr6fSa1of+Gm81ebWCQHFe9vakAXLiVVEC+ImswgaGAYjYR59RyxUzG
	 6tzi5HBWKbmHYqK/YM4RvmY3fD0JP/az5W57y3lkqEExFRsYCOXNXIQtw8v0YUOLFUzHb
	 aK/Gf7FnNGmSU6dEjTkNvgS4PUT/BHoYL5/1PZlSXWMnRLBSaC6jjb12Tkmx4kP4BzZG+
	 oAjW1bSffG1g1Z8aTXKuZgrfMhvQvEdweExoyk7ai087kh+WMk5db+vZIOdI4DoB5jOdD
	 5un2gd8fyBQU0vi2yW2hOT3q2BeWPfLnLPpf7kI8v8B3VMdSyjqUikt1pmNmtcLb2Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815728;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=imUuFdj127w7OeC4IgTBIBkZLHtWYA8k26qAA5IjUKA=;
	b=Udwn+KinJ/TluoKLLOayMguVNWVnjOZvIxYgtbNXvq+BBiomg3n3BMlbuXgreXNIEtgJ
	 91x2b04fuiYF3vnzcJx+h0HR4gEH03lwBdEspQtyT7E9zRhnq69EixkhGI00N0MGbzES1
	 2EUH84NyFRle5MfLyPNZmFeeiu6GPT4zRTorrUXYkRnNpZYM0HEmxo5grC9WGx4eR2Vsb
	 Xg93Eeexp5hs7VpUhgXxGxmJ66adYkauMJdHElS5VKTEJjOx2HTLKia0315a9S2Ku0iUS
	 JVVaT2BtuJn/ksb0N/LrnX4mRIXan4intHPh3oGfwJCb/3YN3IsCy0XDkqwo4Fcnd6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h1tE3Xtu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZUHMpLuy;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C30606A69C
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:28:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82C30606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h1tE3Xtu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZUHMpLuy
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASWdH3721511
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 11:28:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	imUuFdj127w7OeC4IgTBIBkZLHtWYA8k26qAA5IjUKA=; b=h1tE3XtuOdehxsV7
	GWmwgEn9nLNjt+iP5Bm2AgvVUHMN5/8W6Uzsnr1aPtDZ4fYt9ihU7ellAPZUeqBQ
	W8wq8XoMGZ1IbzobL1HOrQPvkl+hJWJBXBNwKizZAGzFLiQRXET13+lonm7+QfwG
	ODHmKslddplVY7Eza2IheI3eH+iRhc1gnyj+G7Dy/384MTVCfo8sBe9CNtS5vRU0
	7iomG83hliJe3c780LfygMz9Fe5ebcIClNz6IHgYulkmFnIxXvx4bfAfLFFVGaq/
	e+hP1nPivTa8+J0ShlFfLgt/9dKJA7GpsQT4wXaSLo6NUEbDGyXENF+J5ukEAI7P
	1CL8EA==
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerf234xu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:28:47 +0000 (GMT)
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4f8281066c4so771896b6e.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 03:28:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796815727; x=1797420527; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=imUuFdj127w7OeC4IgTBIBkZLHtWYA8k26qAA5IjUKA=;
        b=ZUHMpLuy766uR0GHbmuqMW2ZsP+xsJBMLAABV4uXrcO9wk+bD6S4vo6AvFIGG8q0xt
         1bk8z1Gw1Oeskb1IRQ4chsdboQT2LUzgwOwd5C/uJLhOmuRSTpQ1OS8rVpSSpT/UcaKl
         CY/tad8TrSxWia7vF8I6IYxRRzGTtWISnJIvE32YU27CY3v/BlKgVIIEAk/ABXbLdOyp
         uWJRr09jUud8GGqAnNUVxb9m69tPIBNoHmj4KLeDOfT7Tg4MlsXvYJwiPiUH73Yr/t4X
         Gmd26v8PjGvAtElHl0ilDOm2tFLnjEmscpq8CDIcQ79hsLCf+FUIjF43GI2tNxXhhaej
         1rvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815727; x=1797420527;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=imUuFdj127w7OeC4IgTBIBkZLHtWYA8k26qAA5IjUKA=;
        b=fLTJP2D9qwAacayvTOcvMUml/UzXrGLqO255I35ySKa88I1fRebl9IzSw+iUOS9wIG
         8UGYURIj5y8rLi/eTg3tMT/KhHT4oDHWnmjkTkgPo8VqpJ+xWFSuVfH48lDqjzW2YjfR
         5BC3dEVJ32J2jZRHawr/jOne4DQ8VibDAHyhcWx+IO0UfqyrfhGd2OBRXzLaoDkHaT3/
         vr6Ohp3RUT9Fta1bd8+NjgUV0B1FDZl4LxQdpPr8ppofrhcUL0/FUMhWinonQtfVleWg
         05XHZH8MDnV+C7w6niQY/AaiwW1Y4O+rXmkRHuJD06H/kwm+VP/qDUgqMdsQbVovoFXF
         WfTA==
X-Forwarded-Encrypted: i=1; AL+hErGkHnoRJURAUTx6FTGz0pb7UabvQBdx0sC6hh26E2mK6F/YixwREI5IC812s7LYilv44sPmxmjm6Xdbee0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8NDm0vTcxnq7YeqG4mhPXT4PSJsUUddO7fw6aHh1gx0tv+oaAL
	CGgDQ7MhC6wpPbyn8VsGxsaVq+1RMWNebbftIJpv6C55HSD5nW7FO4ADhjhYMAzNJ4UtjLI/vAi
	WHJgKmRZmaEmcmQKs2INDpUbFRcsx+NHDlxgPzY/4u6DHX5y2+XHTnv3o6U0N0HgvrOk=
X-Gm-Gg: AZFdTZfGgLJML9HwHL57dmYrjPiTCR5JfRtSCF2ikYEg0qxxlq+b6SiD8u9YM3OSLTZ
	xGkxlBOMkFd6NBjoR01Ih/F5IXvm2EATfDqzyX6QojLmhqi4tUJ1zybsyQ2UF8JNGgb1jlmvAGb
	TbXgkRQ8lzJFLvX8PItKBI2QWZfOnL6+Fw22OtJsiP7yed4u7jGLfmCxrEegKm1zdHctLN9Zneb
	kaRpZ3qUVArs2r/MOAqWEX8K6v6s+1zglyhvdVVlfA+Dc9TvIrxRSYWfqRtZG9v7lnNctxOhNXi
	9ajXcK+1DjgmdTLDANNU3dA5c/BFWO8aGbvrYNo4AXySxp3UjNu8immmDGCUoh52PKb2gETOYS3
	PElmBCiQoB4Mj4m9LhOiCKWAHbNX7uGOykCzILKJo40VPQg/DzUN41Tk2EY4iMyrZ5bxvzRy7ZE
	7xA0bXGkXW97kmt1qM36MR
X-Received: by 2002:a05:6808:4f09:b0:574:524d:f242 with SMTP id 5614622812f47-57f93eb0600mr1548769b6e.26.1796815726711;
        Wed, 09 Dec 2026 03:28:46 -0800 (PST)
X-Received: by 2002:a05:6808:4f09:b0:574:524d:f242 with SMTP id 5614622812f47-57f93eb0600mr1548755b6e.26.1796815726324;
        Wed, 09 Dec 2026 03:28:46 -0800 (PST)
Received: from hu-qianyu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f95dc28c3sm1412365b6e.1.2026.12.09.03.28.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:28:46 -0800 (PST)
From: Qiang Yu <qiang.yu@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 03:28:35 -0800
Subject: [PATCH v3 2/5] phy: qcom: qmp-pcie: Add qref and refgen regulator
 vote for QCS8300 and SA8775p PHY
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
Message-Id: <20261209-8300_8775_refgen_1208-v3-2-5ec36ece6dc6@oss.qualcomm.com>
References: <20261209-8300_8775_refgen_1208-v3-0-5ec36ece6dc6@oss.qualcomm.com>
In-Reply-To: <20261209-8300_8775_refgen_1208-v3-0-5ec36ece6dc6@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Qiang Yu <qiang.yu@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796815721; l=3951;
 i=qiang.yu@oss.qualcomm.com; s=20250513; h=from:subject:message-id;
 bh=Q/ee8sqbswNbHuTDt2l0AlUcY+T3GuhnOs26W6J1Y5U=;
 b=/S7NhpAh9kKpKaYtMUf2Uo95KtemGSuIlL2o+CZoPyz+xSoyE/V/H6QXdjk5uTZbi961D3YJR
 AVfGaJUfl0nBgkTtqDb8T9YJm8fHtZT5A/QVGkNcufXjkjtuqRUAQtm
X-Developer-Key: i=qiang.yu@oss.qualcomm.com; a=ed25519;
 pk=Rr94t+fykoieF1ngg/bXxEfr5KoQxeXPtYxM8fBQTAI=
X-Proofpoint-GUID: EfyG433OX4XThpS7F5KFXMxQECoY1zcv
X-Authority-Analysis: v=2.4 cv=CdOdd7rl c=1 sm=1 tr=0 ts=6b193b6f cx=c_pps
 a=AKZTfHrQPB8q3CcvmcIuDA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=YIk--k_AxM7rg4eFQkcA:9 a=QEXdDO2ut3YA:10
 a=pF_qn-MSjDawc0seGVz6:22
X-Proofpoint-ORIG-GUID: EfyG433OX4XThpS7F5KFXMxQECoY1zcv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MiBTYWx0ZWRfX8FQew9u3Zz9z
 cQKA5B/pWcoafAlAxd8UceuV8hQJYk2d42GcUNP+XXIdzlcy53hVvauNBaG7l0com3yIgGBuNNZ
 wtd8xBaYxJsO67pQJqxhIbWC9qBOuT6qgiz2BQQ26dQG6nNr9UVDUCD73pE6x38RHPn4j9KHGKU
 mv27E64+b+5rbdg94S+P/JAootukm5/nKwIDE9i0/AkulS0pUshC2C5FdfbQA4zwN3pMaRNxIyG
 Ra1Mi1V6W16ENFoEhU2a2Yu0LUz0Tg1xAHDUkwUxXJwK7vsRATby1+E7Uuv/cHKcK0p4sF2tA/y
 jSvroVkrDA5hQAb+K/9z/122HhSIjgVYjuyN1uEL0aXrnh0zuimVOCTdVzjw6w25esJRkhh3txh
 7ZGWKV5OlUEdzZ4xg73qeNyRia3jPbxK3n8sNr9rWJA9SgRcdKPan9LZk7CL1ldbJtA4ol44OCB
 i+qyJpnS8j6aP3yXhsA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MiBTYWx0ZWRfX9p5jMTyN1vV/
 Af8W2PvCFHouf6w4Uz1yuUAK3UZ9ht9JERbzDddJAVImdY+hW7GLcBnVd4zxz/IxY15tKpddL99
 x2Ct6Y73CYB+idpyRLaHDf1I7K6oyOU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090042

From: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>

Add the vdda-refgen0p9, vdda-refgen1p2 and refgen supplies to
sm8550_qmp_phy_vreg_l, and use this list for the QCS8300 and SA8775p
PCIe PHY configurations. SM8550 and SM8650 share the same list but do
not describe the new supplies in DT, where they resolve to dummy
regulators and keep working as before.

These supplies were missing from the original driver, which was found
to be the root cause of occasional system crashes observed on QCS8300
and SA8775p platforms. Without voting for these supplies, the PCIe PHY
lacks stable reference clock and voltage, so the PHY never becomes
ready and initialization times out:

  [    7.303119] qcom-qmp-pcie-phy 1c04000.phy: phy initialization timed-out
  [    7.309948] phy phy-1c04000.phy.0: phy poweron failed --> -110

Note that due to a hardware issue, QREF actually depends on refgen3
rather than refgen2 as documented; refgen3 is therefore voted manually
via the refgen supply as a workaround.

Fixes: a05b6d5135ec ("phy: qcom-qmp-pcie: add support for sa8775p")
Fixes: ebf198f17b5a ("phy: qcom-qmp-pcie: add dual lane PHY support for QCS8300")
Signed-off-by: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Qiang Yu <qiang.yu@oss.qualcomm.com>
---
This patch depends on
[PATCH v3 3/6] phy: qcom: qmp-pcie: Add endpoint PHY configuration for QCS8300
https://lore.kernel.org/all/20261114-monaco_ep-v3-3-7fe227cdfac0@oss.qualcomm.com/
---
 drivers/phy/qualcomm/phy-qcom-qmp-pcie.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c b/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
index b712164982c1..110ae782b249 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
@@ -4155,7 +4155,7 @@ static const char * const ipq9650_qmp_phy_vreg_l[] = {
 };
 
 static const char * const sm8550_qmp_phy_vreg_l[] = {
-	"vdda-phy", "vdda-pll", "vdda-qref",
+	"vdda-phy", "vdda-pll", "vdda-qref", "vdda-refgen0p9", "vdda-refgen1p2", "refgen",
 };
 
 /* list of resets */
@@ -4658,8 +4658,8 @@ static const struct qmp_phy_cfg qcs8300_qmp_gen4x2_pciephy_cfg = {
 
 	.reset_list		= sdm845_pciephy_reset_l,
 	.num_resets		= ARRAY_SIZE(sdm845_pciephy_reset_l),
-	.vreg_list		= qmp_phy_vreg_l,
-	.num_vregs		= ARRAY_SIZE(qmp_phy_vreg_l),
+	.vreg_list		= sm8550_qmp_phy_vreg_l,
+	.num_vregs		= ARRAY_SIZE(sm8550_qmp_phy_vreg_l),
 	.regs			= pciephy_v5_regs_layout,
 
 	.pwrdn_ctrl		= SW_PWRDN | REFCLK_DRV_DSBL,
@@ -4699,8 +4699,8 @@ static const struct qmp_phy_cfg qcs8300_qmp_gen4x4_pciephy_cfg = {
 
 	.reset_list		= sdm845_pciephy_reset_l,
 	.num_resets		= ARRAY_SIZE(sdm845_pciephy_reset_l),
-	.vreg_list		= qmp_phy_vreg_l,
-	.num_vregs		= ARRAY_SIZE(qmp_phy_vreg_l),
+	.vreg_list		= sm8550_qmp_phy_vreg_l,
+	.num_vregs		= ARRAY_SIZE(sm8550_qmp_phy_vreg_l),
 	.regs			= pciephy_v5_regs_layout,
 
 	.pwrdn_ctrl		= SW_PWRDN | REFCLK_DRV_DSBL,
@@ -5464,8 +5464,8 @@ static const struct qmp_phy_cfg sa8775p_qmp_gen4x2_pciephy_cfg = {
 
 	.reset_list		= sdm845_pciephy_reset_l,
 	.num_resets		= ARRAY_SIZE(sdm845_pciephy_reset_l),
-	.vreg_list		= qmp_phy_vreg_l,
-	.num_vregs		= ARRAY_SIZE(qmp_phy_vreg_l),
+	.vreg_list		= sm8550_qmp_phy_vreg_l,
+	.num_vregs		= ARRAY_SIZE(sm8550_qmp_phy_vreg_l),
 	.regs			= pciephy_v5_regs_layout,
 
 	.pwrdn_ctrl		= SW_PWRDN | REFCLK_DRV_DSBL,
@@ -5505,8 +5505,8 @@ static const struct qmp_phy_cfg sa8775p_qmp_gen4x4_pciephy_cfg = {
 
 	.reset_list		= sdm845_pciephy_reset_l,
 	.num_resets		= ARRAY_SIZE(sdm845_pciephy_reset_l),
-	.vreg_list		= qmp_phy_vreg_l,
-	.num_vregs		= ARRAY_SIZE(qmp_phy_vreg_l),
+	.vreg_list		= sm8550_qmp_phy_vreg_l,
+	.num_vregs		= ARRAY_SIZE(sm8550_qmp_phy_vreg_l),
 	.regs			= pciephy_v5_regs_layout,
 
 	.pwrdn_ctrl		= SW_PWRDN | REFCLK_DRV_DSBL,

-- 
2.34.1

