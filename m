Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798676245;
	b=aj3dMzGCSq9DK1+PG1ZvDAXjCl6urLsYkGtfvh11ZD4lRLb071LFGQulxjNfi6z29Ay6
	 AKHVLXRzTo1fsrdzTH9ktUCSGIjL+4QbtCVQkXAWMtXIBsuSACJlhh2XlNI5tT+4+rIBV
	 tDcr/kN7bMm5dt02csrkdpZO0iipgM7Wn28+9u/9vz2R1KFxGF9HSzdBTOp3EnhHYRqiF
	 r6EFJV7GO8F75HIIpLkg3SMeARXMLMZLTV9p9inHyP8pahizGJKefQNCqGq8CsUcvVDwr
	 rwQrJ6Br24knaeM4frtcYsGxS3gxkxkCQf2Gpy/s26zQYKDMgz0BidD77PIGArL+FVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798676245;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PbEY8+U5fAK7gdqTzismfQarjmxp4I0xxZI9lI4Usac=;
	b=FWaOJkSoO5HS4f0x36lwWJ43H6S0tUhBF+3dquhKatEIF5EwtGOwHq1wL8hgbGesLSYU
	 iO+eZnFZg8ppdJzr1UNWBqrasPXZdLaOGwarAdNN514vTeaWVrGOles3GFXJeuafcR711
	 0oFab0VhWTmW34o8+9AfEdf5uMZP4lKvEA9409IfERiW4luvkq1ayKntaBmlDf2YgNasY
	 yoTgVT8DfkgnUxCOzWFCHceSlGSpaBmCFnMO3PksJEQj+Yg79XVWBfFJ15k/VyZS70he6
	 lGc3nfjxwpquZu9Dk8LyEcrfe8/tYbAaeWw1EZBJPswfPtaNdlI3pDLz7qHUp9gf/yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B3sF7W2x;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TtBpA0mL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B745606A692
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:17:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B745606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B3sF7W2x;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TtBpA0mL
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUIuGbO742443
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:17:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PbEY8+U5fAK7gdqTzismfQarjmxp4I0xxZI9lI4Usac=; b=B3sF7W2x7HDSRiMM
	03t2d/t+UC9BwfRCbthOGVQ96GdYIVj0fV/ixxkKC8SXbyI13r4EAdjnbRGS36As
	UX++BxnPIFtlzLgAKG0q9jGXq2wNtmO/RGzBmTL6bpdAV78qDC7ZAqz3Z/KVsitv
	keccwJ+J0LdKui8DIT6GV7RnO/pat3MxJ0mhYVQg2lnY2gmMr5v/SRkNVulrAFJJ
	LIFw6Tc/fo6nhcezGQ8DVX3rbqhyTJjL3KNYHySqu7r0uxPnKY2ZeB0aHMK96564
	A4LcYO3zpEy7ZRkFpH6z7Y7NBOFBPWMJxEjXlYYkEoCbBHGZ7hKMXJC8L6LJuqXd
	C8d9kQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjevvag5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:17:23 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bb93a6b92eso9214320a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:17:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798676243; x=1799281043; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PbEY8+U5fAK7gdqTzismfQarjmxp4I0xxZI9lI4Usac=;
        b=TtBpA0mLMxl8D5/AlHWJM51167Gl9iF5LPn1tmtBQr+JFJwqolBzxaCO6LG3ZI3PkR
         Wb21F67/T2ViuQblIG3oxIT1Q/0OXhaAyFMOIilyrYhPUtFFD3MZnhcBiwh3r2LColgm
         k7BVaVLFpETjuIk/Xgr5eHW610NhyDn3SlNTquSIMEjWHrFVm+iQnAaDCYcvcUjQE4G5
         GPbpKMOvAXl8BBCfSMmjaTi2db1+nSp22bh0rtPKHHt4O9PPFZYLKlCXpc+5q8CpcID1
         7Nequ/Q/nfCBngkVTpVAWbvtYWoun7I2OvKeJUzXxC37G6d7TymuJJk6HBNqwem2J7/6
         eG7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798676243; x=1799281043;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PbEY8+U5fAK7gdqTzismfQarjmxp4I0xxZI9lI4Usac=;
        b=jik8GezmECB88N+Zpow3v0sxKYX0HJN5RE9mJTW6R42bWEvdG0JaHwP45kXT9Ge0/r
         9i8aHUv7bNyIvyNDcCRMS5TpUHf3oe9B6ZG7dq4M5Wtp3ABl5it7695X85FLu8vbN7aM
         WLdWfaC4NQTGlY8Ms2VIU6s4Jk/uzqYdkLggFCFESwEilhu40K+8EVuVVKMjxEBa4ba3
         ycq5Xoo/zVDOplxmFW2DZ0+/R25QJ/7PD5FRxDxiHX/kf4oBZWh1SG6NX0aQX5DPRAr8
         4LzsFrgP9b5Wwp+a5Bd2DS3Zj5pMlnkXjhcLCagPd77bnkgXdK06dnSgOrWV9z2GHpYO
         JQUw==
