Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806812;
	b=c1qqk4dwLlSkBPjI8qFaWC6jwhQMy15xiLbxNktLbL5U2aT6lOZcY9Hr9z0+IeU36eGL
	 /r8qpP2pYfg9xPxjVKDQblqli9xX3FLdz1tLGAD218EheZEbspgO+8KKooab8RmDtM4Xs
	 Df28sbcfbt3/50w6h50x/0AWvoFzfH0a7vYqr17+Cv9CW7RzxkzHhCQISm9Bg8Ay1tRrx
	 5f/p/NHE8VIq094V6krO/ykMCnAgvs5u9Sb8huTvBXiwmC9xvRqaCoicT8tvD33GTpc2y
	 et2TQt4CEKTBNIkLB+1PMiDVzKP+d3XEXmDEagHZtk/UzCwLnITM6G+xgFYd3l0Kvyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806812;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZYN+Oihrijo9JWzaSdPm6IywLhZTI5M9mtM7VKk3Ycc=;
	b=HewGokx/xvVWnW4CF7wcj1JTA8sTfPkR29aOaJKjR6A6VPOV50uJ8NGlReoUEgOLLaHv
	 t5cZiK8NDNYgJHTf9u5sgQEK+kBpZ7eDMD4aU8j2H5m5PvFbc62bQv6JWvhZ3A7ctsCu2
	 Zk2xVn95EQvQk0snfrxweEcpbkKIiXHYyekY1Q+tDt5xq86kzzyeUAF1ieiunjVOGoxsF
	 nzKJVqvxRp8gFHNMraaW1KPq8sfd7kPyyOJFJyLSiaUVWZBruyQKAAAnXCgitUnwa3EEm
	 oHAU4AwElIF7Ic/NSdfvC4z5T8XPV1oDeIBIJX+mJG6ly7Gtr92RJaarrky+ZxRJVYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bRXHQqZ7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E8NBCwB6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDF19606A33B
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDF19606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bRXHQqZ7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E8NBCwB6
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97a6Yr3273184
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 09:00:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZYN+Oihrijo9JWzaSdPm6IywLhZTI5M9mtM7VKk3Ycc=; b=bRXHQqZ7+/ZjYlC1
	dsXB6wTJy6jBrqSMlgojUhoYquHyQvrIrd7EMPwM6UG9kVkpZQGmRMgFMApLaxzn
	vEr83GadSm6KOYCEdgPBtkzB3cUql6EiZ5k1GSFqyYHub8bdKHdI9KudTuo3Zv4A
	4IcxWymsXKatKqF6KGpPYydCbjCZp99OxzI2hdNxNC2ONwk0tAEayrNAFywiAHu1
	nkXqK0faLcdI9hVLolU6Iul1D7gOMsYYaNIOYwCHy0il814fcydN/nVKnoCmh4n/
	29JYK/BHzw95t6g1l/4CftNcRUOXMp6KO3JgaXNts2x+xULGdAyegBGRVpCLkJsH
	GCGCbA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9a9p4b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:00:10 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f03aa5ff3bso10623405ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:00:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796806810; x=1797411610; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZYN+Oihrijo9JWzaSdPm6IywLhZTI5M9mtM7VKk3Ycc=;
        b=E8NBCwB6YV08cxYKTSwxknsrC6H1TmhT9DNAVuKgKXJp/7REcE7xO0oIo/7jlupXWA
         jkU281x8W1KK3gxoEF4ULUY0ozjf6FASGnHf/F5df8sAjeDXxWe68mpaQ+xtF9ebhx8V
         17ghgtlv8pHApnoGCRfKPkntLA9wCVnv8hvT2aIwtt5TCRnc2ZztG9Lbp9xu09UakzmE
         I7U3jIRK6YrUZaI69Ag3UyVa6RjT4n2YjdEO4E1QQ4loGjx4qXl797V71Q6HSCmZ7X31
         hSgrAQvJfrDkdK/oIvdNxb8lGGe8GdK8lh9wRpx70QDwilHB/uykiMSQRjrASzla4ds/
         UAtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806810; x=1797411610;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZYN+Oihrijo9JWzaSdPm6IywLhZTI5M9mtM7VKk3Ycc=;
        b=vzZASZDBx6796eh+RXcnCp/rQioJrl4b4/whbMjOx9bbAhRGw+rga6fv+Tvt6IiymM
         sCpkmdOuCEg6MABke7nOEzLGq4SlG4x7f4iI6258axO7YU/xNRRQkfy3NucJxk3T/Z7Q
         4J1o4UXTZJ4Xb8PoBli4jH+WeNG2h/XH+SUbRV20KVITdvEGDtlQeNpPHRTCX9EJ46+Y
         qyjU4NgDMdMFFCp2fZtwBJldRKxNS5opdGFPxXWxqmKxnF8fUPWwCg91n/pc/oMVP8WI
         V7mIUNzjuGNMwPD1fjb/rS+cbY/BmJ0HEBqTKmkH377q72VQ1PgUqZRfyVX0MHlIzXtx
         jQ8w==
