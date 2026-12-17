Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477228;
	b=2Np3g+OEW4gqDLUKhPB8R+3TJ/DDqsCz9+/rhEv7mr9BYv1O59nLkLakrp3B9ChXEPnJ
	 pf0AJKDF6oYI5QMSAF/+4LfWeKAbhj4yGbirUDBbfEi+LEnKJekt5FJtjh2caosE/ZF7U
	 GCCmwJVezSaOCEMSUFAvFjct7929+9dk39ngmg8RcMs98n6hW3wVclvyCCRhteK/+rjbI
	 lCn1zqYpuMM9ihvRBgZa0fS8WruX3YBAldH7sOq7z1UrshMGDQZqe3mvi9Kz98RoNU/Zv
	 XCKQ6LMvM2/L365vjykTW45hBNum3DX5FQMaVt8u1wj8Qk+/fJXnt4LeMyoOm/7ZjfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477228;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cjJ/2OHvE9/srs98kejLkW9G9JW8wKBRujXCAR1PtiI=;
	b=0cf/YAYMnzOAfng7bYENNdjkkeJC0URjaJEzSr91VSjdhEY/xkkNUZkwvX21+qyTk9w1
	 W3j7Xjb/DAR3+NbpGTM2NxCWzI+DSD+4Mzz15/xgR/BYNopKi7J+UXeX24eOo+Qmdh1ni
	 Hu+5I7xM2m9b29zke+CVcLTepJisHR52nydkBZaBC+Xo4c7OtTAM+nKLi0WxBrP2c5tzS
	 jzOPQ4TYZ89RGeYFlyYYpeSsIbb6KDZw43T8hrMKfB3HJRfR1m2h0kts3GXBKR85I0J7M
	 DBSIA4ar7wwDXXsJ/Ah2tZV8qli0uSwdg+9cDVHgqwVYMN2jX2rfNvDhYlFh/+pIaAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K+uPM4mB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EfczDB8F;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21572606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:13:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21572606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K+uPM4mB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EfczDB8F
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGNtxf11747329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:13:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cjJ/2OHvE9/srs98kejLkW9G9JW8wKBRujXCAR1PtiI=; b=K+uPM4mBd4T2yC2s
	INlAigWpHBQY4N2Ch+CpNvs0LFbyLzeAa6aY1m0rj1PIs5ZXydGvQ7ATX9QauB1X
	uFPa8zsfaaztp3K10HGwydTQHV5QnFUCzO8O25QvUbCQrHgUX/xvfgJJAlJVspQH
	Gbc/MNestl8wOu6ZM4Axapwbdt7qoI7J2gBxfJWA27ycdx/oQwnXggk0XHEA5VtZ
	dBVik0tnt3Nb87EvA6DLKauQWLrATdKoeif8UjyQ32NJMFixg8nBE/RqdQvy4m9G
	I0KdtJ7KRTqpE2G4oBEpnCFvjVsilzuTfP/Ef/Pkx0NnP8KLS3KTPS70+BPFcWlg
	AMOOcA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsuq6t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:13:47 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f2373e9b4so39194585a.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:13:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797477226; x=1798082026; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cjJ/2OHvE9/srs98kejLkW9G9JW8wKBRujXCAR1PtiI=;
        b=EfczDB8FSSuea8kxd5DrSAy/ZfuXJrgfcjgtjHVsZuT0H7tXNLGBfEOP8rTTLZDADt
         MmFVDyrUoRrcZ5IVdHStMZVNufrhI3fXARzQSi/0NIVpUwAi+qO2oI2R8QGCI53PdgPB
         ncHZdXVypNhgrYPIpZiAxauT87CDNEWtS8srifrQnPg9qB3QbP8Jw6g9x/FBNiEOynjG
         8Y854NyoApSiRC3vIY2lanIWpG3hW7IveECAmesdAEUupIWpws7EOIbKQ51XtKbNpthJ
         /7S8cBeLuqBpu0+Q48Amg1SsdZwmifywi9f+vPYxsQuAn8ovqCMMVW3Vt4wclBK1ju74
         VpLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797477226; x=1798082026;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cjJ/2OHvE9/srs98kejLkW9G9JW8wKBRujXCAR1PtiI=;
        b=h+ObG173FTYaGTJjNzr5mOwo9LxCYnEaUGPHCwm9yv5aapxzJOT8W0oJslgHmEUFRb
         wWq1uvO217XeNYGK8x7OMFv+KtkU0kYcYY1DbSvCtYO/diD5kcD8Nk3nyfSn2Cf4p8yY
         3fcphMIJh1Qm+uIHDTR4ybiAj2BXfp5U0f1iAk5PJIzR8Z1Slo3E36STnj52Ry4nqrR7
         68MVWWBrADzaOkP1eFwkvTIX5S287p0DUjzeyiQnTGQZOlGX+ZPzS9pMDHfK/G738CZW
         FLqpDR9HHAy1c6q0yClGkjqevDsE9h+ncTTgXCdNn1j610OvDEMp25sYTODl6TbP7bIY
         4u/Q==