X-Forwarded-Encrypted: i=1; AL+hErERHMSh067tTqlyFiDAr7kJXYGPZ0fj+yuUv3HE3wk0JdU+YR9rP+0+kMu4jaCo+vGWYcet9I1Cb+aw5Uk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzU/6PmTKlWXXTiMUfkPe29B9giy4jXKnotclAR5w6nzO/CyRt
	i8m99F7Z2/U2knI7qPqn/cKXBLLzykaX6cAFrVq4tDQ8XPegSjKa6LYr1APxXrrPAd+Ip0HU78z
	e7zoHlHAu7X5P4qPJzqrtjwFo4jPyiWSuOeCnRPs8K+NTI927w/Boa3hIlDkqRTPjOs4=
X-Gm-Gg: AZFdTZcPrFz88zJLL9grCZQ4mJmBanMZaf43usUR/yu4lWES+D94RhUw/pL6yPBI/DK
	iVWgivCYizAVNOMnGc0dkxTT6QrudMb1uu1NpmRuAgz6qwO/8HD4fU/ndu1Hi96LtuFn1LZqQtJ
	vbkXlCI9jibvVycgcVr4N4DV2X2WFnrWoTAVeZNvfiTqyYnW1sTOGqgQv0L7M+rcNYemjeJpnvQ
	VYP5rNkm+iH0U+PUZy9mTUQEa4Jz+hd8I+KWGiIkKOK2yXYKJMLtFZCF2AVqV8s87kdDcs4I0o1
	WJK2K6w70Bw18tgkK1L8eKXYPJ9dceHr5ttdpK39D63vd/cKHSNwIKqDlLta5Xhvsuqi7CrPbuV
	Gs+CeTEFbBA1hXzphnOJ8Yii6IU4iaNdoc5GH0AGyyY8FiydhKEZaWr3GpJEqlzxX1MUp7Ns0wg
	hWWyg6MfT+
X-Received: by 2002:a17:90b:1b0f:b0:3b9:c67a:e4e6 with SMTP id 98e67ed59e1d1-3bbbb8e34demr20573823a91.60.1798676242664;
        Wed, 30 Dec 2026 16:17:22 -0800 (PST)
X-Received: by 2002:a17:90b:1b0f:b0:3b9:c67a:e4e6 with SMTP id 98e67ed59e1d1-3bbbb8e34demr20573802a91.60.1798676242083;
        Wed, 30 Dec 2026 16:17:22 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4bff3d33esm975318a12.25.2026.12.30.16.17.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:17:21 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 05:46:59 +0530
