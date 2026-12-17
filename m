Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477224;
	b=xi5tjLxvQpRTlQ7n/OW7FF4cXE01oIyi34WTxfSC4ZP5WkCYGIdTjrTkgpSuXNpm4GRC
	 SnNJkKOAXVQxwsX2IXMEgU3MBdLZI41mfzTfnRP8O4PKNM/EozFG+CgQ3QkvPB+rCXmva
	 EwL+Ps99y8vIhSMQNtpO3D0YkIDhkfQrVLRicX8raR5i5rk38t2J4Ipe7aQ6w+ON9ftdC
	 K4bg8rFVYrBhHeAelsyrtjhOPEXnqMC+erhsBfwEab0vHCL4is1zFY8InElazYFsLM/Hx
	 +pTsJMqMuOrT7EEdUjnXQCBJJMIiQE6tz3SZtOefx+bU3ggo3aqJhf1hIJ0GVa3HTpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477224;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lQeuanu/SX7/B4mtpWlDz2v1LVXKmIuNwTXYiH1rfkQ=;
	b=slJdWVuw9PmEU2PKciL/qjfD4hA3wVHGISYD78Eqs8TPYf5n3lYH703xoVoes4BwoCSk
	 +dHEfXCa/ZERu8s1NlCffJOalXdJ15Or/C3aXgT/molZPLqIPu9G23zL/P16FurcSPVCb
	 r9AHBQv65W7S2AwdLtgtB4BtRx7OPMIV9IZmGqbEuDCfKLF2bymf3zbYAwR+z8EoQrMM1
	 IWLhhT7mAX2oX5w9En8JI2M6wvUU7N+M6p/g8kXZ9ASpnQLGqu9c40eIigDVs/uFJ4KGT
	 Wjq8D48LBpmjxl7aEZ8z+gEy5g2EJ4g0TMyOWmp/SFrdJQMWUuzgq6zoGhtMNKYUA6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tj+OiAFx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BlRIFh7E;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 260E9606A324
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:13:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 260E9606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tj+OiAFx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BlRIFh7E
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGNu8H53099123
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:13:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lQeuanu/SX7/B4mtpWlDz2v1LVXKmIuNwTXYiH1rfkQ=; b=Tj+OiAFxPy1Q3g09
	MeViIK5vjNuojOqAEzlFOMSffnikpnlx+huS2e1GacILIyaHes3lbob+LwY2guJ6
	7DQ7wFhSXYEj8Fh2WG/MT4KrJH2xMQjOqtlGMioYtUhoB7jYzt7rwnfTLjM0v6uw
	UJHgrNnm9Ga+pBmaK6WjOoFcJvHuqoaPaBlm2vAP76HJUDFA4xtjENETexrpE4xj
	bnbwOU9BBqULnPslAlsm+AlRR7cVDkHSw25DpmltKo2hBy1YJnbP98xNj8Sw8C1C
	nTxtFDOHGul7ZROF1LABwwi7tr8mhSE4XjSDK1EiEVo0j1OgkYQ4+BSJwW3M35Yf
	QzfESg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse73myu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:13:43 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93cb7f9bb86so68432285a.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:13:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797477222; x=1798082022; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lQeuanu/SX7/B4mtpWlDz2v1LVXKmIuNwTXYiH1rfkQ=;
        b=BlRIFh7E5oZuvf1yekzt7/3sJnxBPZFdWxkuqQF5iEdNr34MG8kToJ+v2MsUSQ/iPt
         WoY967/BxxGrwuBdbnTLUg25jrhbgZPBBInc4xTCErLpb9tk9xaOe8Vuvjw+X5AEmEG3
         5lq4Pj6ScJ/poWiHwsVg7yyWYv63AwIgWcYAeR8J7CJ/IH/uau8fViYFCT/NYPgSPknn
         gshnFRLcrSevQUjCAY5aN7q6Tk1neb1CzxYC/bJvQZ5dcyaeheXcyb4vKv4hpqsaTm4l
         QDQ9r5ayb38VUoR059hSUCRHCox7r0cj1HzlF7ZuXTTKnQFxmvFPUxKhRqGJPW+up8pg
         Ejqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797477222; x=1798082022;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lQeuanu/SX7/B4mtpWlDz2v1LVXKmIuNwTXYiH1rfkQ=;
        b=0j98uCOxWMGz2ycTcsyE9NqwIlzG5YSNPfmlH9Cy3IebXDUWdlmKHIfFB6GEWGRh6Y
         P/F7N8vrf6ay73RGTFj2Cye2o4wfIU0UGMzj5tYXwYqTzDhlMpUMw2Kw3W3WXMN87veO
         1GZd2X2HowSiJ8+B4kcIwysD6aKHHWVVsJKcPYsIH9zJzxFAMWzNmdkLSQVmUgSYIkJO
         F1CxfbWbS8YjokYgi0bAHaVBOXmz/+rO1n7ZfahO/7Y4aprsFN4s0nuPiOyFRKPUlSyb
         cfPFlAqHUM4Ki27DHy5PN0LBAxNLuFmq4FgunBxsW4Hbi2fzk95NuFpDDMTCIt9EkXu/
         QcoA==
