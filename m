Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294235;
	b=aU+jKaNFesaU3KkouM2yboEn/wdIroqHezU6NleJQ2c6K7m3q29wzPnoSn+zJ6L+Egxi
	 i3WGCIFc8uRMsp1N/Odt67Hyn6Q/KB8simW9A9HzZ3dBM2NK/Om7mKvbin9LBylJL4Fy6
	 HsSoRUmoQGFcwlzsZxo3GzYqJSoKMU17FLX65E+c31ccS3p9TvC2mq5MgyQOSTW4TUkDF
	 MTK7JSNmDRuo0T2/j3aJMI6Yeqp+Vc+qWaVn+3qZv2dQeH7PBB2zYtSzpbQNYt/yZwM45
	 EUo2sAfi85p62R6ZARHeAVGCKfnwmr3m4ncLUacCMxh8JA4Qt25jdbu5hfO1lXFEBVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294235;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=71U4UvGJYpXyt3jjK05rrhurBh4olru/b6+0RHqNbKQ=;
	b=s+rB7k3sSU7+Q8V0NPjeRlltBO8sNrArKr79FhCZjRgw0eWATJdInfBRG/7cSsG28kKF
	 gAb1/wWHX2TpTvY0prG8vMOXTVNOs1uy8Rk8FGE17HBXL8oxJxk1U4EVFcwhkzWS33GqB
	 dRwhwKqAUR0zLHTBF14XO9267NYthgZOcMLjKOTuVhqaoS/PZ3ntxElhuAVAmn6qWaIVt
	 oBQKvYw2pS+LJFq6/5rY1RcdvfpMzF56Jha5oMVRk7SIAhTY+TzizCCFoEfghR6+54Mc6
	 rPKoG4hQThG3YRP3Aqd6wnFPPB/Zl+xCjnLJbqoB/8yx2fgJwpTrUpMeYMFeAJyeLhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Th6XhCMn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TFj1poCx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2949606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:37:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2949606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Th6XhCMn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TFj1poCx
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AG73Y1873627
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 10:37:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	71U4UvGJYpXyt3jjK05rrhurBh4olru/b6+0RHqNbKQ=; b=Th6XhCMnTRBljtFp
	g+/oipY3iNjMy9LdQjO9ar0Df8iBJeuWCBWf9eYv8hc2MUFowv6T+/voJ/irAu4m
	Wut4el+O3OrTskHHHREz5611nIDTXTiC+dkmcVC+Q9ch5xktE9Hsp24kaPbscmVZ
	LzcRZIBXxUvHn8cEoTsSyIhMnq7DUD4i8FO7Kt0idbhIaxLbwfqRvWOQvpiIyujq
	do9Uk/+QHcV1YSDt1IFNu1VQ1ozuIza+xTOCveUe0ALH3VAMgz+QRxPOd+lhf15d
	2J/2lsPBZIf8kQ/7+vNkbmEI5IKykAapJbVg+/RL1Iw1h7z1fLog756MIa3zYPtk
	kpv7cw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f28ycn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:37:14 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8a08903566dso663232b3a.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:37:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796294233; x=1796899033; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=71U4UvGJYpXyt3jjK05rrhurBh4olru/b6+0RHqNbKQ=;
        b=TFj1poCxF2mEN1RlXB9T2y1Uu7kzSNbtD1FJHLPSJTMB6MIE7dcSEAHY4D8gLnfwCR
         NWwAN/wo0Ng2AU81KFTN8SwK4gyUROcZJJzNMFvZWV/fn81f/LUQWLztMmh/iykWJLoh
         mP1gOsyHxMpSe3d4IE97ZwIo4LxG9ZyPQK7YYbhch3p5w8/VGW0K8JJenAaY/bt/lkOz
         BW5IhVBLviBxdEpk6Fv1Ay5CbK4wRvcZn2O8Vh37pR7PJ09Y0HZ8u8Fq6AzMfeVrOIpm
         rDRSheAWkQW1JahanVpQiEN+ODv/B5SWBsIs6P7m5hDmFvFFBXStn+HmlwHcm4vGzOEY
         XikA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294233; x=1796899033;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=71U4UvGJYpXyt3jjK05rrhurBh4olru/b6+0RHqNbKQ=;
        b=VXKZ2a35dAM8e/cJn1xmhe9fhPp4XeRuRzDG3D1593wdrTsd/pSz5/o/lub1boVwJH
         s2DzbaNDJvf7guXbDgHRXgHuNlaNHSSMBecrKtac3EdkU2W2OT+FzalrQMmhRteIrfZ+
         22kxZnXPvJZr1T5okcsque2txox+UIQyNMTjJsUDkD3JXvjetN/HFF/P+fVvpiSLTUTZ
         Fj+urtzwhTi6pq89TZSPD2tnqV45ZPWeTBczI9e9LDhjHK88ZQ2FbgWLaPeHcEaa3wDq
         SD6td6Nvi7X63fcUvbbru/qSJsRVkEa9LYnH2jAiX743bDONoCoefjnnSbq31/JvbYZg
         U7OQ==
