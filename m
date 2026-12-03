Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293365;
	b=UaeRUoASrSIt5CfydhRLTrN0wPhv2mn+44K0MVcW7qXidRHkMiomegxmS9f1outEqyvp
	 jz6JOh/LmbIhBKagelBX3GIv9+f/N49QE31+0pvG872Ma3PKmRpHhGfc6Eu1RnDIvKjlw
	 71SObH6JhqrKWQXNwtSKHuqq1qcbZ07dDYpFNggmMV+DoHyOsMyD+BkZrBZ4i2PgnK2QR
	 NzvlKEJZKP/tGzZocUNvy5lLpioVc56rhVmaG5H15RjDQrL5H8OJKf6V6cXb6ZeFGV801
	 us2Tcg6wmKR7d4C1sBy/VWBO1VFhYqxQmhgtR+LPGODf/SsygPXf4Qq6Fl/QKZWuIKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293365;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5C/TSknilaNq7WXYzDmht/zyNGa3Yo8OqXvxzSRDsDM=;
	b=shyzlsqwXQtJt0oaEI4/svkYktV1y3NUetYsT9yddqeD7yPNQ9ByNrgYggZrnMqWiHyS
	 Lu7tj7gknEbxxsIAlvxA3g1ZYmVuj/HftmhrIqinyNFJceGj5ph2u1JEzQloGh6gO1FbH
	 T1JU4Hxo+QdDdyoa9Pi3x3l9t+habprBQQUxGG4D3+/PRrMzvTbIURnUM8KnlAhZM4rfa
	 rZZ3Ucs6G3mNrIjHkr8nEVORVPY3CnIUF9e3VMULuEKD8bxGmIAXL4PLH7+ghYqlTepqU
	 oJgPrAlrrg1eEhMjlzVPdDfJfScPl+UwEx5H5wNycUNDUWtSvTIDDWeO77CctzIJTLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jU4oGo67;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XvzG0xU4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35FDA606A337
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:22:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35FDA606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jU4oGo67;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XvzG0xU4
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGaf63324019
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 10:22:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5C/TSknilaNq7WXYzDmht/zyNGa3Yo8OqXvxzSRDsDM=; b=jU4oGo67086cLIhp
	YBnIvh63LB/5fs1iYyY5FuEOx/6QMTq8mOsomke5HUMWsFeeojfHfQKHTSVoxuyo
	wZZ+mYSWQK65/BO+RLhyRH5kPCv90AczPJPqpfNQJ0YwKuXjSQlX1pKPKlLSrW81
	H5P1ro/fEsTcXzOGQ/ZM5mkrFBMC7JJAqmAWE13wt9Pg5pLrlKgF1p8dTj3Gs4Sq
	PHA6CjH6Czmjj3MNA6hjgYp5HcUC/jv9rOWdJMR/5rJqesMXPAXn8elJB8SuT9Q6
	M4EVcFFrb4NdW5162zPkm7jzlsQnX2mQ1RdatgMJ6hEdj1CKLknlxXGaXKxZZJWG
	MkyyRw==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y79b3p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:22:44 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cde9044a96aso10199555a12.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:22:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796293363; x=1796898163; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5C/TSknilaNq7WXYzDmht/zyNGa3Yo8OqXvxzSRDsDM=;
        b=XvzG0xU4j7iLw21y2T9R4OfKZM0WZCK8SPmAcpLP1ig69ehLFFnBdaB4yHnCjYIOao
         W7y9n5myv6xB28IOA/7hxIwcKF5rTmCiQjMUbI7OJPao2AQ1fO2vqXeXbxDqULv/w6Ml
         aRH9TV9GrxjQrrH0B7wx8uIrkBs+WGQLELUlTTYziNKR9QR8c7r1cYeEHZYtc2kQu63G
         evt9OQaAOaM3yuT7C+dM79RSMvMniC3u7V1Zcl5A3j6gmoiRAWFlf6JM1oCr9LvgRC+H
         4OJLPWCA01h618QY8n0NBDrhUk1gmYB+nRfS0fi9Rg9gbhWzTfmvLCFNoYXBHrhCULgW
         e4yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293363; x=1796898163;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5C/TSknilaNq7WXYzDmht/zyNGa3Yo8OqXvxzSRDsDM=;
        b=QiMXP311too+MDZWY2loo6umqJ9obzO0PjtPT3cCnhJIeTZxenN/+08d0VXv54Lxii
         5u8DLpi2Qi0FxfRoEdxs+NIVG5gCplHgB2fW9BRLVgST3ttKkPSM9eP+2/rxQGy3JgQp
         lkdREquQoQYnbS9B00OPyPcRaNgI62WJMOnga8yyB9+WfBmNcWxubOde9DuDeXw7b8mI
         ZT5jAy0TsixWoMbDfK9+cJ+nfifGXn12PUrrZf7CsKc8w/d/QEeeMSE1ThIQq7tv3Wvg
         djQSBrMTCkb9Sehf3Sc6SAoV/KQmE6inbr1aVCBj1zWOxGV0c0lfGe1qe3cAvuz+mvMR
         aLaw==