X-Forwarded-Encrypted: i=1; AL+hErEJUCBNWuMz7YMoVbJUplaEHqjN/CTW7Mus4xmkjNvHQEEpAEwqjWaST9gGu1ZkYNYnyfQhzoPVccXqByg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5TfRIaLe0rMGwswOx3vToieqaUlOpZpchq2cKoO1o5yRiN3GI
	RttrqXxx9URacplRAUDBqXwLQX8YhCNI6/qtRYYUdQ6YWu79/UZgEgSM5aN+pGEwGk6UckHeF7c
	qGUaTOyO0ujbdKcs3IFkORSaIaUC2ttQLyCkl2gttFf00090O8ci0Tn4K4/5Yw81U5GUILr5QHU
	k=
X-Gm-Gg: AZFdTZePw/5o8iVwVMDGh3YWWGSlNXJ5OJ0NGTaCz53Z2QCwoA/m5mBnC39fNRrPZx2
	fNwRGMvwe240JLG4WzY3BoP0dQppjjSscfkENnnYdLMY8xdcKRu7W942beIz9jWKpWVPTzp65oW
	U9e9Qd1S1yzoNYFJ3kA9/grJ5fJstLRCvMoIdpOyM2f/9//Wd2bv5EYaRXZr72VHoZoxPNwj/pp
	qZrhhM4IEfBDd/KhAdJjIbnViDqbrAc2/4PySamT8i0WJCr73mWMMFi8pM/XKcY64/2nDaoUN1F
	OwUcxJ+mTqcm+DN5E/Z55u+fa6E3m6YOPmWRnXvtj2TCpI4cxxEh7zihUdeY8iCOmdDbVxwossO
	Abml9d0151AP+3zmtp1pHoVloB+lobVi+TkPENQknfF29Y2ofN/mNjjhRHwzXoQXwMaGgx7mYuQ
	Z3Tc+RUNa5aQjrJd6fNtpmwPmfwxM/azUS7brs9F5F156b2N3xymvZL7zx8ryH/8Ncx4ldPQYm
X-Received: by 2002:a05:620a:29cf:b0:945:f099:8776 with SMTP id af79cd13be357-94f0e97915cmr76285985a.4.1797477222412;
        Wed, 16 Dec 2026 19:13:42 -0800 (PST)
X-Received: by 2002:a05:620a:29cf:b0:945:f099:8776 with SMTP id af79cd13be357-94f0e97915cmr76280985a.4.1797477221867;
        Wed, 16 Dec 2026 19:13:41 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9dddbddfasm9815621fa.10.2026.12.16.19.13.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:13:39 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 05:13:27 +0200
