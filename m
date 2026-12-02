Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205700;
	b=EfLHFKAH0rR5Eh8Z9t/FL+aS6cczNO9TDvIim63NDbhGrKihxpYBdcdSD4i0JDbVburP
	 FSvI+i3+hropVKJsqimupsLSjJ3FNO67wfLL6uKT2TV6Rb1zBL6w5+TS9QfSUQPFQltJe
	 5VtCG90EA/b66Um56enHEGiAESe7WaY7x2W9V9Keh3Weu7TWAly8p5NMuCLUUy5ncdQwF
	 I2jo69gcW+ScscFyrMDB+C9KV9E63GrBhFafkLPHqj2DfRTbjtQLPObYf6RlqVLsjA6F6
	 2H4CiQd6WzXZNQCyy8RYPri5VpvUOJ1FKFsMFp+G4WDHKytul3+s8sd/yfHbu9rwxsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205700;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MU//zUM12XpCsLaRJK709q/aBsROCJ7t6j67cXTE4+8=;
	b=As5FrwM3Ne0zob60gG6pa+GonFFN71+kBeJpvg2IObnQYdAuKNQbQHWkqmk7HqIKYThm
	 M8Ib0J9HNPqyEDzMQHvHEJfEJMuqRkH0OUCkhP92q3G8vB6KUzsZ/9mxVmjLPW/3wvcE+
	 /uO73cWsr/EZ4LnL8drMChv7GBUfXiGbAzBTylgJogBHN01PiDPKcC9PUehKuds0MeLA3
	 zUgkDZ9YpwZCX1kRZwb+/7MU8dCKlAPbtpt/zaVv0e3a6JxpsX9sp9yMDNCHcnFvUhYtz
	 8poXtXyof9aNMKl6C4Unj+BdQ5xJDl+5nOQLb09/NAljPbkRSvUKqr6p80z1Au4W9xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mPk7wzl8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XhcnCFJy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39B47606A32A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:01:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39B47606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mPk7wzl8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XhcnCFJy
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26qCfQ1566405
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 10:01:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MU//zUM12XpCsLaRJK709q/aBsROCJ7t6j67cXTE4+8=; b=mPk7wzl8lVL9iQbc
	xZs3Ud2/j15jAKpe3kanE0gIVqxCn4UskilsODVVyScm49n64Y4xl7ftFI41lMKp
	R8B4cd+4apMKpVZSEl1ktByJnH3Zc33bqVphfPuc1AC1wMIZheGHr6FFy0VWyBWn
	tyoasu4uymHD0mCYtoPgzPEYQDepO4D0CKCshRlBeSwr4Pb9nzfaYhlxTjO3xayt
	ZNMFrL2X4R9e3iHA69XAp0jhTJ6QleKfQH6o53Rmsnk3wprgwBjjmw7jeYm7B30F
	CgTeQf8ATdgKadBayMVICHP9sMX93gdzCrNb/SZeZrg4s+4ldK8GqfB9KFEuI+2d
	V0qJKQ==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m8ax8u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:01:38 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-97e8be2221eso1891307241.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:01:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205698; x=1796810498; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MU//zUM12XpCsLaRJK709q/aBsROCJ7t6j67cXTE4+8=;
        b=XhcnCFJyv5Tac3LIUIVvzNagUZYCNQa0Eb7Vc6rK43tMW8slblQTnG6+mhlhDLhMtA
         gMd/S4EtKEUc1RFRXSfc7FDOp1thOLDqs/fvvqFJYsQSWctwHeUZbLkNecUdl6iFilPI
         ScxN2jWT9LWLYwVi+ipVfK5uuQc4jgxZAqhHfUVN/kdGQ0Z6boV29uneDNHNvr5t5mqk
         tyPY6L91t4HYj8+Bap11SX28/88Irwibs5Zddcb3B6vP20FCY3Hm6UNqKgluRpKvSRNf
         OBTuGwKy6fdEA5MHJq7nSCSflYJ2pu/PXRhe82U48Jg8Ip0vGrR4qvHqIqcaoAjdd2eV
         Uncg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205698; x=1796810498;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MU//zUM12XpCsLaRJK709q/aBsROCJ7t6j67cXTE4+8=;
        b=htBvmoqlivSprwl7ZEfGy7vGITNot7GeSEnDmJrNFUcTx2vTN9TBs8LT5hD0Vu6F+P
         Q5tZYcTlUCT+10HDXMaGn5pOGAytozIVVBynWv5G3Pzf/Z950nikfaHsrC6zr07iIXlh
         7ZmYOSpU1Nle3+fwptFnkmtt/tve0lScI8D+ZZTbW/X6nhpLXbIk08qBiL45MoQu1Cv5
         uT+2WCKjGl2dPDAXMXpYdH9tOtT8ErlqRr6cwuv8wXMrVsPOFWbp+4BsNycW1j7iT5JT
         t2sR33EOo5VnSx3OJx3GuRNC4YPU5uXWXaqKAAYU8UijyXtYNdKtV4wBlLmJ6Blld+uu
         Uo4w==