X-Forwarded-Encrypted: i=1; AL+hErHAUcAOclyGBGKHsPEp8998gMusDCqIwzToY3wsA2tL5lyGdUn54RXTL7tPGHCBj6MJE7B2qypA0nerHAo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/eudUMZh7EKssYxNXsEqP871+dnJzalYPDTP/rDBSh8BnA0DJd
	CeYjsAxBlZwlMtic7FuwU4QbNk3FZaw/e7EVpdd02krbEX9WhossiHnPtd+RVShRECUD5axWIFp
	R3ag6BDLhdjDP4Y2OhjA/p3r6HaNMRgk/xDLWynbLvIVmyvOlV0CuHM1JW5Gs+IZEVkA=
X-Gm-Gg: AZFdTZciwHsQ+cQPNraIhSAlTgxETNgXllZWj/Qr0hdfzXQ490zdMMJKiK87sXfHaSX
	phVIeQyPPEmTSsKA5Gkhmp2WOW0zj/tNgCGeTC4WH2aQq0AyXvruAKiZj/9FGZG6zdtXWw6F1fG
	EJzyIXbCsvG2F5QKbGQsgFqwjAGgKkkdIcFGONKvC/iGF3V9VisKNJbhMRfWJ9H0ERacIiTukzT
	zMBVjiPHy7GJKoVVY5HsamL/8AtS8/b1RI1+d9Brikp9L7PlO4Y94xotca5zNo34KO6jz2L69NM
	C6XxIEeTuS24fKsNwvs+hPLyOdMw39SwEbjRNrrvOOLXUsD8nfN4xe1es5Dj6SzOY65bFfk/8C8
	wRoxQdKCjBbD8HN2l5a27vLORTv+YkFalp9jsV6f/6+f4tklDdRr+z/lL2wf/96yg5lwQrzSKCW
	4b2E4i
X-Received: by 2002:a17:903:1ae8:b0:2f0:b56f:d865 with SMTP id d9443c01a7336-2f0b56fd90emr366219755ad.31.1796293362698;
        Thu, 03 Dec 2026 02:22:42 -0800 (PST)
X-Received: by 2002:a17:903:1ae8:b0:2f0:b56f:d865 with SMTP id d9443c01a7336-2f0b56fd90emr366219525ad.31.1796293362272;
        Thu, 03 Dec 2026 02:22:42 -0800 (PST)
Received: from hu-gouravk-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f17040cc30sm37274135ad.16.2026.12.03.02.22.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:22:41 -0800 (PST)
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 15:52:07 +0530
Subject: [PATCH 3/4] media: iris: Return the real error when the m2m setup
 in iris_open fails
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
Message-Id: <20261203-iris-core-open-error-fixes-v1-3-c932ddcee73a@oss.qualcomm.com>
References: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
In-Reply-To: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796293340; l=1482;
 i=gourav.kumar@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=kXDL/JcQTjGEmNGjdRmyJulj2/VzxZig9vNyDTYsJ1M=;
 b=hf1tybPQ1KigrlLTva4JUYo7wFi72QqP1BGrE68zbVuvE5yPhoIsQWgtugFszT5V1axsJSpwl
 CLq9kQxYSa/CtyqZOYhhxsjya8PHcKLSGhly1Cls/VpWXRAYmhkOBbm