X-Forwarded-Encrypted: i=1; AL+hErE3s/SNkauc7NNTJTU4+ffHuzUbYLhbkLJqYEuUCeg/wTeKpUbEQV/2RnUpLpOM5skEvvZT1pb/kS1nMXo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6K81YV1smB8M7k5LaDXTEs13c9sHe3y+8JK3HKeoe531BoBDg
	eU1bI09+gUFaEWb0WUEmP9cs/yahqojA9ekkiPvWqkP/kSkW8BKyirXlqhML39bT9OMYQY9hScw
	fNsz2jjTfSLxNfbvITS7v0yMhnOkKBiliLwQluHm6xpE4VuShdXI8iTAEBj7nPG+0vSD5Dx5PEX
	0=
X-Gm-Gg: AZFdTZewkn1aW52M17Bmn10KiK4QfGnc8LjYmLSuweXXWAntD9Kj8BF9BMv/PO98gO5
	18FSeW8M+NM4sMRX/vbawzNqirK9EPx7r8lIfXtzd+BaWvivTQk5CkGVdA5NnOuuT0ApkFwtpZk
	bvPcjMSO6yYu9eiKp1Q6PQGMzp41glNpSI+1F1mDhEhNssSVkfc4i7khMwd2yhC1Sa5+8kjHtaj
	j0KhQwjktACDuz/L64YVqVqX2dbvcNQkZ6osI06tOENVGfWxN2GALH6hT+X1m/b+pvCzuw1h8qO
	169OmNwtmhr8cMNLVvKVswtlwJHN3iX3LIkK49uQqXYOzqgFToy180FW+PBtX4JjjNJdOegRezO
	ln08PN8j5mgArzkj2CPVBBu8G8OdMEw24bmeaNfj3zRIiCBIYiOGIVqXSxrISwPlWvuwGe54n5X
	sI
X-Received: by 2002:a17:903:19eb:b0:2f1:3a0e:e66a with SMTP id d9443c01a7336-2f42c5895b9mr20400485ad.61.1796806809481;
        Wed, 09 Dec 2026 01:00:09 -0800 (PST)
X-Received: by 2002:a17:903:19eb:b0:2f1:3a0e:e66a with SMTP id d9443c01a7336-2f42c5895b9mr20399965ad.61.1796806808936;
        Wed, 09 Dec 2026 01:00:08 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5932sm11963775ad.12.2026.12.09.01.00.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:00:08 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 14:29:25 +0530
Subject: [PATCH v7 02/11] phy: qualcomm: qmp-combo: Update DP PHY common
 init tables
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
Message-Id: <20261209-glymur-phy-v3-v7-2-f4fbde8755a0@oss.qualcomm.com>
References: <20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com>
In-Reply-To: <20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Bjorn Andersson <quic_bjorande@quicinc.com>,
        Johan Hovold <johan+linaro@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Jeff Roach <jeff.roach0@gmail.com>, Luke Macken <luke@phorex.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796806790; l=5025;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=xYzEP7lrDkhKkySH+TmZBEI3lqMEMtKjXKsXYFc9al8=;
 b=9f/D1YXtXHq72ZvnKnddXLbEyen5OptYKzTn0v9NXS/WFE+q+r48pnCuAM9nEtCCDsIfl4HIq
 2+TMu5N1sEkDe5aFuruUsNwYH+I0Pe+9pJUEhWWua3ZTJSpRcgloSU+
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b19189a cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=gdyAoERjSoe6FnXwYpwA:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-ORIG-GUID: 2PEKP6SSBXQEOkd7sqPXPS_pulCQU4BP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX3rjfwr+6KFdI
 CkCzTnTPxZywi81ybfQqunUQu0rwL3waJJ2zJWh3rjIQ5fvdmx5hRkgjAxcsh912WqOuw88WXsM
 S3n/j6f1kPQe9jg/p86Sc1+G/KFMIpqPHWD0bOj6JQRqZ3ijqJcm4MPC6YQ6e3ntMzYYXHHnjf7
 Ajg9Npvy02XHzwjA05wDYGNqlNldtOGR4+ccbqLdpG9cBaLJDDPB8oPzdSS8ST7WMyebtk4prIn
 JKfDUHUEXkXZlTbT/r/S+UZl/rpNkboLGoxpfNimno+fBwKhptOvLjKUsqsOvhpGlfC/R4jmeGw
 EvNgXtmwQpvgxV/NbapaQNeSCmatUEQ51RagKKuLmWqrcqH+w2WFC5+bxz04fUfa6iR4WevJsQV
 3NsAuv/3Rtp/M1h1aUghLYLI/c/nWB0V5AwrgAw2AdKM5a7bn8tKRTvgYznPGzTDtpetoKYONTv
 CQKAxlgkBw7yPSxAszQ==
