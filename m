Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597378;
	b=pY8ANuoqewO8A7KidxwJLc/vX2WdMCfvy9uBMh3NmReZWuRvF8mKkv79ziqbTcJo29Wm
	 5oNY8Xl6fBgerNq+l+3Miv8CX7Qtjlw2I5oLmojww79ObrrN+963oWNc2SdAl+esbqb4i
	 YtBT4/YmSXYowX8W/0X9gVfaWvHU7cB4j8PcB0q3kzZfOcqr1FsHGOp8NRGTumGWHszcL
	 93zQeRD5/Fmhc8GnwOBYDxDYPhC9KgtYXORbhzO6x0KWYP9cw0597foOrYnwN0eS/USut
	 3+nW+PRhpkS+Niu+rHcoc0+W3RHjKBvoPMGZ4Jo3pxrUHWjPw+KSGB557Eak/zxk6yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597378;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=rUeOkPtktgWZllNODze8M6byIvMsptPSkoYUu4kSSgU=;
	b=cjQWGxYSo7iTkfmy4/wkz7nZSfZtgThsEhGl6CMcxHH52oYSRXiuL4FWi4uWXtT3sUon
	 XF7JRa1rHZP56zxuOeuJt3OWdltuYO0SyDBR1Xu57igP0jPGXqiftv505hZA+RnyYajA/
	 6whgDSFGn9b3NiVLByl/CU2/tvQKd3HC5I+C/MLFxz1DJbQixkMVEacFF5qwaBlPm9kFX
	 sG3eK8BZEt8FVFWY0kpWofyyllH12nHyg67YyFv7kcL93zPWxONzT3U3vNy9T5h2TEgcp
	 as4J/SlSOdRXTojXe4oiF46EWj2w+GvZURjwzTNGJ7b1XUp/h5RTLUWPBtbdXVavqfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XgLd9ksp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T+uPF1tR;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60A06606A333
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:36:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60A06606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XgLd9ksp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T+uPF1tR
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg4OF173459
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:36:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rUeOkPtktgWZllNODze8M6byIvMsptPSkoYUu4kSSgU=; b=XgLd9kspTgp+B6xO
	fFz92Nde02KXfw7FQ2UcnyYwqnxOna+bpPzH/FQbj1A7RtMmFKPhWkixO6J7PeFW
	Es2X0TQS+2bqCPGaLqQhjv4Cmg8rJt8LqHGEzznPfCOEK5+/Xbiiz4pe4ymIxfZf
	EYmdKIqpb7WtJiZrAaibBii1rPLpzfW9X+pLSN3kyG5fenZBGJHtjjFejPolZ2Po
	xfPQQjadnrQlSoEHeYfbHDAL59fIpzD/E93u88DOiaExfkUqZaW3wwYhTcs4mY3c
	53iQt/9tpEEkDF1bNw7EciITmhkrf2tdKciv1736SAvK8Y8T7b/2HtmvlxGts/Ev
	5bOakA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90vsv3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:36:17 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b92ffca1d0so1727698a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:36:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797597377; x=1798202177; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rUeOkPtktgWZllNODze8M6byIvMsptPSkoYUu4kSSgU=;
        b=T+uPF1tRmXLKgwo+DcOGKZzH5xImaK/2a1O8m0Pz+DNzoILwszGUopQ6ZfBf+8A51t
         Cuc+WMvRX4uEvCFhYzloynGVD5IyB6J72xIXeUxLl7Bce8SkwcCM+Gu/Q61VNfcIfFZp
         PCcadLOCMXnO1dVkkYXtiDFLouRuSsTBBd32Sv4j/4X2rP02Tw58sMCY15H3PhI6JAFD
         QQVo/4YsXDltJKg+o1eDP8vCiBMpNJ553dhu8i5oaohFMjEBCtUiPsxT2AWp1y1lHSEN
         dLWb+LCVIR+Sid9ZUZGAMn5voF1J6zoK9XGQl5wFIwNESt1mqHOvhpPfqjnSAQBTuNtO
         Z98w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597377; x=1798202177;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rUeOkPtktgWZllNODze8M6byIvMsptPSkoYUu4kSSgU=;
        b=FGNXJDBVOCq6aKgL61Udzhlr7FDLdeBSgVtdjB3BPB61qf0Lct9l0JPzc1T/TdVWym
         La5QHvX5AmAbtAS6x37iyui3oOUmTlpV+LO0J0DdmA2j8YlCberFV9tn8l3lUjyAiH9F
         7wDZuTQTphsH4DSlNjeNms58g5l8e0YePr1WnmX0IlQFXTaclD35BFnnhxx7UbZVdx7G
         Ozv7/ljuOIYvhXrn5SOK3/nFoRUMYK+tjB2oJ+lPXgvpWgNAqO0DveeV8QTYPV3ou1oR
         LYWwDyGIWqdnPdH76sks5xKbJIFxTv9JRiPeqD6vIJ64MnIndpYFIZ5HrmARkf3sKP0f
         559Q==