X-Forwarded-Encrypted: i=1; AL+hErHL5kOdCYVSP+4wnEw4deZuLVzg2vFl/zsE9VTNp0nTRGGYF9LlkmDiv0VIof1Dztre5UIGnG+vJyk4g6k=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrukuO5A4GO3Ek6kaJOUUIYCP61LuyvAJlCxfp4LFYNoWHzhd3
	jOC5pB80j8obDfcdd6cEJu/YUDNBz7J3bCfNA7dTvtjIHfsMYs11B83HVVapUwo8FSibjVQSB1I
	K6Lil3bCyHxf1f8i631XpZWchqFanSkFYmChe4d2z9CY+IcpbsgEyhEZ1SH8mTrUj81w=
X-Gm-Gg: AZFdTZctoR2rp3Bkgromx8wSO9QoF9vVBcx4d97XVuJVEyjKkLAvo95H5q1t3elT/Nr
	kBEdgKdp98Eq5sX+yG3PVbiuVq4HNx8GcZCo0o0ZrB2eNPozNFPONd3ofBAmIsIvjiVm/qPuv4G
	dgIn9udEu/Q2dBAqmAa+ejQAX2kzOnMRwnUv6QIgMIweBKqY/ZixHsAAh1FZxofKy5zfDDfh4Kv
	0HBypPlSJV1FQ9ED4HUWIv1LgUQGjNtEHef3tTU3BUAcOJPT1NPG/Cast/ptYnJj9A5LY0oQ6RV
	Os/TsaY0dF3oqEJZ0Dnn5jHohGAgfN91yB4vuojCSNmac00me/LCFe1L4EgYdWtp8W4Y0e5vfSh
	8j668k1LtERr1fV7HRyu0GY9Yawlpl6HHbPBK4SG8/t2L+YVZdbnUEL7+poWsH1TWX1K3EgGhHE
	kcFS6pWsviYygb8WzV7zhoJUlUkyofeVch4gwq2bQAv3+jl6j8QMjK/jv8jBMptgpvIP4DjXNs
X-Received: by 2002:a05:620a:4444:b0:94f:1ae8:1a26 with SMTP id af79cd13be357-94f1ae81bfamr49528885a.77.1797477226312;
        Wed, 16 Dec 2026 19:13:46 -0800 (PST)
X-Received: by 2002:a05:620a:4444:b0:94f:1ae8:1a26 with SMTP id af79cd13be357-94f1ae81bfamr49524385a.77.1797477225759;
        Wed, 16 Dec 2026 19:13:45 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9dddbddfasm9815621fa.10.2026.12.16.19.13.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:13:43 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 05:13:28 +0200