X-Proofpoint-GUID: 2PEKP6SSBXQEOkd7sqPXPS_pulCQU4BP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX0fCWEQja74Dk
 Pet0FcKv/11gs399NJi45d71jvFNZrjjHpqtXkCVlSov3KtN+otnc6++F0xzU8R749OZcIY8zLf
 jYAs+J6xYwMe9Rss9Tj+Gwe6KA1ycac=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090032

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

Update common DP PHY serdes and TX initialization tables with
corrected PLL control values (MODE0 instead of MODE1), updated
SSC step size, reset control, and various TX lane configuration
parameters including emphasis levels and driver enable settings.

Fixes: d10736db98d25 ("phy: qualcomm: qmp-combo: Add DP offsets and settings for Glymur platforms")
Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Acked-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 80a909fcef8e..e531d3dbf3a6 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -1504,10 +1504,10 @@ static const struct qmp_phy_init_tbl qmp_v6_n4_dp_serdes_tbl[] = {
 };
 
 static const struct qmp_phy_init_tbl qmp_v8_dp_serdes_tbl[] = {
-	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SSC_STEP_SIZE2_MODE0, 0x00),
+	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SSC_STEP_SIZE2_MODE0, 0x02),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CP_CTRL_MODE0, 0x06),
-	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_PLL_RCTRL_MODE1, 0x10),
-	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_PLL_CCTRL_MODE1, 0x01),
+	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_PLL_RCTRL_MODE0, 0x16),
+	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_PLL_CCTRL_MODE0, 0x36),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CORECLK_DIV_MODE0, 0x0a),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_DIV_FRAC_START1_MODE0, 0x00),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_INTEGLOOP_GAIN0_MODE0, 0x3f),
@@ -1522,12 +1522,13 @@ static const struct qmp_phy_init_tbl qmp_v8_dp_serdes_tbl[] = {
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SYSCLK_BUF_ENABLE, 0x06),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_PLL_IVCO, 0x07),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SYSCLK_EN_SEL, 0x3b),
+	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_RESETSM_CNTRL, 0x20),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_LOCK_CMP_EN, 0x00),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_VCO_TUNE_CTRL, 0x00),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_VCO_TUNE_MAP, 0x00),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CLK_SELECT, 0x30),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CORE_CLK_EN, 0x00),
-	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CMN_CONFIG_1, 0x56),
+	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CMN_CONFIG_1, 0x16),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SVS_MODE_CLK_SEL, 0x15),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CMN_MODE_CONTD1, 0x24),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_DCC_CAL_1, 0x40),
@@ -1563,26 +1564,26 @@ static const struct qmp_phy_init_tbl qmp_v6_n4_dp_tx_tbl[] = {
 };
 
 static const struct qmp_phy_init_tbl qmp_v8_n3p_dp_tx_tbl[] = {
-	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TRANSMITTER_EN_CTRL, 0x3f),
+	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TRANSMITTER_EN_CTRL, 0x1a),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_VMODE_CTRL1, 0x40),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_ANA_INTERFACE_SELECT1, 0x07),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_ANA_INTERFACE_SELECT2, 0x18),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_PCS_INTERFACE_SELECT1, 0x50),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_LANE_MODE_1, 0x0d),
-	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_CLKBUF_ENABLE, 0x07),
-	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_RESET_TSYNC_EN_CTRL, 0x0a),
+	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_CLKBUF_ENABLE, 0x87),
+	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_RESET_TSYNC_EN_CTRL, 0x0f),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX_LVL_UPDATE_CTRL, 0x0f),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TRAN_DRVR_EMP_EN, 0x5f),
-	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX0_EMP_POST1_LVL, 0x20),
-	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX1_EMP_POST1_LVL, 0x20),
+	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX0_EMP_POST1_LVL, 0x2b),
+	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX1_EMP_POST1_LVL, 0x2b),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX0_PRE1_EMPH, 0x20),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX1_PRE1_EMPH, 0x20),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX0_DRV_LVL, 0x00),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX1_DRV_LVL, 0x00),
-	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_HIGHZ_DRVR_EN, 0x30),
+	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_HIGHZ_DRVR_EN, 0x3f),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_LANE_MODE_2, 0x50),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_LANE_MODE_3, 0x51),
-	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX_DCC_ANA_CTRL2, 0x00),
+	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX_DCC_ANA_CTRL2, 0x0c),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX0_RESTRIM_CAL_CTRL, 0x20),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX1_RESTRIM_CAL_CTRL, 0x02),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX0_RESTRIM_POST_CAL_OFFSET, 0x10),

-- 
2.34.1

