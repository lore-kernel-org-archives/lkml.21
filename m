Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816674;
	b=fb1rrSMVpdeHkvuDruqypZ5pafY1pu7gSXNkBY9o6EVsl4Bm6WcRUCfSPgytXzZRfu6S
	 3yUisJZ7KuPAE5peLQb8ZTH4XXu9gzryCf4s41Xg1hq6Zw9Db1IYNiYLmm/iaeuYzWnae
	 1OTpBkapJl0UQx4z5UjCiYv/bLFNMIHG5PDBrqvAGZvvyhvXuG8GXfwm0EFK834cIEDOG
	 Kj8cEjPFaZXMuduIHbAXJC4hLg88eBDGbvHgzhBcjqYoEsUICEFkRGosetg5lCNVAytPF
	 +oYngQpBpgfU5cLFx71bgEfy+9uI4OK2qwT6QQphZq7Fn9A241x0IZSOjus3Dt78Fhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816674;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mP7ieJ9GRMLJZeVwJaNTyBlqnkyZ/iCS8s52fufzs0o=;
	b=Jing+e1aEKpynYPu3He5JYcQQB2kKRYB+RNtqbkmAtMLTMaKgW8RaE2ztqZEUVq+mZR1
	 VMGx4SF0MdcOCv90FpyWZan4x212hIt9i6pstvn6FKyHMBq3PrOZVC6+dZdSRf7DVlGGc
	 77psmKVRt2tEOb7Gwv82JHSHg1rGqJIX3MW4Zn1Fp4igVqH2zkJcBhQbqYO+qUPiAJgUR
	 5YWMEWsqDT/NcEDewlrZ/J1nhr3EWoJu6qwNWNho9wBMKFfEl+HHil23tjvJ3fJNETx3x
	 CuFKSntbyqQwRZ6NBaAMfIIlYyUvb/K8u0Rm0ibvfy05TQ0Zy6l16LGRszlwle1hSUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eCH6FGxa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N+6LjdVM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAA4E606A33A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:44:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAA4E606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eCH6FGxa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N+6LjdVM
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASkPI2234390
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 11:44:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mP7ieJ9GRMLJZeVwJaNTyBlqnkyZ/iCS8s52fufzs0o=; b=eCH6FGxaHCRzALMG
	1kkd8E3Ff5vFFNbymjsiG1vHulwObd17eDKTvc2Vf8dzvHmyGDXtHmv22IwWGrj6
	oWjhkmfkLw3AJK5MIfR+fuK4dWk8/y1kS4VkP7905rBw/3epHjhRKucOpGeVoMhu
	5mwinCwWpoPVMoG5NsLDwdQ83aXpa3coWn5cOSd2UL/1kYNHv21m+ljVPBE/L4xz
	uoW+A9yHrTm/5PwRnZYk//jj/hmAGgLQXD18kC+xTf6NucB7IHbqwldxnMuEcc7z
	eDComi86jAtH2WA3YpMlnJSCixp7OZEEetn0AY8V+fWgSqQk5gdwcCoGNhR7Db5R
	V8p7rw==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtcj19j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:44:32 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99077a0be0bso110479241.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 03:44:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796816672; x=1797421472; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mP7ieJ9GRMLJZeVwJaNTyBlqnkyZ/iCS8s52fufzs0o=;
        b=N+6LjdVMpOenliwVfreE7rae0zFlxe4h4z2oOgy//M3WR70Nma84jpZSZbo7ej2o5t
         rOsk/xBMwqMdCtLxnBbW987BITy7kLRVl5KW1p4OGYc7InMNDo024CG6MjkAqT/Kbo3r
         tygRRhDlMe4yI6o5RBdX8FrNWa6hnSoCTprFdsA6dNoz69QmlMXsDRiTOCEvMd4jo5id
         qTNzThY4IOjrREUWWR77pAirg4ZAXNXh1owgTYZuqnCHKaSKBrzpqPCOXZ7JrEp7rIWW
         B93zGDPPkchx+M5cAYtyDJ4kZGgsQlrtJ1ISH1Yal6RJIYGLelMlDU88iOqDxMsfvxdx
         c/2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816672; x=1797421472;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mP7ieJ9GRMLJZeVwJaNTyBlqnkyZ/iCS8s52fufzs0o=;
        b=wdsHbxwXaH6oCSrR27OIoPOY69RXQpENabrHs23cnD5XwbUF8qH1stEbqbTMA3pxm8
         2/Lc/J/vzXz0PAlYgfxGMSM+0YcOtzzI7kcvcuU96B8klZWv6Hd/1kvjDq48m6LhGUA7
         dwUMZ6/6weaHJWQ8NkW9+dC47tecZktdi77jWYCub1dgApQb1vfTV1ZSThWbzV62vptj
         Eg1y7QhrJi/Msl5lmcg9YTPf90jgBW4JIjsS6X0rlUgEkPQO6QyBp8g9tavQ/yfoW/d4
         EBpQtlBUzFnvN8Bi82vn0OZJtKnLNqlgQ+WDQH1QTH1xtQDuXeVGHASBtzVyspySxqtg
         dsAQ==