X-Developer-Key: i=gourav.kumar@oss.qualcomm.com; a=ed25519;
 pk=pp/OfJjGYucjyEYKqArAaVDesbfWZ44Dom+QtAdDZ8E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MSBTYWx0ZWRfXymANc6aXKy3t
 Ig8VRndqaDt+gmf0Koc/OUlrUwUhYuH76+ddUwAxr73jJQT6pMriwzalK3FsiVqZEMwI5Xn4XDx
 Bb3J2uKz4KmhE/SVYLHpYIqZwbl8osb1hU2e9RYLY45Q717ZyfXnE08gxpMOSUWfCjSnwG9yncq
 X1yLYeL+I3zpm0Lr1AUf1ERTmJ81RLHx6taLqmYbfAYvLmBVcfyGYryQ/zpiPQ5I0ljC433c1qQ
 5Pp4+oMnkb+PuYzIRaQXq8BUTiS1a5WwIZWnOnDTiUs5DrrSWgS+MmmJUYwmM1y6rT2F0Oh0510
 k6ALFDvveq99qMXzMXaFp22QGpr1yBoNT9ciu9XjhResbWwCle0qGvF3wEiiD51kfQuBhnpqO42
 QCjQQ3HOdS6cQDAGVJfXffmShic76kHhABraTryHE/kDqr9QzwXMcVIxi8K2mrY6t9EzrLUZ2MU
 wWEe4OF6OQJthrNM5Hw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MSBTYWx0ZWRfX6inqHDjd5xUW
 aczYTx+lH04jbaIOIJLLsrfHe9owS56SSmvLWB2KFLr3WSFIJ9r33bqAZQyhe++jJWy8l/BW0Hl
 sLOIeBAD12XvlL/R4dBSSLvOvJKgyQc=
X-Proofpoint-ORIG-GUID: 6UVyecFrBckPGASQAMGEf5u23eCPTp2I
X-Proofpoint-GUID: 6UVyecFrBckPGASQAMGEf5u23eCPTp2I
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b1142f4 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=FYjA5w2XPjueDDeaJRkA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030041

Creating the m2m device and context returns an ERR_PTR() carrying the
reason for the failure, but open replaces it with -EINVAL. User space
therefore cannot tell an out-of-memory condition from an invalid
request, and may treat a transient failure as a programming error.

Neither function returns NULL, so use IS_ERR() instead of
IS_ERR_OR_NULL() and return the error from the pointer.

Cc: stable@vger.kernel.org
Fixes: fa186c97e3d2 ("media: iris: implement iris v4l2 file ops")
Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_vidc.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_vidc.c b/drivers/media/platform/qcom/iris/iris_vidc.c
index b99375d7138cf..e7e58790375f8 100644
--- a/drivers/media/platform/qcom/iris/iris_vidc.c
+++ b/drivers/media/platform/qcom/iris/iris_vidc.c
@@ -205,14 +205,14 @@ int iris_open(struct file *filp)
 	iris_v4l2_fh_init(inst, filp);
 
 	inst->m2m_dev = v4l2_m2m_init(&iris_m2m_ops);
-	if (IS_ERR_OR_NULL(inst->m2m_dev)) {
-		ret = -EINVAL;
+	if (IS_ERR(inst->m2m_dev)) {
+		ret = PTR_ERR(inst->m2m_dev);
 		goto fail_v4l2_fh_deinit;
 	}
 
 	inst->m2m_ctx = v4l2_m2m_ctx_init(inst->m2m_dev, inst, iris_m2m_queue_init);
-	if (IS_ERR_OR_NULL(inst->m2m_ctx)) {
-		ret = -EINVAL;
+	if (IS_ERR(inst->m2m_ctx)) {
+		ret = PTR_ERR(inst->m2m_ctx);
 		goto fail_m2m_release;
 	}
 

-- 
2.34.1