X-Forwarded-Encrypted: i=1; AL+hErEeXM1GMGNTQ6IyRkEac8OSemJrkMNUCrqOPm3n0794QyR/GWnAALJqu4ixIjZtdHln6GnRaB8UAa5s5Kc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+eO1XWrkAspvmDOiNjvvUNTuaaqhlKa5GJCwsS0bx6wHjOutMa
	eRCh/VdSamqT0Y3sBfDUFJUVBoXE4+LH9vP8kp7yFQXas9rJZ9K3XxMxJZQPFWO5yH8b8hvS0MI
	yx0pXbghezkfq7FlxHNDi7lP2WtvVOv3IIwlLSvaNhyHFHUvCyiX6P1UigmLxxI7rP3M=
X-Gm-Gg: AZFdTZeuqYzluT/6Zza4I6rkmok3/C6lA+RW91cbRfF+E+4+Vy0M1VXzA6hDFg6aIYy
	AF9of2TRctTr54yybkd4mFpNSOHKsS6998Rt328MIKOfNod9XpghEiG5Oj/Jjs7Jc6BKH46/O9W
	IdhQTAjc0q2APx40Js6Ozdsj9jTa7iCiVQqWxuH1rxVwFVo6oxp3wd+UuGLHf6EGvuVxsOM6Xp6
	Zsgsy0QJKRrSHFgWCSB+UBIRebVSnnGkLcUI9URfMe1aBZBuJOsIavhwLu4d2s4povAf+Uu2dUn
	b6QdvQWuudpkMFYKfJbeiqScqPYiq5fYqY+fx/TqcE/9U75+nGCiN2EJk+mOaGQ7r5Ux9QKhFJ/
	L4QrBPYL9NWkeCAjIcrL51+2aiFlDHLUz7h91gog+fWhTCgfqEu0ryBpLbkU8Bg43+U0Xt/50PI
	gg
X-Received: by 2002:a05:6300:6710:b0:40a:55aa:5ef1 with SMTP id adf61e73a8af0-413f757d1ddmr1240894637.22.1796294233430;
        Thu, 03 Dec 2026 02:37:13 -0800 (PST)
X-Received: by 2002:a05:6300:6710:b0:40a:55aa:5ef1 with SMTP id adf61e73a8af0-413f757d1ddmr1240857637.22.1796294232931;
        Thu, 03 Dec 2026 02:37:12 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872951febsm23361403b3a.14.2026.12.03.02.37.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:37:12 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 16:06:14 +0530
Subject: [PATCH v4 04/10] dt-bindings: display/msm: qcom,sm8650-dpu: Add
 Qualcomm Nord Soc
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
Message-Id: <20261203-nord-drv-dt-v4-4-a899d23af07a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796294189; l=1016;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=XpmlXHAXMBqmX1oiOMHmWG9k7h7oWVdLII7Kj4Y9tE8=;
 b=8mKe0a+59kyNsJmMQpACa9Wn/y0qge+D+UxB8FhAd3/3jZ2sYDFyQ0jhs/vZlE9/r697+07cr
 eA1jNC1b/FIAFJBqLY6ktL6vuvd1tV4WBe0C9V4jL1zXe27IRmlK6f1
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX0cKbKDT2Rm4J
 Dda52HspPa0WZYLf/IY4p0KIKjxK4zLcu2oi3w7/lrGXFOmnsEAdMoacC80twbzE019bVMj1fQe
 Li72GaTtwVVTGGWKEGwiImTJpe1EfjOpuEnZchIM5cc/ja+FKizt+/X6+l0ePEbIsSU+nN4rPYd
 Z8YQDEVLrFikQxz8OsX4J8kolkt1Ly6caHKjuuAWkcjRgAQO/kJ+fjn4CSUio0iqv3BCgwwTgAj
 xOy5/jirKuQpl9Nyiw9Q5/V53Ev2oi77TY5Um7vl0LrNUbjxCPhsCy8KQ/NWe1A9QEfILE0R3qP
 m7tAvoRfNhiEUke+xd7KJ39jQQZpt+T75MFi0B5pZ3JRW4RimzXIcE6H0uhWGIFA29EQDyHxU72
 2ujtE/L2KRZ0CSTiW6lIAd/IixB0jiG058UzlXLYLZI9LsseRFXyqQpsbZyAenIufmOmZ51XuG1
 MYJA/7bNJngEtEtjzQw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX+qt0Sp691mnv
 xbvDnR/+AfYWlz9NejJ7OMOm9fvCbKjleszSrIkkSYfjso70TWyxgZF0ohZe5eq2N9KcA6Icvkk
 trJRlAnXjZrvyg3MxmyH/TsZY8T1TOs=
X-Proofpoint-ORIG-GUID: cAXLTrIRZemM_DI5y5ST7FR28HiHIaer
X-Proofpoint-GUID: cAXLTrIRZemM_DI5y5ST7FR28HiHIaer
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b11465a cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=lCWEfuFUYIIHy-HYLagA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030042

Add DPU (v12.1) for Qualcomm Nord SoC which has noticeable
differences against SM8750 (v12.0):
 - Added DSPP blocks
 - Added INTF6-INTF10 and removed INTF1,INTF2 and INF5
 - Added one more DP

Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml
index aa0cf0ec5b93..430fa02d18a7 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml
@@ -19,6 +19,7 @@ properties:
           - qcom,glymur-dpu
           - qcom,kaanapali-dpu
           - qcom,milos-dpu
+          - qcom,nord-dpu
           - qcom,sa8775p-dpu
           - qcom,sm8650-dpu
           - qcom,sm8750-dpu

-- 
2.34.1