Subject: [PATCH v3 1/3] arm64: dts: qcom: nord: Add GPU and GMU nodes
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
Message-Id: <20261231-nord-gpu1-v3-1-85d21872d466@oss.qualcomm.com>
References: <20261231-nord-gpu1-v3-0-85d21872d466@oss.qualcomm.com>
In-Reply-To: <20261231-nord-gpu1-v3-0-85d21872d466@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Shivam Rawat <shivrawa@qti.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798676227; l=4798;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=0JO9VybKt5rGIMiOzXNk4miZqfJ3TgzGieCEZPIXBzQ=;
 b=tVU6Ea8Ydl108T52xHf0W096SXX7K4oLJJYo/Duj2ykSGbTEXPCBroMtzI2ETn3NnuvZCaQkY
 9U1zP3otDO+DX6DU9sd/KMbRyFrj04YDLY2D+oG6bAABLlKZEu4KNoX
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAwMCBTYWx0ZWRfX4OWBgd7y+BU7
 +stU7QNJtoew/dGvl1cX3xN79UYHGkNw+Ee5vAPNBkKyW6/lGKCxvzx66Z/ozcCuOC8wTjrb6xV
 162rx71Ir3VIdqsr1Guo71cb/LGRXCM=
X-Proofpoint-ORIG-GUID: xfCLZWN5XmLbPpq8LIgwCaz7HloAs703
X-Proofpoint-GUID: xfCLZWN5XmLbPpq8LIgwCaz7HloAs703
X-Authority-Analysis: v=2.4 cv=d/9gWhjE c=1 sm=1 tr=0 ts=6b359f13 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=FdsHoUj-PjsiTO6IAGgA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAwMCBTYWx0ZWRfXzPPxrvisak08
 qAYTnIcwdcGorb9SsBjVRxBkWX7kB08fAOdUEJzxdkB9yIl7/lbxQLbnXDz6X+6x69nTdLiGST5
 eUkXuwYWgtE3YbYOrTfHnA5/zSXUpXIcE9qnGf/NjgTPqoHtFg7IgtVTE+NFfxjuZDkTkuhMDlN
 5Gh4tsPP6ZhVKwo9aaMxOBczUwqVtsWFwwQcthZqCStbeohlVUfBciO7MFa9+x27WZ7uK7Fc0zk
 PR1/r0QlnjedqSv2BvwPmMvRpy2IiUnIl5tZXVAQD23y8W1VmTUnZCEr8jxKOtkGyhEtfX90CQD
 7aBS6VBf2G3jxbb+t7PYXLYNQLUsb3o60Lgh3nGsv+DBhzRQZDn2r3vrx+lbs0Llu5eFIAyhDsC
 3joqLw+VFtZGd6FbRBzT+f2AXJm/05kPIiGULPIG9rGQoWB2hV6W8EPzzyy7JPufaw0TD/xG+67
 PU1lgz5Ywp19xcb7ycA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310000

From: Shivam Rawat <shivrawa@qti.qualcomm.com>

Nord SoC integrates an Adreno 753 GPU as its primary GPU, belonging to
the A7xx Gen3 family, along with its Graphics Management Unit (GMU).

Add the GPU and GMU nodes together with their OPP tables. The GPU sits
behind adreno_smmu_0 and uses the gen71300 zap shader, while the GMU is
clocked and powered from GPUCC.

Following the existing Nord split, the SoC-invariant properties (reg,
interrupts, iommus, zap-shader) live in nord.dtsi with both nodes
disabled, while nord-embedded.dtsi adds the clocks, power domains,
interconnects and OPP tables that are only managed by the OS on the
Embedded (non-GearVM) variant.

Signed-off-by: Shivam Rawat <shivrawa@qti.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-embedded.dtsi | 79 +++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/nord.dtsi          | 43 ++++++++++++++++
 2 files changed, 122 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
index bedbdac1dbde..e364af8780f7 100644
--- a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
@@ -76,6 +76,85 @@ &crypto {
 	status = "okay";
 };
 