X-Forwarded-Encrypted: i=1; AL+hErEtZGLCma9iwzdjyKlNQEdLtXzfwHyU1Pl9eMnapU3V1p9CEAC/YASVeO/7LEBli3i1PWP6KY7PXCzq8OA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdxAG8QI7FYIBrGigxstLL3CAXiUx87O6h4WKDxvgx/dt7oOh+
	27VzzoSNlHUKFzjV/8ee6mUIZZZ2RQbBnNHOubiloHARJa6x/MIw2MioiywUjkDxcV8f6TBmNYo
	4UJeppUmwhw/wamluKQXRA8fzUcRuX3CIhwldQ2bEQCv1lcMEiXTwddv+5IIF7uwAbw6ML0ZRmN
	8=
X-Gm-Gg: AZFdTZd44I0loGYkp1oj5y+s69CmwQbnXnRhCMbHcTqCqk56xlaRbWMVWiph/pPUGv/
	FnZBpQhoLPeszWzJ3JnICm+kzXlHRSpyRwQMJ07rQGTCmD0flr8qigVGfDFQgz9bOT05m99WwxA
	Q1VCLeq+lUz068U/eQ6qdV8Z2qFV9L4Pma/4H5pnKDAkrAUUvVT4mUVTNkLvPqmqXOV0yM9mWto
	PbIxD/PJKb31wz+KT8vaubzBO71x7fF4Rx16wRr+YiqUS4FJJm65vHjmayB7+y9xUup+7YCyFpg
	PiG8OEENLNkO/QfIrLuEFRrrlu+Eg8puKcF6Wi8kqDXNs295dPNhfHJLvkxRVmxK7etuB/Z+QX1
	FKt7BmPPXxoLNCMMzu+hnrl6XkwbTXHYopmWwVF40WPtAZazeuYNtCGVWG90kL0c7DhnkvzqQcA
	xUqM8wQyhcaUw=
X-Received: by 2002:a17:90b:48d0:b0:3b4:393:452a with SMTP id 98e67ed59e1d1-3b9701fbfdamr3525428a91.23.1797597376753;
        Fri, 18 Dec 2026 04:36:16 -0800 (PST)
X-Received: by 2002:a17:90b:48d0:b0:3b4:393:452a with SMTP id 98e67ed59e1d1-3b9701fbfdamr3525384a91.23.1797597376140;
        Fri, 18 Dec 2026 04:36:16 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78dfsm21599067a91.5.2026.12.18.04.36.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:36:15 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:05:38 +0530
Subject: [PATCH v6 03/10] dt-bindings: display/msm: qcom,sm8650-dpu: Add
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
Message-Id: <20261218-nord-drv-dt-v6-3-ee40272a9c80@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
In-Reply-To: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797597341; l=1033;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=97GWNP4IQ7JtTDZlSHIiENcj1pqRVEarHw2QvPKT/b4=;
 b=vWZ0NdCD4rhYu1UVY7bJSMcJQHwT3IuVq+xs8xoP9oBp1u6NZ8OkUki0j3ubH25BPL/g3SlD6
 x1FUp4cOHhBD/OItgCgyoxLc4eEM7SKb1f9y9uB62jSGpi6BRM6aLxV
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-ORIG-GUID: gh6i6Ghy6vNZERtpAX2OYEQd-E7dTDKO
X-Proofpoint-GUID: gh6i6Ghy6vNZERtpAX2OYEQd-E7dTDKO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX7QIONGmn+RGj
 xVzr3wZ5WaMTELTWXxvaf95+b/WR/CgYDueIz4nzM6UYe/OvTuAlR6UxeVO30RQiz88FPecbNL0
 AxKlEs1/74xCD1En2jIBHWsNWJi3/OCPwrQdHU+27ElraoDYcP6Z1kVAIawa+fdA4wG2tDHoVXh
 amNqMzGQ/6v49e8wdFNp+bpBdCpVnUsYv1z1DQT/dol/UBC9H1deHUZk/4qZ0qqoxhQbafWRxtR
 rrn42s5wQe2q9bKhz1MOdRXEnSsTdgs0+PAAV0oT2Jm8+biTqdvT8L9RPYou6M83NaQJO+cWdEt
 JbTLuk1ovxbC17kElY/Ae1Qhjza2whPaH0fGLoFNOCSlE3Jjfhu2UJzpzVi9Fce7pCsTkYKwnTu
 h7o8V9px49rqWPboIrYMCHlFIUUZV+V5Sb9/rK8YPYX1UM9hZX+sAO1qBoH+ISZDXxV/9XupuTv
 jJMHKiQ3kp/f+Om+9lQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfXxrQdbPk+nGxG
 Y2HQsB4gfNcylU/9u7F0nbVWFp5El6+oiKdgronD9SvhN2PeTRO4ndBYLWDPq9tWxvtNccEHgtF
 a1uRn6PV9wucDuoYtqTzN4Rj00UnJ7E=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b2528c1 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=N1C_6yC1a-OohJVF11cA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180050

Add DPU (v12.1) for Qualcomm Nord SoC which has noticeable
differences against SM8750 (v12.0):
 - Added additional DSPP blocks
 - Added INTF_6-INTF_10 and removed INTF_1,INTF_2 and INTF_5
 - Added one more DP

Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml
index fc19bedfbc0a..a77d3b887fa6 100644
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

