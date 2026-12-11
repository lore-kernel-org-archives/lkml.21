Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986469;
	b=G8PJwHZH5WEtmXS/Uy/5ezYdifDk8odV7dxtgthJMPdofvoBWvtIJWbKA7fpglOHgxki
	 Hvdlly4ZY55+xi0/04E5EzCmUfYYwiffTtoAZ2Cx+8UQyBOhlFTGbwv6uoVX2Qdw0f9XO
	 Ap7rpdnqo0vksWeSvYc7WQI1Qo3HRL7a5Y+ckl3HTeGUVUGJ2RcfMg4VM8B8piIvb3On9
	 IXEiJwMmnWGpPe2Yj3ovWOWdg6Y0Y5LQ3dIcD6CcVkuE1qY33t47Umzo6IEidyUEtN4rv
	 MDvFJQih4yj7qN+U8bzl5VP4KfH/tX8fmz5EO58MGZ7L5rizL0fmEfUC/8gjB2YcuKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986469;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9Te0mIITrE2nxRAgGhOD0nyZO+lP1z6RqhdxAMrbouw=;
	b=vvWQHQo/Lw5Jzb8Oz+CAjf6uJyA3dPpgEv17G76Sl6Uj9VklUCsA3Zg40H/qgPjsvfhF
	 KUFyvJkQxqC+EByQoPQ5LjrxbzxtgJuDmM1OGX0Rt2A3e6R1Z6y4P/zDv3Rd2S+cl9t9c
	 DIhIWs0nMYMnN16AjC0tMsbE3/gVu4E0d/AAu8HYJnC4GdpEMxz43MTjcLJ68yPng0uTU
	 olLxowV4Tz2bmTe9TWR+zxBkC40IoI/YrUvIuTwr1hkcG0/FpsC4iMoaP15mka/MNoEjs
	 bRbTSAkM/7Hy9dkHz+1o0fijYiOi75qhiIb3hfLXY3e/iVc5P7n/ZP2YOnN8uMUxnhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XblhKLnR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XRFcwnJh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CE38606A336
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:54:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CE38606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XblhKLnR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XRFcwnJh
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p8R61473736
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:54:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9Te0mIITrE2nxRAgGhOD0nyZO+lP1z6RqhdxAMrbouw=; b=XblhKLnR5F6J36g4
	yD/17u1ptuNOivGfpbCAALiLVbRpRPoroDXmTLKwjiWAQg+/Hop5Voh/Vixna/Bw
	8YWuUhCLhK1OrHClcNqhltiU7k45Z9kGpw6IbXnNHtphljRtmXUY0Y1sNr/w+hC5
	ppFQULbakayvwzNqU8fY+jl8DA99QlQMBqzvgXYL5nMEl/utyNFltrbi/db9dWir
	J7DuARLRnFYWSx8vYERnLqhxLgH5P14IXujHyXRsxElY33ffEBmzZu/ImdJVa3sQ
	lfbxnZHJUocyIE9DikFrCrNgH9Ih5jHzS0EY2dHAlCJGN1ZKYCz6RA0av3LiSGXa
	jp1zIw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf0xwk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:54:28 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f1426c0ee8so12880675ad.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:54:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986468; x=1797591268; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Te0mIITrE2nxRAgGhOD0nyZO+lP1z6RqhdxAMrbouw=;
        b=XRFcwnJhI8keP6oCqBfGCqqq2Fed7N2EkjyJ+18lzoZdvlouNR8cBy22wTiKx6NeRS
         pfauGQWUbVX1xfvc3RjGKu68mAI5RXXxJYeRZkCtxms7rMPQmtOf2cXN4pGcI5UKih9n
         3hos5B4o69474l7v9+rOyhp0sPRBwdbUYrzRAscenu7c9gPwEIWEDO3tz4CCAD3UUkLP
         Pd1Y6wl5ltJ/lP3snn3RjAZ32p7EuIsgf4JDCzYnU0BLRmELV7GoDPUJ/4m+RXjBlBP+
         mEHBuGF0mZOf5Yv+sa0/Ed0aECMRxGV43ZR420x0GzMNc4F4b4cJClYY+x7khEcjkq5s
         3S/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986468; x=1797591268;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Te0mIITrE2nxRAgGhOD0nyZO+lP1z6RqhdxAMrbouw=;
        b=y3+J40WMmdxK5vqjzdOBYK+a7IsLZA5yO5AbcMNSrXqok2Wy+yzAATcFhxJ06+BR8T
         GQeNYstCdSHczxb3zL5zMBIxXpxpqlAVOUMVDJOWfOldSk3eX4ieEPPvuhoHSfqcKnCU
         eeFH+FIA2EoveN85FTf6wODfxlvsMYD4EnVVw+NAXWO1TqNVa4CRJl4BRlz6trUbU439
         JmRVN8Q4k7eGxWM8m0ynazJsYl+rPd7LPZXIoyzdwa+wdFFeqLNKrPpDlwyCTqTZ6i0w
         KOzy/D0tpiYnwEsbBdiF66ZSJLq8FInA/YST4y1MxQOEL2igAw2nXrlpWRFx27f2sIXG
         JCxg==