X-Forwarded-Encrypted: i=1; AL+hErHPND1ixEFxqFU710tMEHLLA7pVvCMYqMvPHW7QAAlyJmMLXTUWqnCAraYpoCPoUJbZeU4QTSZWj5KE274=@vger.kernel.org
X-Gm-Message-State: APuU4Z/MIex7pjViXZynf6qT+N9u441L6E2xgad9zhaNO7DXvTuESGKG
	VxIZCdLzgWbd3g+VFvSuFCl5P2VZMjlHRJosQGVkvS06GFyWcfZq4319w0ao2he5kQT2LYjjXE6
	vgH8KiSp3ZjHWGgfyOwNfrPRwkqwL9d1N63O+ku02Ucq986wqo7HwYYUjseGm3LgrFZ0=
X-Gm-Gg: AZFdTZfHt9DX72kebwfwKl7Tv1VAS5GUg+vp9O1sCKn2kzXff7LPP+bF0VK2CqFHEUa
	L3uyVWGClJ/az4/cDb6cQUU0icTJQWUP3frxtDIqEMxI3wdIiWQLG3No64wiMjLWKoQkpl6ghv2
	93zxd+z5mZX7MYQuVHZS3HpbR3MDEeTA08Uz9/jPnT77w2VCjUVlUB3M6iUGpBRsqVOkWG7q3P1
	b7K0FmN4CbL/52RKOsbpUeu7B8Eh8EgPOIcurpZx81/2ldnWmCjRIsgJ/Z/PCaoSUuCnu+/RaBa
	jKyMhDeedA1ICHy31fuxZ0Hwr7RZKzklUgEPx7Qf757mHwfkKELsOJsJbMBadWsWRsKM4DDbLHY
	CsBd2E4w6wDmPtqV9DdM9ITUCRMXYDKJduZp1pVrIpXHB+RfvmFdYMLhMmcPRaWjI5PeD/l1XB5
	NG+CNLu/6WOkOdraU0uBIgGQum8QOZdKRyLmFBxyP59g==
X-Received: by 2002:a05:6102:6f05:b0:7a7:1db6:c769 with SMTP id ada2fe7eead31-7d7395cc1a7mr19574818137.22.1796205697945;
        Wed, 02 Dec 2026 02:01:37 -0800 (PST)
X-Received: by 2002:a05:6102:6f05:b0:7a7:1db6:c769 with SMTP id ada2fe7eead31-7d7395cc1a7mr19574769137.22.1796205697378;
        Wed, 02 Dec 2026 02:01:37 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.01.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:01:36 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:44 +0800
Subject: [PATCH v8 12/23] media: qcom: camss: Add Eliza compatible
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
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-12-a07210023c55@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=8352;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=/NdQ7X7Ii6feJQtAAcw9FIMGo6nOr1z03obXoWr/hHo=;
 b=QQ6ShbTSWbWI7zxh2y5JjUJQEtIY+OfFJYdCbAaWWEUTsnz942aXAyGbd4zGKMo6ELSCqu4C3
 UuCYC68lOmuDnnY2GhVmIPjMxzrjXTdxJPSwAFg+ovn7fguEzFdNakQ
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXzMjvl8D6XW4N
 45tAAltVHJcBkL+c4d5Sj63X972qPtO7x+P2xJmdZiMyg5U8kiQqIXDg1Vy3FO9B76FctVokLPn
 nTvvEbWRoMtcW49UWLlmHZ2qZ3mP8jc=
