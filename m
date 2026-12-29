Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566284;
	b=IZjqINSvHK3Ysc48ds4xJGGx8201W3ePdae4Fp9W6sKscK6L4P6IS8T8113AdabJWPPZ
	 vbREZwco79J9BvHdl+29pxPANdf97+1KKCqkzZYPOPoRoKmabXG6HCeaWeIaqMRg46Nm8
	 l+1IOx5uUpPS1uvL+G8aY8oZQ2FH2ZV/4Neikl1FyB7p6ysebTE/xzSfu8+/OCId6uiXq
	 igZPm57VZytS08scgKR8y3XfZpGzIYBh9wACyFotkXsitO660z8nIH4zc1tSao8SmX4AS
	 fI3IdttfJkO72JBkHMKw9eWoiwY/+QsRIK8TwmIzMexrzOeaFPsGkiIHISA8uj2odAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566284;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lQeuanu/SX7/B4mtpWlDz2v1LVXKmIuNwTXYiH1rfkQ=;
	b=spjD/PMtRpdH/Hwszgjy5rjr+rc2GPuVjwTqGvZfIBniZeM8SigFAX6OB0bFxU1f60vs
	 WAgxiLgBzT5GObf7xDpqxsggf0544wEUnAt+PN5zH6GEN5HoUInwCRthz72TrpWA3vFGg
	 pSmmvQz9KSHKJLVnV5jJqW7lU0ZR0Mqqr2WSwGcT14u0W7lFHywdZ0rDISrVZjEuNg0Wk
	 nGiNN//8TzVKCTr/PVfcH9ogs2jugcBa1oEmT+tpmMlHS93aPzp20d4h0n9OFvQ3DxGHz
	 X/BaTys1omlOYFqHhPTAhdsCqGOTsvcJ5MT/kHiuDzLdpT2UJD5I1KUCI54QP0o0FyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=En8poPGt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sn9SQMAP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34588606A692
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 17:44:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34588606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=En8poPGt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sn9SQMAP
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTGBU3n184563
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 17:44:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lQeuanu/SX7/B4mtpWlDz2v1LVXKmIuNwTXYiH1rfkQ=; b=En8poPGty431Sx+4
	6IUYOr3NHQaumAYVVoWV5dPQpVW3etKHWUPDofhUAYTZDAyVUpWh4XO1jwuRfcae
	HMjXPqBqwQo70OKuqFF1ecDC06NjmTqotDCrnAJPze8i98W0tIl5K21CFi+p+BcO
	PopUX89bhrdEcOeHA6xu9Hwz8kiD67+lGqi46LLLwZblK160H5FAxb0TYweZiFyx
	5FWGRrlH/GUju7xtey4SkLg/Y7rX8KDFYsE4pcXhpeJbHefYQnPCEH6M/gfgLiVb
	TQDcDECguqCvaXpcA3AkKcfn0KnVBa6R+HJ6DO5zaNsmDQVRyPDoW+iFrLE6Xv2l
	WdGueg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jv8kp9tcw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 17:44:42 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-949b0d3232fso920332585a.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:44:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798566281; x=1799171081; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lQeuanu/SX7/B4mtpWlDz2v1LVXKmIuNwTXYiH1rfkQ=;
        b=Sn9SQMAPW+zGVJkbhbaFSdy+aIIj6zXZTUIseFWW5r2+k7h1TK0g3EiwLcPmHphiN+
         d8KMZVAa0J/Aqz6RhbhYlqXFQpdHhd/9U55KrbRazYqDgD7s8dnB4Z9X2KWgcwIJowq2
         G/FMUo+MUmTI8iH9W/Lfv2xSduZZV17HvnbiMrWHR1ArOUIZgfg/68RFLNljcMo+IYmn
         3pDADFnLQIzk2JUscYzGzdUQMPdMfvGgKWaMbYA1eItL/L/Emm18AcW1H/oZtU6plQlM
         umdF0DUTqCleyBmspq7yApDAIvxcdKD2euJeAzogtuI5SSZNk4IyqnZiq/MtNHtemguR
         IXcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798566281; x=1799171081;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lQeuanu/SX7/B4mtpWlDz2v1LVXKmIuNwTXYiH1rfkQ=;
        b=Uvgogg1v2oLIIaKflpxTLvGdrFKyG9NN2D+/LLsldsVI8RwdQMptdGPLSID89BNCdi
         2Sof2h9x0tkpfUn1GMLkPzwj4J7XCcFn7u9KZw0WAagwndIHctkGQl6mxGXjCMev4zz/
         V6YesaKLK7xKDxBLzrhOPUR3pwAgQvAbuFZYNhE6D7XNiBD5cOazjmvCMu+bswCBBGrM
         fHcVJqDdupwDBxwjKff5xFNhh4Tyhg5XbwmRKQAKTXAtn3CIDPRbMmfE4E4zfZmiJoPM
         sINvJa9z9nHalO8a6WL/pmfs4hxi3iICXe7QpyGcH9+vDXhmTSaFXoBMdnr/vfVZ/SWZ
         7Gcg==
X-Forwarded-Encrypted: i=1; AL+hErF4p0aRdwiXKFqlA1wSvNPHIdROA69IIWQs9/C4vi7iAbzqO6IyI3lQ5t5fhZiKyIS7qhgVDKzZKe+RrnU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjHLIrVHzxOhWtndBg83ZbLQbOX9IlBn0JezO/CnDpuOsE8b00
	BBMtl5Bgr2Oj6MMBzcGGnJjP5fceaoLmP2bQ5T2T6vHv3YRZWqqM78oioemU1/FTE06Um0yo4Jd
	mlwOd4I8JfFXS5v1PB/TyPoAI4pSp+Xa7OadjYcg+p/PECYnPB4U7ZC2yctNLokpAx5c=