Subject: [PATCH v2 3/6] interconnect: qcom: icc-rpm: Allow negative QoS
 offset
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
Message-Id: <20261217-msm8998-icc-v2-3-b1179274bd6c@oss.qualcomm.com>
References: <20261217-msm8998-icc-v2-0-b1179274bd6c@oss.qualcomm.com>
In-Reply-To: <20261217-msm8998-icc-v2-0-b1179274bd6c@oss.qualcomm.com>
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vladimir Kanishchev <grenudi@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1584;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=2xTq5qY2xiwneQAZP780855aG0xlRrn88u1K3KdISJI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI1NXusi9N+Rca7lfqDcQqg0amcBIK304th3Zp
 SPDoj3mPYiJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayNTVwAKCRCLPIo+Aiko
 1eWAB/9/eRMgUX97W1Ild8p/9ztTpZWEDZtboh18+91AD4eE1Cgj9kX5dQjBi3Sy99JCmIlSNeS
 oASnYT6yXjkYS6FdTplNAbXwXTBPSk7i56yeHKN+WrXduk1CP+1nfcs8yCn2zuMyNkW/YGN4GMB
 GPmzYEJ2mQsdVd+7bWJcg1YgGqh5ZtmozSyqkPur+BbRUJeMoUvbNbN/av4zhNuv5e9mzmepUPU
 kL8hRvy/qnTF+fBRVy0BjKVpYcIbZfzCnPH6wGJjFZwc4II0PDC7+PqUB2xj8iuZagmM0uxi8W+
 j2Bdm2iiRmpNC/VkQChqJmIqBF07kRmaAKt5H/BcgGTYNqth
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b23536b cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=KKAkSRfTAAAA:8
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=elLCU9-XzFY9okJIdEAA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: M3rZOhj7JTysRTVwaXf694UO-moNz5Hk
X-Proofpoint-ORIG-GUID: M3rZOhj7JTysRTVwaXf694UO-moNz5Hk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxMiBTYWx0ZWRfXzcttplA7CG2t
 6gQSSF8DeJrtEK2sQksetG8Xc54cUFqZCTF0JyQa5ric2WiTzIb1Rad3c4yD0J/57FwKYKWzOrJ
 K2HtuaZUoEfpvDm76YgYWqIDHnXHSmt3x9FUe0b8lo2xVlj3Z1P2nPeMko3jTytvZvAO9FSS6SN
 LW0kUp58u+lmXc2oHhg8AwkWudfEz3jQgVul0dvTL7ngXwIgTmqCVzc9LvTp0wN8vjOECjCioRv
 gT//ky/eCPTczdHvPoeIlAdmhcIs9GP7hKljx3s4xIdtiH2+FWWZUkztNiEeFXRwA88qnDZZDaK
 m35LrEzq+43ibxtbPYftX1JfV6Vk2w0zLOTCdEfr9CQsd7gD8BT1Te3pL6Tim4ZIigzHQ8K4vq5
 6I1HhWmbRh2BBckIiNQlRhoiv8zR1z/gO5yCdViIqGBHfP+/x/GRzUwxAu9gu7jwORel9fXYaQB
 EUw3mnF7geSAr//6dyQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxMiBTYWx0ZWRfX96pvCeIbpZvT
 nBuKGg2gqtvnepOVAc1D9HYJFXHgXDLo4GKkRoYFoiCYCQzoVH8Hu+4PkTlvBxCXvRvBTHGdHQw
 K22fbYOaETXrxGKPDFpH70Uk1sRWLoQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170012

From: Konrad Dybcio <konrad.dybcio@linaro.org>

In some very very very very unfortunate cases, the correct offset of
the QoS registers will be.. negative. One such case is MSM8998, where
The DDR BWMON occupies what-would-be-the-BIMC-base which we usually
take into account with the register calculation, making the actual
BIMC node start at what-would-be-the-BIMC-base+0x300.

In order to keep the calculation code sane, the simplest - however
ugly it may be - solution is to allow the offset to be negative.

Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
[db: make the descriptor field signed too]
Tested-by: Vladimir Kanishchev <grenudi@gmail.com> # Pixel 2 (walleye)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/interconnect/qcom/icc-rpm.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/interconnect/qcom/icc-rpm.h b/drivers/interconnect/qcom/icc-rpm.h
index d2c5f45eeedf..1c6b77923dd3 100644
--- a/drivers/interconnect/qcom/icc-rpm.h
+++ b/drivers/interconnect/qcom/icc-rpm.h
@@ -57,7 +57,7 @@ struct qcom_icc_provider {
 	struct icc_provider provider;
 	enum qcom_icc_type type;
 	struct regmap *regmap;
-	unsigned int qos_offset;
+	int qos_offset;
 	u16 ab_coeff;
 	u16 ib_coeff;
 	u32 bus_clk_rate[QCOM_SMD_RPM_STATE_NUM];
@@ -136,7 +136,7 @@ struct qcom_icc_desc {
 	bool keep_alive;
 	enum qcom_icc_type type;
 	const struct regmap_config *regmap_cfg;
-	unsigned int qos_offset;
+	int qos_offset;
 	u16 ab_coeff;
 	u16 ib_coeff;
 	int (*get_bw)(struct icc_node *node, u32 *avg, u32 *peak);

-- 
2.47.3