X-Forwarded-Encrypted: i=1; AL+hErHlo0KgRbt54CrHabaq0J8T9geJbo6hu/Zbva3UtxDROweg/EqSD9b7Z9w5xQunVr2ZZV2DJGiWPSxMZBo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGucCMIA9/8zHBY4nB/RouIi4iHupnmy5QRbs6wrvNnVcRtvAfS
	XwjjGBm3E654/SkLvT6VAR0yFheMn2PsPvrvbV1Ejziu9xtD0Zuv0X42v3Hsp+kEKy0LeuLhNIV
	MPUTykc13RH0CSxP6JMQpOQTGiEQcZfA/y6DdQ4ulPp51eTWVKjYIvHQv0PVjtL6BGKs=
X-Gm-Gg: AZFdTZfv3Z8Rtq80R7rFC62NgjNRw6AVb2MFeUHARE60X733UVc8zFipk895KC5ahs4
	TN1Mdfvs+RWir0kcXPZED8wDzJxOYiZRnLm43bbAFMLXM+54yq6D2KcSNgJf/X/0o5Fm2rYl/jN
	JMX34vL/XP6MJ4TLsa+k+B4Zk0Mso5k0GDTdTYIi3Okl2CsTJ2UgGNruZ5+BkXd8j0NPYlSQeu8
	4DWqYVtOzeajg9s+cJoB7s4Z7ESwqYDpQKDCTMQCt+AChGdxC4yn2brSf2j9r9xzR9tGflANeQ4
	MGpovG/PAcOLAY4+D+iQMUVbL+f2bB6nAunbdEdacZBmLhafdF0OjC7YP85h5hRdu9cXkbjZSd/
	zZMCL4KYGijut/JYvRiAJCtsSXgQuoKHajq/F9rvgK8kIhO+dCOsw5IM=
X-Received: by 2002:a05:6102:a255:b0:7c3:3890:6076 with SMTP id ada2fe7eead31-7db48f3ae91mr591937137.6.1796816672099;
        Wed, 09 Dec 2026 03:44:32 -0800 (PST)
X-Received: by 2002:a05:6102:a255:b0:7c3:3890:6076 with SMTP id ada2fe7eead31-7db48f3ae91mr591924137.6.1796816671382;
        Wed, 09 Dec 2026 03:44:31 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa84fsm5721920f8f.45.2026.12.09.03.44.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:44:30 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 13:44:20 +0200
Subject: [PATCH 1/3] phy: qcom: qmp-combo: Keep the PHY mode when changing
 the orientation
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
Message-Id: <20261209-phy-qcom-qmp-combo-orientation-mode-with-dp-v1-1-b2df06ac46f1@oss.qualcomm.com>
References: <20261209-phy-qcom-qmp-combo-orientation-mode-with-dp-v1-0-b2df06ac46f1@oss.qualcomm.com>
In-Reply-To: <20261209-phy-qcom-qmp-combo-orientation-mode-with-dp-v1-0-b2df06ac46f1@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Johan Hovold <johan+linaro@kernel.org>,
        Bjorn Andersson <quic_bjorande@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2486;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=hLeHApcqKuc0qSYcOD5fCH21bZ8qgR9QcfR6DVLcxjc=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGT8Y0/UAWxCEaGUQ8D/lt925/q0ipeUv9qGZT
 u1JaVwO+myJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxk/GAAKCRAbX0TJAJUV
 Vv2ID/9HQHmP8F1MeS+2aXQHINpRwQJct6Ij1YyZsm0XrgkpSE9Yg6D3Rgpwoo3VtwnDDFX8u82
 MZREQjyNz8SSSwha2h7LaY36nAqGvTZA5eVN/m7RYgTq9f/R0btTSN0NQ6zOJRChD8bM5XpSmpO
 m8lth4VbcaUduELbx/BPqb7GotFFZC1bdwsoLhskpOix8n0DH/XCQ9d/Qx1VrcCBX3sBnNUrJ3M
 y78IKxcVKKs9/78dvpWb2BCSMUuUkn6+qSjIWh1rfXI3jreG3YGX7IXPfltRX+jI8u0sX2ZSrCh
 TTly50/IB8oCQsgtlydMQzUivSNUWX3rz7UT623+mHv/XMgGl+WRZEArGZSRpYordJlenKsxf+0
 s8nnCV7gMt2YwX6oh5T2pRignBtHO/nHy3BQCmPUeaR8nGsknVwOWu2GQu+IJ7HNCUVbEfF3GBR
 cPyOvyXjaw4SCOw4MyEAv00uVYS4hTtlBclPPe+oVgxi/cyY9tpty7z6pOzLE9Gw3Mn8cDYBFfE
 GARVrGTLY67mRUXJzix6IwcXAS4N3bhE1UlHsSGAXYoU5daLxwNHaCTc4OLqKBnYPNXvsQ6okY0
 o4kxYClXHzuuSc74yn2Kst/FAcZOzwd8WrPOgC+/c4UjyP0tVfnO+meE3EBudTCYth7ZKLG0BqR
 EsjgFFJI1mRJVsg==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-ORIG-GUID: 1kWHY-6QL5WWTlwHTkpDqSBIHxEgrSmL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MyBTYWx0ZWRfXxz45GO2Wu/7E
 UcEqlIBk7RP3OVYMAKObmRgOJzxv8c4/YqtKlY/u0oAPXje/Cu+QAbLdANQv7tis9hWF5flsdrK
 nM6u2dijZRfuTmeskmoeXZ1W/KAIlT0=
