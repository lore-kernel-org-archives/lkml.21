Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294217;
	b=I+g2xpc1A0Y59Rap/y24pvTyONiNQFzboy0yz32Z/Nft//4pX/DkrmiyxkTeNLaBw+2z
	 NqEQL5YyRcM5+MkS0pUFLonnlj+/UIXJYAPBukJcShlO/NtcoeWZTncEqa4QoYThpT2AZ
	 ifDyXrJpIQmGhjoaYcpAZUQWjTYA0vEh/A85cp+zgyDLcp/xvGS2FHOFG7j5nZUeaggqH
	 pELvxfiFYz1jmh/I5gRRWiK9XIeUK2cFLde3m/v7hpdVN2mPs8HRT1+/8Ir2nNk7Dqc1p
	 s7h2hlHxkvn2iG5JLd+8l+05JVcW9kDsW9KsP0lpVsHuvDsNZeCV1XPrh6zRCznppBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294217;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wxmbv859QlUkZ2hNyXj+/fTcvcAf0WWcoLhssMvn1rQ=;
	b=CLFUkKxZurlf1wHKZ6b7XD0dakZF2ftEYpRRUdmDhPhT77XbKvPq/pgWoa9GoSO/VNwC
	 HJat+/Bp3FaWBXNuiy3AGYcNDLlSsggZBo53hRX9bfluv5tW0KPkdDfYWW4nw9cnJS6IT
	 DPQXZtccBGvRT+e2usXXPgYwhfZzJNFHPTnQpWJ32O0MEYjpoO+zla+IvwDT6pqz6abYo
	 lOdOYufiS+eFOe20aUi+yPiaih/WnURdO0gc8nY8+jeXw+p2sHtwCPYY5pIK+8IRwEuJ7
	 I3GbdWucylbK47GGgsjORkkTMLCe8h3w6ylFHfivwgF4epxagbwudB3uPdfhTRWARgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QdxrF85s;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lrqx6PfB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED9F606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:36:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ED9F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QdxrF85s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lrqx6PfB
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AG8pS3965854
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 10:36:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wxmbv859QlUkZ2hNyXj+/fTcvcAf0WWcoLhssMvn1rQ=; b=QdxrF85sXxP/ANeE
	rKMCx+62k3+O+jwhrv3wD3YmGIwm229FctXwykqqvHYY2sx6oYQzW+v2tmMf+zAM
	UkwHo5GOsX0wPrx2+gDa6w6J6flVx4GdYe8xLa8mTV32Fp3x5gPBtLfpGlNN6Jlu
	2qzYOTpdJsSkSZDEzd81Vy4P2pszRQtxtDqK03DLJNygWVqII7/h/FAArC0SGDD+
	jzHM4TQBph6HZsMaFeHJL8pzlmeQQBAfHafYP9pKaRZMP7fX26QAxgudGWoVNb7C
	HdmZbJTX47jjYZcGafvp+WegUR1Ss+wFXNAbvXBYUXMXVs/ewKLef9pvs+IfyIWM
	S+ONrA==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395h1g8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:36:56 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cde6bb2c56dso7661363a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:36:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796294216; x=1796899016; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wxmbv859QlUkZ2hNyXj+/fTcvcAf0WWcoLhssMvn1rQ=;
        b=Lrqx6PfBhXYcOlahEgosxyA6LiA//vZTFKNwY2wwzVcrfqitLTYDh2bK4Av09XQkps
         PUH+peAVSjV0P/5arFOvIDIoOiExORmAQNKAkctc837JAu3UpMxRJxtplDY9LPYSxYAd
         56TL6lSb6jwThwy1KWiYHB44gnTRwpNKd1UwHucDPqw2BJVSigyUO9uaD2MQpr9XgX8A
         DhhJ1qS0PB7xDyLVjNJ7tTr7OJ3M1F/ctL3J5djSB+8HE+Tx9n7lP7dRXh4GxB4jylQZ
         ygwbL6Kn7rE/kACCB/x5ij1SFi9sSMdt2paI+8dYL5BFGyyAPIfueDeXIgXVoFxSn28G
         mPTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294216; x=1796899016;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wxmbv859QlUkZ2hNyXj+/fTcvcAf0WWcoLhssMvn1rQ=;
        b=BYlzkTsrWcQjpprsXa88MBhTzOmE5w4vR5FVW+HGvPHN0Hrluih0fjc286gp79Iicp
         tKfweHLcJYmBjePXqINNToKo64Yb3a4UmPH0dJFfoOvqouUYsNd8Hq5p4ZLc2BhHpvoU
         brXcS4pCuwsEPaw2r9tRZnGN11ZTAvlJecs3383e16B5p8gaHJy9QhIBAaN3SHzKarv+
         Bw1m9z17wyXXRKfYEBASAATmSwpB1pT32XQiB6fL1bTf2ycGtOIXQJEJd1GOKkegTKsJ
         FjJpBi9cbmYrJPrEnubMSEiQz0oj4E8SYacU9lxBeOng0S3bzKa0IddA9bFxXT0eWUh8
         1bqw==