X-Forwarded-Encrypted: i=1; AL+hErGcR28RwKj1JzMjX9fYDMZWuXOuwx6Tz8/bNjqOsNYC476ViS829QrpKpKF+ZVQ6CbIXhOxkMOz+B1xcBQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uETHes+z5Y9IvyzC5bGSHCWzWx+PQi/mhWs2o3dAVdv+P7cWaHh
	uEXO1gabclxNGmqlJq+Kg3XgbGhlftUR1BcGdidbXv+4uljUzc5OmtzBOpMJwEItmz++yOPibGd
	XBupsZ+pnV7rwb5Ax4AlsaLlyrPpekGF99kN2lkoisf2jqKfvQvc/floBzjNDtHcv5ok=
X-Gm-Gg: AZFdTZesUqgj3RkSPIUP9o1RBd2TrLhTqGpVScrILZlcYv5tj/CFxyAxDgkn+4NExVg
	GKDExyZzSlKTYDYWQPsQyWTHrlyBG0ZaOPyfqZxE+tg6YH3hzIRigYeLAhm7FwCZ8F+wbGGL8w8
	jEtK7NoIFlMUEtw8CX0spHZI0qaF8E60qSJn2cHVGgUpQUeoBMEw9fZ20s4lQpeyxpA3D8ZCFwx
	UzKWy4xppmvTq9m/pREUrP9xQGxT+zaPYpclFdinwLuDujUilrMjc9jsWlVeMML+D7ixvt1Nzz/
	4xhluicWejbz9dTO3kSBv80IUGf+TTG+I9dTeavPCOFeQopcx2CsZYXHOwdYUio3t+zPPxR+N0x
	ujEYwW2F/Kv9p+NmgqW4sIMoXeFlr3C2exD06K7LtI9l7jpUXkfL28tJhQsHu9E02T4cUDFsmhK
	Y=
X-Received: by 2002:a17:90b:4d0a:b0:3b3:fc1f:a5ba with SMTP id 98e67ed59e1d1-3b8ba8281f0mr1773797a91.44.1796986467635;
        Fri, 11 Dec 2026 02:54:27 -0800 (PST)
X-Received: by 2002:a17:90b:4d0a:b0:3b3:fc1f:a5ba with SMTP id 98e67ed59e1d1-3b8ba8281f0mr1773754a91.44.1796986467151;
        Fri, 11 Dec 2026 02:54:27 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d8c3csm3079962a91.10.2026.12.11.02.54.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:54:26 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:23:47 +0530
Subject: [PATCH v5 03/10] dt-bindings: display/msm: qcom,sm8650-dpu: Add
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
Message-Id: <20261211-nord-drv-dt-v5-3-e33a86730caa@oss.qualcomm.com>
References: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
In-Reply-To: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796986433; l=1032;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=eO/TJnZ2SIk/YJneXgxGAEfprr0DLuOEP6u+lHuvGFU=;
 b=OlX3DaQkR7kRGIUmvsO4COe8A6tjCgLpPxs+nbJqvU2NFBwbe70NiR3pwBlOcfW0jLiUxVhJy
 smy2jqy2JjjC3mVwX8+xEAlhHmcti6SQL6oUj3LqIoiehmpipnJFUFl
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX4vAUn6XvA9MZ
 tW8piqPcbR1VNIOxc3ByzGSNTZyUjGhEw6u1Bil04NfQIf+EeXIWwvA8zY7oQdXvQ7uLrBk/mOM
 +rRMWazhWcLp5W1nahkjIvynevcBibo=
X-Proofpoint-ORIG-GUID: 08kQwXlixEthhdgH08bINsIvtikmP6uM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfXyLmv9YFh7hQc
 bCkSNzMcmwjFMaVhEueEdiqKOXc6EilWo4CrOjX3kWVs3U7A09ActPGNyUNGAtJjX2/biRLmJa7
 /oDb1crhgV8mArjZrz3FINtHxamswrNt53jlInaesBSvAdbr/pXJnnWgQMV2E8VnPFmWdixNA6v
 1NBHv0WPBxPAUDu4gGouiiatRcmaiusftiikPYYla7rXHmWzd1sXYUAo9x8oOXw3dyp93FE58Sd
 HCwIw2/swXpMJYNs0h05o3q3SOhzPiOSM17z7C2zoyw5cBmMsWaMngNMwvHudv91aRY2SkS9CdO
 RO2I0L9q8iECOKjRR8qCgxqo3Gx2+ariEoCA61dcJOowdYnPe5BGN7iiQ3OVqvuum/YCS4llYJv
 sibLCczNlG434MGZH+O7OerPPbWNiiWzBMuo6VUitZQVUMvxYkp16r+DEXrhizJtRLf44nA0pHj
 Ptnv3ryUdrqTqENVDHg==
X-Proofpoint-GUID: 08kQwXlixEthhdgH08bINsIvtikmP6uM
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1bd664 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=N1C_6yC1a-OohJVF11cA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043

Add DPU (v12.1) for Qualcomm Nord SoC which has noticeable
differences against SM8750 (v12.0):
 - Added additional DSPP blocks
 - Added INTF_6-INTF_10 and removed INTF_1,INTF_2 and INF_5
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