+&gmu_0 {
+	clocks = <&gpucc GPU_CC_AHB_CLK>,
+		 <&gpucc GPU_CC_CX_GMU_CLK>,
+		 <&gpucc GPU_CC_CXO_CLK>,
+		 <&nwgcc NW_GCC_HSCNOC_GPU_AXI_CLK>,
+		 <&gpucc GPU_CC_MEMNOC_GFX_CLK>,
+		 <&gpucc GPU_CC_HUB_CX_INT_CLK>;
+	clock-names = "ahb",
+		      "gmu",
+		      "cxo",
+		      "axi",
+		      "memnoc",
+		      "hub";
+
+	power-domains = <&gpucc GPU_CC_CX_GDSC>,
+			<&gpucc GPU_CC_GX_GDSC>;
+	power-domain-names = "cx",
+			     "gx";
+
+	operating-points-v2 = <&gmu_opp_table_0>;
+
+	gmu_opp_table_0: opp-table {
+		compatible = "operating-points-v2";
+
+		opp-500000000 {
+			opp-hz = /bits/ 64 <500000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_SVS>;
+		};
+
+		opp-625000000 {
+			opp-hz = /bits/ 64 <625000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_SVS_L1>;
+		};
+	};
+};
+
+&gpu_0 {
+	operating-points-v2 = <&gpu_opp_table_0>;
+
+	interconnects = <&hscnoc MASTER_GFX3D QCOM_ICC_TAG_ALWAYS
+			 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+	interconnect-names = "gfx-mem";
+
+	gpu_opp_table_0: opp-table {
+		compatible = "operating-points-v2-adreno",
+			     "operating-points-v2";
+
+		opp-468000000 {
+			opp-hz = /bits/ 64 <468000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_SVS>;
+			opp-peak-kBps = <781250>;
+		};
+
+		opp-625000000 {
+			opp-hz = /bits/ 64 <625000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_SVS_L1>;
+			opp-peak-kBps = <6075000>;
+		};
+
+		opp-735000000 {
+			opp-hz = /bits/ 64 <735000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_NOM>;
+			opp-peak-kBps = <8175000>;
+		};
+
+		opp-854000000 {
+			opp-hz = /bits/ 64 <854000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_TURBO>;
+			opp-peak-kBps = <10687500>;
+		};
+
+		opp-1000000000 {
+			opp-hz = /bits/ 64 <1000000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_TURBO_L1>;
+			opp-peak-kBps = <12450000>;
+		};
+	};
+};
+
 &i2c0 {
 	clocks = <&segcc SE_GCC_QUPV3_WRAP0_S0_CLK>;
 	clock-names = "se";
diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index ed6ef7bdc496..ccbdf4c4381a 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -2213,6 +2213,49 @@ tcsr: syscon@1f60000 {
 			reg = <0x0 0x01f60000 0x0 0xa0000>;
 		};
 
+		gpu_0: gpu@3d00000 {
+			compatible = "qcom,adreno-43051701", "qcom,adreno";
+			reg = <0x0 0x03d00000 0x0 0x40000>,
+			      <0x0 0x03d9e000 0x0 0x2000>,
+			      <0x0 0x03d61000 0x0 0x800>;
+			reg-names = "kgsl_3d0_reg_memory",
+				    "cx_mem",
+				    "cx_dbgc";
+
+			interrupts = <GIC_SPI 300 IRQ_TYPE_LEVEL_HIGH>;
+
+			iommus = <&adreno_smmu_0 0 0x0>,
+				 <&adreno_smmu_0 1 0x0>;
+
+			qcom,gmu = <&gmu_0>;
+			#cooling-cells = <2>;
+
+			status = "disabled";
+
+			gpu_0_zap_shader: zap-shader {
+				memory-region = <&gpu_microcode_mem>;
+			};
+		};
+
+		gmu_0: gmu@3d6a000 {
+			compatible = "qcom,adreno-gmu-753.1", "qcom,adreno-gmu";
+			reg = <0x0 0x03d6a000 0x0 0x35000>,
+			      <0x0 0x03d50000 0x0 0x10000>,
+			      <0x0 0x0b2a0000 0x0 0x10000>;
+			reg-names = "gmu",
+				    "rscc",
+				    "gmu_pdc";
+
+			interrupts = <GIC_SPI 304 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 305 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "hfi",
+					  "gmu";
+
+			iommus = <&adreno_smmu_0 5 0x0>;
+
+			status = "disabled";
+		};
+
 		adreno_smmu_0: iommu@3da0000 {
 			compatible = "qcom,nord-smmu-500",
 				     "qcom,adreno-smmu",

-- 
2.55.0