Subject: [PATCH v2 2/6] interconnect: qcom: icc-rpm: depopulate SMD RPM
 child NoCs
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
Message-Id: <20261217-msm8998-icc-v2-2-b1179274bd6c@oss.qualcomm.com>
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vladimir Kanishchev <grenudi@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2196;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Xh72lNqYplYKcJYE7R0i/iKu7/QRhdm8ZKGDpnSua0Q=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI1NXqjfut0YgnATs2t56Y8en8H8NEqgL3TL5S
 gTKeFZHVuOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayNTVwAKCRCLPIo+Aiko
 1UwqB/97yMCEcL2FanVFPdeoNIA1T0TzMrTi697/oG4eNuZd9CePRkJBAO6rTyI843wWxCDAsmQ
 CuNbLVJq2uR2jruTIAmm1/MBQKRBNzcYA5rXENYMqXdxZUbZ0tx8k6Yso9CDcOhbWdVNAAeGfQK
 MENObn0qknmaEnSzFQIlfPPy54jkagwjRRdKVhToT7Xjk5seKhwV2TuR8d/oqLf4tLgyznV2Sqb
 2YPBp30EuYSuGgDyHH+seSXuHrEEsqmU/dBmMF+TwGKkV1SB1Yya80cValdz/LqQv5jq1DQTThy
 1l8MQ9KNs+cV3QudYrKzdNPpXf823N20HLCjy1Qta6uafoKv
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxMiBTYWx0ZWRfX5o4Hpbg8C6q/
 A3+0wuYh6MEe2MbBIWDrEQ+nnFXr2voFPljtHQf+WHB8g/4sRhcJwf23SHUya1T0R36gTLcyc+6
 5Ns0nubVGcy65gNhC1o4lkqm69QjjJc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxMiBTYWx0ZWRfX0YrrnWQmgnRf
 hOwTnfnPu6TPYyj5M7oMEoLpaIHPJd12g+u6BgUUtUSOk8+0LUK4Mv/4QyBA2DyKFnmD9uNJsq9
 zvwjFh3+3OiANoTmQ67qzuAyavVoTqsx3YclR1NUjWPCoEGV7gFWjQL6SKmcaniWyPufU+SLo1q
 zOQL62zfB8LIjHpwqmoJBBL7UMF3Zfl74er/JPthRFZGtbVMmeO/zdd5CLN8u0g5cmrm5UI9gYW
 eI6PZDXtQJ9FKtM+AVpFOmFczdcDSHHrqH3uAI6MfqthhAeVOdoO3aJ2C5CJU1hKduXpIIMX+Af
 syolw3XDANOQrBgq08P2RKhLyN1n6pnn68bJOdo+GGEhMTaAhRSUV2a0pk19L0fRaBa3np9nkCw
 a+39ZqgCCBRGXRG2SisR9M5mXw9wkfLjeTLkNrCwA2JOwc0KEmuLSZmDHkO9kPu88QVex/LeUfi
 UjMOpY2snH17emVhofw==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b235367 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=pGLkceISAAAA:8 a=e1y0tE9BwqTnTAXGza4A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: k1v_BAMIbp0oIM36ZomaeIRS0pxg6TPB
X-Proofpoint-GUID: k1v_BAMIbp0oIM36ZomaeIRS0pxg6TPB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170012

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

qnoc_probe() creates the child NoC devices (the QCM2290 and SM6115
virtual NoCs, the MSM8939 SNoC MM and the MSM8998 MMSS AHB NoC) with
of_platform_populate(), but nothing ever removes them. Unbinding the
parent NoC therefore leaves the children bound, although they live in
the parent's register space and use the parent's regmap, which devres
frees together with the parent. Binding the parent again does not
recreate them either, as their DT nodes are still marked as populated,
so they keep running with the state of the previous parent instance.

Depopulate them at the start of qnoc_remove(), so that they go away
before the provider they depend on, and on the probe error path, as a
failing of_platform_populate() leaves the children it already created.

Fixes: e39bf2972c6e ("interconnect: icc-rpm: Support child NoC device probe")
Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
[db: use of_platform_depopulate(), also on the probe error path]
Tested-by: Vladimir Kanishchev <grenudi@gmail.com> # Pixel 2 (walleye)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/interconnect/qcom/icc-rpm.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/interconnect/qcom/icc-rpm.c b/drivers/interconnect/qcom/icc-rpm.c
index a533f0f15fbd..f2ed7b852289 100644
--- a/drivers/interconnect/qcom/icc-rpm.c
+++ b/drivers/interconnect/qcom/icc-rpm.c
@@ -677,12 +677,13 @@ int qnoc_probe(struct platform_device *pdev)
 	if (of_get_child_count(dev->of_node) > 0) {
 		ret = of_platform_populate(dev->of_node, NULL, NULL, dev);
 		if (ret)
-			goto err_deregister_provider;
+			goto err_depopulate;
 	}
 
 	return 0;
 
-err_deregister_provider:
+err_depopulate:
+	of_platform_depopulate(dev);
 	icc_provider_deregister(provider);
 err_remove_nodes:
 	icc_nodes_remove(provider);
@@ -697,6 +698,7 @@ void qnoc_remove(struct platform_device *pdev)
 {
 	struct qcom_icc_provider *qp = platform_get_drvdata(pdev);
 
+	of_platform_depopulate(&pdev->dev);
 	icc_provider_deregister(&qp->provider);
 	icc_nodes_remove(&qp->provider);
 	clk_disable_unprepare(qp->bus_clk);

-- 
2.47.3