X-Authority-Analysis: v=2.4 cv=P6CvFSAu c=1 sm=1 tr=0 ts=6b0fec82 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=CMqixMJTW82Dl3Y2v78A:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-ORIG-GUID: eiBmBycJlPqn6a-qBkSIhc002nRtVz2F
X-Proofpoint-GUID: eiBmBycJlPqn6a-qBkSIhc002nRtVz2F
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXzdRUR97vswlU
 K+TfWYBB47LqAsGYU7HEH7d2O43KyrASNZME6UWSqPjL6oHviz7V/SCZK+zvjcjsMkiJct3epcs
 OwHJ3XZcDid0gXbomLCnOj88Ozm884ABfOCBPAf7WQuVLk4vZPgfPgSqnzfPtVwpOm3ITfw7nAn
 LqpZRCZKrqAM/KH4cf38ZvXhIWYEygy/DP76wyAK+u0Mf3WYQd/tw9VWpH+Z39ZF7awDlIEu11U
 NT5p/Eyi4Kk3CB8hE7ZGKGSWojgTwSA8bIuNU0QiMIok1TpxwYObJpxryude3XqWmrR/KCo+ubU
 N0Ay93n0jkjrHJGNTTqMMeg4QFC01X2OPv5rWPJ8Bp/b4bqPlv9KluGb+YOhZbPo9fs88hBoqkA
 5I7E+qxhiq2xi1nrmqt1/3FukxGYmRazf4ubMPzWyVHtkqI4h3P2WhQXaBCCJbpia8F/IfHSWg/
 oSJAiLZwipXyB42r++g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020039

Add CAMSS_ELIZA enum, Eliza compatible and Eliza CAMSS driver private
data. Eliza has 3 CSID + 1 CSID Lite, 3 VFE + 1 VFE Lite and 2 TPG
instances. CSIPHY resources are not listed because the PHYs are probed
standalone.

Eliza's CSID 970 and VFE 970 are register compatible with the SM8750
CSID 980 and VFE 980, so reuse the CSID 980 and VFE 980 hardware ops,
and the SM8750 interconnect and TPG resources. The differences are:

- the VFE RDI write master client IDs start at 20 instead of 23;
- the CSID, VFE and CAMNOC clock rates follow the Eliza camera clock
  controller frequency plan, so add Eliza specific CSID and VFE
  resource tables.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-vfe-980.c |   8 +-
 drivers/media/platform/qcom/camss/camss-vfe.c     |   1 +
 drivers/media/platform/qcom/camss/camss.c         | 167 ++++++++++++++++++++++
 drivers/media/platform/qcom/camss/camss.h         |   1 +
 4 files changed, 176 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/camss/camss-vfe-980.c b/drivers/media/platform/qcom/camss/camss-vfe-980.c
index 47f6c18190acfbf3c6ab49186fc73fde6a0ac799..a490e1f18f45a03f436e66fb6d5918dacafb3191 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe-980.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe-980.c
@@ -83,8 +83,14 @@
  * RDI3			3
  * GAMMA		4
  * STATES_BE		5
+ *
+ * On Eliza (VFE 970) the RDI write master client IDs start at 20.
  */
-#define RDI_WM(n) ((vfe_is_lite(vfe) ? 0x0 : 0x17) + (n))
+#define IS_VFE_970(vfe)	((vfe)->camss->res->version == CAMSS_ELIZA)
+
+#define RDI_WM_970(n)	((vfe_is_lite(vfe) ? 0x0 : 0x14) + (n))
+#define RDI_WM_980(n)	((vfe_is_lite(vfe) ? 0x0 : 0x17) + (n))
+#define RDI_WM(n)	(IS_VFE_970(vfe) ? RDI_WM_970(n) : RDI_WM_980(n))
 
 static void vfe_wm_start(struct vfe_device *vfe, u8 wm, struct vfe_line *line)
 {
diff --git a/drivers/media/platform/qcom/camss/camss-vfe.c b/drivers/media/platform/qcom/camss/camss-vfe.c
index 0a199f75134998ebd7fc051644fac422c603fc79..ac7ab0e534e2086cd08fdfb020e0d12fbdb90b83 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe.c
@@ -2049,6 +2049,7 @@ static int vfe_bpl_align_rdi(struct vfe_device *vfe)
 	case CAMSS_8650:
 	case CAMSS_8750:
 	case CAMSS_8775P:
+	case CAMSS_ELIZA:
 	case CAMSS_KAANAPALI:
 	case CAMSS_X1E80100:
 	case CAMSS_X1P42100:
diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
index 92793863fac09cb6b402da4b5aaa7fe7062ec439..da7898ddc4b987c80b17b8c439d61b8b4a4ad2cd 100644
--- a/drivers/media/platform/qcom/camss/camss.c
+++ b/drivers/media/platform/qcom/camss/camss.c
@@ -4731,6 +4731,157 @@ static const struct resources_icc icc_res_sm8750[] = {
 	},
 };
 