X-Proofpoint-GUID: 1kWHY-6QL5WWTlwHTkpDqSBIHxEgrSmL
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b193f20 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=EDml-Tf4yhR4D_yRPCwA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MyBTYWx0ZWRfXyxizKZMq9l6J
 MRktJ7DT2SbDJtAzaa79+npMFH/79dFy2jS2at9gJUpDDi6pGKq7tYBYwX9aZOc6tB+jfYZV/rg
 MQmR5ZD0Tm4OBX2ox6w1sDVtlwE+42ZyFslWhQ8VJeBj23m7iI+g/mLW0Qhnb66lCayE+y3W2tU
 NzJoBJo3ahq2ZlsYHLkfb93mzcntUexK/eZ5y697z0hVfvAYhW1fXwvjlQcS2TxWkK2MTB9ltFB
 SVX6efo/xFhw72jxgVNx1P/I/RGa79yKnQzteuT2hLH7t90ZNGDdQLVqPvu2RVPPiEqsBNUEppA
 xVQ7x90fDteUJ5RAgXxg/e5WjQ/rbuEBCIT3nEtWiP2EAEwclvtxHq2gy/BKrrZYvJwKEZS+OM/
 GxM37DE9Xs4QPxGwV/j8HJ5lREXrne32Onh8UmziePK8GajZp3+EgfCoDNGbg8GZG6Yb1G6+IWM
 t4301D2zTDQO6De5DXQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090043

An orientation change reinitialises the QMPPHY and then powers the USB
PCS back on whenever USB is initialised, whatever the QMPPHY mode is.

In QMPPHY_MODE_DP_ONLY all four lanes carry DP and qmp_combo_com_init()
only enables DP mode in the DP_COM block, so the USB PCS does not come
up and the orientation change logs:

  qcom-qmp-combo-phy fda000.phy: phy initialization timed-out

qmp_combo_reconfigure_phy() already does the same power down and power
up sequence for a mode switch, and gets this right: it leaves the USB
PCS alone in DP-only mode and only reinitialises the DP AUX in the modes
that have DP. Use it for an orientation change too, with the current
mode, instead of open-coding the sequence.

Like for a mode switch, the DP PHY is now powered down before the common
block is taken down.

Fixes: 896277138c13 ("phy: qcom: qmp-combo: register a typec mux to change the QMPPHY_MODE")
Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 3acf28c7d7b2..8b4dbc4ff1dd 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -5081,7 +5081,6 @@ static int qmp_combo_typec_switch_set(struct typec_switch_dev *sw,
 				      enum typec_orientation orientation)
 {
 	struct qmp_combo *qmp = typec_switch_get_drvdata(sw);
-	const struct qmp_phy_cfg *cfg = qmp->cfg;
 
 	if (qmp->qmpphy_mode == QMPPHY_MODE_USB4) {
 		/* QMPPHY has no orientation handling in USB4 mode, don't cache the setting */
@@ -5095,17 +5094,12 @@ static int qmp_combo_typec_switch_set(struct typec_switch_dev *sw,
 	guard(mutex)(&qmp->phy_mutex);
 	qmp->orientation = orientation;
 
-	if (qmp->init_count) {
-		if (qmp->usb_init_count || qmp->usb4_init_count)
-			qmp_combo_usb_power_off(qmp->usb_phy);
-		qmp_combo_com_exit(qmp, true);
-
-		qmp_combo_com_init(qmp, true);
-		if (qmp->usb_init_count || qmp->usb4_init_count)
-			qmp_combo_usb_power_on(qmp->usb_phy);
-		if (qmp->dp_init_count)
-			cfg->dp_aux_init(qmp);
-	}
+	/*
+	 * Reprogram the PHY in its current mode, so that the USB PCS is not
+	 * brought up while all the lanes are routed to DP.
+	 */
+	if (qmp->init_count)
+		qmp_combo_reconfigure_phy(qmp, qmp->qmpphy_mode);
 
 	return 0;
 }

-- 
2.54.0