X-Forwarded-Encrypted: i=1; AL+hErFxgIVQs+kuBBvWpTlnvwBmqvAwTEfaionbVn0rkO23NF99xIVZe/4opLSpFGPXPlILK1AanML8tP1ET/s=@vger.kernel.org
X-Gm-Message-State: APuU4Z89AUe2dLJl3PtQg48gRh3GMGzqSMwUkSxfqBd+dvU1EZm9/S79
	0p6WOZTiIUkjEXUAhhS64hjAAFQvxV2VkGOyG+76yPv7e9vg55A9J0leKCl50770UvRv+vEmFDJ
	UrenG+VYGHRtbZWO5f1Uz9ptFqkfvU6Z4s1xDvza5VprPAuSYC+/2nBmlMhtzJjAZ770=
X-Gm-Gg: AZFdTZc45pg8xAGmkqmMpjFfQU0ZE3bgKYRYdbYWD5PNZYWhE+bJlSsVRuEcUUyGO38
	RXifvW7IeRjRObOwuCVkBVrP3P5f95A8d6nPvkJWGLRGVKeL1ttu0l5endb10gj+tU89lZwHIMI
	kDUIIzgmNqXX7iuX4nGzwXbRrQbqFd7Cb9LoXAyYdS0uyZLeWkN9ghDqCtSa3iCB3nl63JJ21NP
	H87y+6e30QhIsvKhI/KcT+z74CVvoV7ZGSDd7k6SVc4Dd2dac+KFrzhkc/UgBqpb66H89RRcIUj
	/AlOCXcnexYGUFO6nbwGpA185cwauvxIG7NEGYqfFid7i2SDa8ngmfshLX8i2yyQ0GL+qkY9TJA
	4QmC/4BizPtis6pUjlvBAsdFfqD0oM2Q3kqA5XhKfRiluDzKRcmp++RvZVAsJUEM9lB/btdv+gv
	F9
X-Received: by 2002:a05:6a21:7484:b0:3fa:a265:c974 with SMTP id adf61e73a8af0-4014d1593c7mr44458329637.35.1796294216116;
        Thu, 03 Dec 2026 02:36:56 -0800 (PST)
X-Received: by 2002:a05:6a21:7484:b0:3fa:a265:c974 with SMTP id adf61e73a8af0-4014d1593c7mr44458300637.35.1796294215619;
        Thu, 03 Dec 2026 02:36:55 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872951febsm23361403b3a.14.2026.12.03.02.36.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:36:55 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 16:06:12 +0530
Subject: [PATCH v4 02/10] dt-bindings: display: msm: dp-controller:
 Document Nord DisplayPort Controller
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
Message-Id: <20261203-nord-drv-dt-v4-2-a899d23af07a@oss.qualcomm.com>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
In-Reply-To: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796294189; l=896;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=qoLsula9OU7Li8/jIy5V+B+v5ScALXuGDHJ4z/HtcXc=;
 b=pM53Sl4/EnUPqHG5GnurTqah0qz1RJPhPAvoYQqdZhBWhwyacNbSa2Zf12wpWMbeXIN9qQAWk
 hl8Ju9z4j/YAPnSlBDqcx3uEUc85cdiWWeeorfj1BaxTff8jsYCnIPl
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b114648 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=lCWEfuFUYIIHy-HYLagA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX2DzM58mRMuuA
 vZrXWLSiUFLN40wtKyzfgf1euciri7x3ANoWDRimVEAKGZ7MPznjJwH6AIrHMjF1DHUayZ7rqT9
 sTLT3PDL0zzQ71ZWQPDE1Ys4irz/FoQmtltGm1yW25CcDD5l+jTX6hDQzR9c6BxpvgYLmwDKzi2
 4BnEZvPlHnOR8DIUu4K9AqbKo75MAHi2AG4eX7hZwwi6QqZOgj1ln2U5mA1vREPPqV+RYImgMIw
 D0wnr8kVyOeyijcQlBTOYO0hNMbFbRuIaLDYjSIJ3AABSDCsRHjGXOyJ2QYtWnoD3JbgSC5mz78
 cVAkLSXQu0b0cgveV7e0FBahCAE9LzRY2wOAS+/1TL0MF10AbomtQIQGeVDqLDK4DPVM5BoPRSr
 JAABgD7FIxLo1gmnIrIujD+PJ9YpmKOtsj3CgKULRmS7UmBt+Mo+B41joQczcDCsdSdQpkhYtbq
 7bhgkgSwGO4kIl0SX1Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfXzPBFbdO0q9+J
 iGFEoahaLrDoJ+UMOV41ZkAwP6DzX0ai4JDul4zFASBMOo/1YEI+JVd5KlnKFtWEWl0xLeBE9Tz
 SMmt1Ne6bM2Z0bE5xg4sxSgWb+2/2/s=
X-Proofpoint-ORIG-GUID: c1qoZH3p4Jxa89qIiqTzpMqqDhTpnuQ-
X-Proofpoint-GUID: c1qoZH3p4Jxa89qIiqTzpMqqDhTpnuQ-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030042

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Nord's DP controller is compatible with SA8775P in terms of register
layout and clocks. Add qcom,nord-dp to the sa8775p-dp fallback group.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/display/msm/dp-controller.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/display/msm/dp-controller.yaml b/Documentation/devicetree/bindings/display/msm/dp-controller.yaml
index 094a6383bb77..703971a506be 100644
--- a/Documentation/devicetree/bindings/display/msm/dp-controller.yaml
+++ b/Documentation/devicetree/bindings/display/msm/dp-controller.yaml
@@ -34,6 +34,7 @@ properties:
 
       - items:
           - enum:
+              - qcom,nord-dp
               - qcom,qcs8300-dp
           - const: qcom,sa8775p-dp
 

-- 
2.34.1