X-Gm-Gg: AZFdTZf9LtPqT+dwRi3n3xJ1I16ihVDY11Rl71jKHxKNyinVhTQZOcpnwaSE3rD6Eox
	m2QVf4u+oWdt7u//sTrghVN0IjxQK2wwxsLTxzyasH6JJI2bqyY8LgONrErlZFotgIWhsiuwcX+
	RiL1PW82dW31iIXt52DgspDx9CTTqjIoouLe2wBqfWcJHVXvREQ+Fr/+0/KB5fylAzOCzZ4BsXy
	uGx4AqMPGiEXY5wNPhUGewLQUcu9++MzaydmPPkWIKvONBDQ3/oZq12FEhh89LYENActLU4VL1Q
	P1pmwqOUVFHK4gld+Uw9TNol2BzyVWeopDRGhwkJhaRfRpPooJiaUs6EQzsYChRaEYxoFdivj4Q
	/1WrvfLuhEhtIPFvF0Da1AX2EvQww7vI1xYRrIPu1ibYm8xyOGV17KLYbBoHJnNwhbwZe2Z7UQg
	l2w8i1uyU+gywl5IjzqjSTUHDJu4yBwKpUmu14UAbD4boqTqv8m7zIOzYXOnRjXoEkWvCeQ0lh
X-Received: by 2002:a05:620a:3903:b0:953:7eb7:306 with SMTP id af79cd13be357-9562ad8df52mr5257077285a.37.1798566281368;
        Tue, 29 Dec 2026 09:44:41 -0800 (PST)
X-Received: by 2002:a05:620a:3903:b0:953:7eb7:306 with SMTP id af79cd13be357-9562ad8df52mr5257072885a.37.1798566280762;
        Tue, 29 Dec 2026 09:44:40 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c755fac11dsm177544e87.34.2026.12.29.09.44.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:44:39 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 19:44:18 +0200
Subject: [PATCH v3 2/6] interconnect: qcom: icc-rpm: depopulate SMD RPM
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
Message-Id: <20261229-msm8998-icc-v3-2-2a9e88f2cf4c@oss.qualcomm.com>
References: <20261229-msm8998-icc-v3-0-2a9e88f2cf4c@oss.qualcomm.com>
In-Reply-To: <20261229-msm8998-icc-v3-0-2a9e88f2cf4c@oss.qualcomm.com>
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vladimir Kanishchev <grenudi@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2196;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Xh72lNqYplYKcJYE7R0i/iKu7/QRhdm8ZKGDpnSua0Q=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM/F85fwRNQPTCz934YunlFBlS2e9BM0y2+IhD
 6HHQwuFkciJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPxfAAKCRCLPIo+Aiko
 1WvmCACrwD1SZLuYVbVudsp2/aBvHpRS5oIsKG64nQy9yZvAZfUnuwU99DQNhVSL8fgspE9dKO9
 LyVj7KszAFZQvW8PuAxoqwnnbu9naRTbMa5bUcJPCyFrxv/sagZ+pk3gkX0CTs+HFO7srVdfWMV
 6PJiR43zkbFL2RrRpnMIFyvLTGq0h7p5OXRQf94CVabys+wZFyX0r3aPr3A8UPSBFBGQ1XBD3jN
 AQJqfCyaS7FhtWbVroV9LHrkew2MYv05ga2msZnWVZ8bH9xC+giryapC72kSiSEjykZF9GGUZv/
 tZtS53Rk6AvjrNy2UMPe3iQEdEwqs7/pSlviFcAlvF6VO6Rm
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: 4B_46cgtRprbjxYMXYuZ-Kf96zdwAV1v
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA3MCBTYWx0ZWRfX4he/cyM3NepV
 LWRMSut2z6R/8rgZT0mC166pYz/6cT89451NQc9mY+Lqvf0ZgBSwDeuDGdaTMhRBYJu2KcWm7nH
 F4OrSvkaMDTBOzMLN0HEEYN23Bj2IbQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA3MCBTYWx0ZWRfXzNVs6FxMUmqW
 JH19oN7VZM3o8dVTjxOQ8RiGOH9lPFT/HhNVUMS/giLQywPKdXGDpp6YEVcXePE6F7qiaC3LjE4
 0s2O08IVuS/YYTa3n4hPWJlU7aIZI+caKqbL2+kCupj1IafrKN477PHdwvwWb8pRi6SdVPpApP7
 ZHxbzy5gXkI7ADoi4vc+bNOanL3A4QJ4tDCl6WE4h6w4m6IMZkQyU8Gzud4goVZ4lH5E0NsPkHQ
 TYOUSEruW1dPafkz4BHznhncGnItuGgA0e6NZZa3Whxy5AbnnnynbcVzTVIst1vV4/8vGjh2S+Y
 jL/j+4aGvS4+E/vrp115swF0lkt7c8AUxhbmyVuYoMgtZXmh1pUqB8IDvp8+FmH1Z0TGvi1pToU
 An67fqut9kF1joJWtnwHpP3eHGJ2nmB9VPPTw/1YHwm1y79Ob5m6DFghg/V9BiTcSgvfV3MoDLe
 f+V1Ng//aLSxYXGqByw==
X-Authority-Analysis: v=2.4 cv=bZr+w+PB c=1 sm=1 tr=0 ts=6b33f18a cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=pGLkceISAAAA:8 a=e1y0tE9BwqTnTAXGza4A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: 4B_46cgtRprbjxYMXYuZ-Kf96zdwAV1v
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 impostorscore=0 phishscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290070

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