+static const struct camss_subdev_resources csid_res_eliza[] = {
+	/* CSID0 */
+	{
+		.clock = { "csid", "csiphy_rx" },
+		.clock_rate = { { 400000000, 480000000 },
+				{ 400000000, 480000000 } },
+		.reg = { "csid0" },
+		.interrupt = { "csid0" },
+		.csid = {
+			.id = 0,
+			.parent_dev_ops = &vfe_parent_dev_ops,
+			.hw_ops = &csid_ops_980,
+			.formats = &csid_formats_gen2
+		}
+	},
+	/* CSID1 */
+	{
+		.clock = { "csid", "csiphy_rx" },
+		.clock_rate = { { 400000000, 480000000 },
+				{ 400000000, 480000000 } },
+		.reg = { "csid1" },
+		.interrupt = { "csid1" },
+		.csid = {
+			.id = 1,
+			.parent_dev_ops = &vfe_parent_dev_ops,
+			.hw_ops = &csid_ops_980,
+			.formats = &csid_formats_gen2
+		}
+	},
+	/* CSID2 */
+	{
+		.clock = { "csid", "csiphy_rx" },
+		.clock_rate = { { 400000000, 480000000 },
+				{ 400000000, 480000000 } },
+		.reg = { "csid2" },
+		.interrupt = { "csid2" },
+		.csid = {
+			.id = 2,
+			.parent_dev_ops = &vfe_parent_dev_ops,
+			.hw_ops = &csid_ops_980,
+			.formats = &csid_formats_gen2
+		}
+	},
+	/* CSID_LITE0 */
+	{
+		.clock = { "vfe_lite_csid", "vfe_lite_cphy_rx" },
+		.clock_rate = { { 400000000, 480000000 },
+				{ 400000000, 480000000 } },
+		.reg = { "csid_lite0" },
+		.interrupt = { "csid_lite0" },
+		.csid = {
+			.id = 3,
+			.is_lite = true,
+			.parent_dev_ops = &vfe_parent_dev_ops,
+			.hw_ops = &csid_ops_980,
+			.formats = &csid_formats_gen2
+		}
+	}
+};
+
+static const struct camss_subdev_resources vfe_res_eliza[] = {
+	/* VFE0 - TFE Full */
+	{
+		.clock = { "vfe0_fast_ahb", "vfe0",
+			   "cpas_vfe0", "cpas_vfe1", "cpas_vfe2",
+			   "camnoc_rt_axi", "qdss_debug_xo" },
+		.clock_rate = { { 0 },
+				{ 445000000, 567000000, 644000000, 785000000 },
+				{ 0 },
+				{ 0 },
+				{ 0 },
+				{ 300000000, 400000000 },
+				{ 0 } },
+		.reg = { "vfe0" },
+		.interrupt = { "vfe0" },
+		.vfe = {
+			.line_num = 3,
+			.has_pd = true,
+			.pd_name = "ife0",
+			.hw_ops = &vfe_ops_980,
+			.formats_rdi = &vfe_formats_rdi_845,
+			.formats_pix = &vfe_formats_pix_845
+		}
+	},
+	/* VFE1 - TFE Full */
+	{
+		.clock = { "vfe1_fast_ahb", "vfe1",
+			   "cpas_vfe0", "cpas_vfe1", "cpas_vfe2",
+			   "camnoc_rt_axi", "qdss_debug_xo" },
+		.clock_rate = { { 0 },
+				{ 445000000, 567000000, 644000000, 785000000 },
+				{ 0 },
+				{ 0 },
+				{ 0 },
+				{ 300000000, 400000000 },
+				{ 0 } },
+		.reg = { "vfe1" },
+		.interrupt = { "vfe1" },
+		.vfe = {
+			.line_num = 3,
+			.has_pd = true,
+			.pd_name = "ife1",
+			.hw_ops = &vfe_ops_980,
+			.formats_rdi = &vfe_formats_rdi_845,
+			.formats_pix = &vfe_formats_pix_845
+		}
+	},
+	/* VFE2 - TFE Full */
+	{
+		.clock = { "vfe2_fast_ahb", "vfe2",
+			   "cpas_vfe0", "cpas_vfe1", "cpas_vfe2",
+			   "camnoc_rt_axi", "qdss_debug_xo" },
+		.clock_rate = { { 0 },
+				{ 445000000, 567000000, 644000000, 785000000 },
+				{ 0 },
+				{ 0 },
+				{ 0 },
+				{ 300000000, 400000000 },
+				{ 0 } },
+		.reg = { "vfe2" },
+		.interrupt = { "vfe2" },
+		.vfe = {
+			.line_num = 3,
+			.has_pd = true,
+			.pd_name = "ife2",
+			.hw_ops = &vfe_ops_980,
+			.formats_rdi = &vfe_formats_rdi_845,
+			.formats_pix = &vfe_formats_pix_845
+		}
+	},
+	/* VFE3 - IFE Lite */
+	{
+		.clock = { "vfe_lite_ahb", "vfe_lite", "cpas_vfe_lite",
+			   "camnoc_rt_axi", "qdss_debug_xo" },
+		.clock_rate = { { 0 },
+				{ 400000000, 480000000 },
+				{ 0 },
+				{ 300000000, 400000000 },
+				{ 0 } },
+		.reg = { "vfe_lite0" },
+		.interrupt = { "vfe_lite0" },
+		.vfe = {
+			.line_num = 3,
+			.is_lite = true,
+			.hw_ops = &vfe_ops_980,
+			.formats_rdi = &vfe_formats_rdi_845,
+			.formats_pix = &vfe_formats_pix_845
+		}
+	}
+};
+
 static const struct camss_subdev_resources csiphy_res_x1e80100[] = {
 	/* CSIPHY0 */
 	{
@@ -6369,6 +6520,21 @@ static void camss_remove(struct platform_device *pdev)
 	camss_genpd_cleanup(camss);
 }
 
+static const struct camss_resources eliza_resources = {
+	.version = CAMSS_ELIZA,
+	.pd_name = "top",
+	.pm_clks = { "cpas_fast_ahb", "cpas_ahb", "gcc_axi_hf" },
+	.csid_res = csid_res_eliza,
+	.vfe_res = vfe_res_eliza,
+	.icc_res = icc_res_sm8750,
+	.tpg_res = tpg_res_8775p,
+	.icc_path_num = ARRAY_SIZE(icc_res_sm8750),
+	.csiphy_num = 4,
+	.tpg_num = 2,
+	.csid_num = ARRAY_SIZE(csid_res_eliza),
+	.vfe_num = ARRAY_SIZE(vfe_res_eliza),
+};
+
 static const struct camss_resources kaanapali_resources = {
 	.version = CAMSS_KAANAPALI,
 	.pd_name = "top",
@@ -6653,6 +6819,7 @@ static const struct camss_resources x1p42100_resources = {
 };
 
 static const struct of_device_id camss_dt_match[] = {
+	{ .compatible = "qcom,eliza-camss", .data = &eliza_resources },
 	{ .compatible = "qcom,kaanapali-camss", .data = &kaanapali_resources },
 	{ .compatible = "qcom,msm8916-camss", .data = &msm8916_resources },
 	{ .compatible = "qcom,msm8939-camss", .data = &msm8939_resources },
diff --git a/drivers/media/platform/qcom/camss/camss.h b/drivers/media/platform/qcom/camss/camss.h
index 18ff09834f57092d9fa7498aaa16ae154ae99e94..f6f613274ba5b1b6647896eba32ea5442f4cecc7 100644
--- a/drivers/media/platform/qcom/camss/camss.h
+++ b/drivers/media/platform/qcom/camss/camss.h
@@ -98,6 +98,7 @@ enum camss_version {
 	CAMSS_8650,
 	CAMSS_8750,
 	CAMSS_8775P,
+	CAMSS_ELIZA,
 	CAMSS_KAANAPALI,
 	CAMSS_X1E80100,
 	CAMSS_X1P42100,

-- 
2.34.1

