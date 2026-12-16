Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424011;
	b=PV9fZrpReB7cxPST8gMvUAFKuOIdr9sObyNocR8CeRlQbjza/4528ouQtiz3oGb54gVu
	 bKkwmlF70AgSgmey0462vRUXytCMALzWVN+jxLxnGAJSVUa0ay+3rv2Q76zfOkez5lkbB
	 Vy6xOYxFEIANRg+/dELZNssErGoGWckiEXYESQa95IGN8Leq5QPKk2fdIDIcNXdcn6zrj
	 vlIH1ojZycFygbiYOSlEFlBVe2Ul+t02yEk2xeuYzenh1qaxWJPGFX/E1zFDPhyCg1heZ
	 mVcrXs8rrDihXSG4/YDAy8a3Z4ICZndC/voqb10GXb9ckdF59wVT0/o0CLBSGOtFP0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424011;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2b+8tOVDmF598//1Lok8ukdUbh9gIStLCkhg1TUwPU8=;
	b=O9PfFSaMj85kDNU+sBrsS/kT12frGQTWE4WAhldbqd7NM9/Zcjfwr9cg5+lkHnjl0cFy
	 sAkSOZWDtyaTNJ1bL0iThYrZWySAIV0nwZzCUHyz+WEwZsE/FUrXzRAN1rD4aru4g0pII
	 oMzvzx4SUeUoJ9lngVjjg2NDlEKdDPGHJODp+CBsPpe9hL3SrRArrEt7FQsxPdryVMQVI
	 nz6MaAskUzmDC2wXR0YHgVhuZLU5UQKwKfVEGKBJ7ZrSJdCtpLJ4UfPHn8PHentUkHmtK
	 6EY4Tr+bklxh84rj1vSJJviJHhvYcj99qdQBjZrWJR6GIWv+l1mFWaEO7hwReBAheQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MkTgUtOy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IjAmmShM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2589B606A324
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:26:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2589B606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MkTgUtOy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IjAmmShM
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbO7T2030893
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:26:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2b+8tOVDmF598//1Lok8ukdUbh9gIStLCkhg1TUwPU8=; b=MkTgUtOybMFGwEdg
	4WHszwpdsW5sziYaY6OvqDM4Ppwj7JJJdXzs9rsnq5ogjrFdVoNBLGrAq7Q6xobn
	iM/G98mOJU+ZpyxpaxAVgmZ6WnUwOy/rWvLxP2pg9LE8ZyhACXd7OMj3oi92fvAQ
	F8YmmCfZT4YUtrZ3+PEGbcIr3ThvriSCEkxnZ7DFSARCUbsoP1wImVCjp+okrHYI
	SKM1pg9qpmGjftjFHiOxWI+kYy7GqMl4jvGHj8PTizzUPxIzXFhH3PcM4P07lTQ6
	frhBdIWXpVGkf+/Gr/zBBUs9+vYzYlLOsUiQHpjZSG0lvYkud/gBudH/MjpyCIfx
	kmZP7w==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjjesm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:26:50 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so1967435a91.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:26:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797424010; x=1798028810; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2b+8tOVDmF598//1Lok8ukdUbh9gIStLCkhg1TUwPU8=;
        b=IjAmmShMnM4PlBUFAvvhekRyB6+MsscEif1fCM1z/Ulqe7wi+JrUbJ3uu2kAsAuXI2
         KMVWIU1Vbx9OUJH6GDbgFPOW/EoxUyD2r52a5l2QW/hYalzBKo6A5IGMVbV6j4LQmnt7
         6Q+95A0R44YCvKK3fnTeztIwFRYVUeN4vjVBRDSa5mUMuW9LQ8kRShjTIUmngjOeKSS9
         BLrwgexKDTZqktgDEtoDYYBzo7LWDzqZPm3+D2WZpN5pUJXhlLPTjVeebz12JuchU9Bf
         4WYllZSKeiVxAivgaXC9XMaIfa639eRdp5Bvu4AERFpQe6yzfRBwNuEUhR8wnrKCYYd7
         /5VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424010; x=1798028810;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2b+8tOVDmF598//1Lok8ukdUbh9gIStLCkhg1TUwPU8=;
        b=y1y/qkrYPFRX9WJUBPsRC3ysATqW2tIPGYcFYgn3u/H5dqWWH4NHOc+Du8X/cSV2zQ
         00lJy57XOfKcW5AkLEY++aHfQE6fFxEqIxoxo504eHXtHqOWxDCVo9LO4xAQJGpFpkQk
         iWzDdKW3qhIq0hZeDyPBH/sqKSSQEsFLTO8Dub/EZ0m8JFRAmkK9b6M/WxM0DIyxbO2q
         o52mVWnUtDj5FJAp4zVBbv1ab5X0N2t1olvD2mgFOg2aUMgxzuixP4UsfOzPMtvbsog8
         sdULkSaV2Vrs80oGI9hdzEBmNAt8NYDG2KHSPlxf9+/f+15W+NcHY8fnZey2SYnCRtIX
         nWgQ==
X-Forwarded-Encrypted: i=1; AL+hErGdkoMAKL8QdgHyVO0gO/WY9/nzoqy11kw7oAfcvGhvleRz/K/TB6H1sBcRezeCu41Dg0uAmxHhotlOJP8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvGcUWCbdC5ZojNXlsM99A4wSN1iyFqCDsn+/jEUISnRJw7Te0
	tqjw3tqRD3RdzyYILpZpUQrwYZ+JPZWw5d//mA7/RGN5IyyJ5YA17WIhcpxmTdjjZXSvsnYeO4l
	pnkDS4mWW9EHmbkd46m5ZdI4P2H/U74qIt0womle6PCDlpvSEJYCyc2Ko7VmGSAzBBhI=
X-Gm-Gg: AZFdTZdX7QQysplbQBkdXyRGiNqqQDKarASDr+xDO1gWgumR/VTVjrBwfR2C8yxG47s
	a0hwNE7MMk6+hNvokces7sdzh1ljxBJd+dQftXGGhCZvukVOcNe6M0CpFC8VdEHgXpVI0pogjQa
	c+0DU1Y+glIEJq+AmNRKFR+iuuHu+wvT4mfE1pZa+NrBl8pSwQRlZwBbG3e1AoEtE5UnKh0WNP9
	ibopylobV2MUo5txB++JBkHIAJvtFGNXqtdRSXmmzNSSQzDWV3vKdB0kIxqseMvF4dToVtB8CeJ
	iLi2twobtrUrZ4TOClAGQCPuDLuuPYLWkJ+2KF6O+c8m1LJhuTQh9FfxufYKyANu5s3PjK+1157
	vgG2d1vW7o5zA6/8b+svx3i29w9KbQ5uOazdmDNN2dStu3mDJFruoHET9nITBqPsGyYWPedKTdH
	H38peDE0tih8wmNc0=
X-Received: by 2002:a17:90b:4c51:b0:3b8:bc19:ba83 with SMTP id 98e67ed59e1d1-3b94c958be2mr1713367a91.14.1797424009568;
        Wed, 16 Dec 2026 04:26:49 -0800 (PST)
X-Received: by 2002:a17:90b:4c51:b0:3b8:bc19:ba83 with SMTP id 98e67ed59e1d1-3b94c958be2mr1713337a91.14.1797424009053;
        Wed, 16 Dec 2026 04:26:49 -0800 (PST)
Received: from hu-imrashai-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b935319f81sm10253467a91.16.2026.12.16.04.26.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:26:48 -0800 (PST)
From: Imran Shaik <imran.shaik@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:55:45 +0530
Subject: [PATCH v3 10/10] arm64: dts: qcom: nord: Add support for TSCSS
 node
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
Message-Id: <20261216-tscss-v3-10-28cc093b4321@oss.qualcomm.com>
References: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
In-Reply-To: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Imran Shaik <imran.shaik@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: 4JN_px-UEGKQfc5-ZSAZMC6hQHP_tHYJ
X-Proofpoint-ORIG-GUID: 4JN_px-UEGKQfc5-ZSAZMC6hQHP_tHYJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX/CgeZfleAmMP
 GVfDBTUJrmSCAW9u2eaK20oNYYq3Lgs1zCu9/oVpq5p2S/gMLFE2FsQ39oTMWGBS2AtElrKBP10
 2RMLPeAaKN9pjtL4vuA26Ky3unVW35g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX0PDq2rl3+FHm
 jn35suG2990KleIq0w4+iOaABf+aefkfGxheeGmwgUXrQf6UaU+JKeIMLbwWo+U0kY0vhGqYsOG
 pWcoXJXZltBKGO5Mx8+ZFn97l5Y4Meulat3BFW3ifOkc3dkltU9yt9sq8sw6/Zo7MD1oS1ao0Q7
 kurstfYla1L1RRJBmdcg0f0MHKsqB8gmrtjrmsPfhDSmkRH6cTvyqcbKXpPAvBudyOe7YBNM3JE
 tJ3KKfPZvOONlUOeVzrAhJKPjj2+XJpeTuGUAW7lZyBcuXhjxqtMnHxZne1hxdTgkMK/xsUjiYv
 bPcELwobKPTCWrUd3BWdU+4EpQXixm40iSw5/dPVivjPNjFlZZ1r1lNL4aNwoX2SH6pLavK34OV
 OROa/or7LrWzNH2p6FEEW0NFLdX2oNAj/POXQhzFs4GsJ4CbN4ytaE56zLOY9o+R7j97FKeYa+u
 Q6qz7+lKgCfaNduQyhg==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b22838a cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=CYmVgZtmzWouJOFkMRAA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049

Add Timestamp Counter Subsystem (TSCSS) node support on Qualcomm Nord
SoCs.

Signed-off-by: Imran Shaik <imran.shaik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-embedded.dtsi |  9 +++++++++
 arch/arm64/boot/dts/qcom/nord.dtsi          | 10 ++++++++++
 2 files changed, 19 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
index bedbdac1dbde..e22332cbc29e 100644
--- a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
@@ -2674,6 +2674,15 @@ &clk_virt SLAVE_QUP_CORE_0 QCOM_ICC_TAG_ALWAYS>,
 	pinctrl-names = "default";
 };
 
+&tscss {
+	clocks = <&segcc SE_GCC_TSCSS_AHB_CLK>,
+		 <&segcc SE_GCC_TSCSS_CNTR_CLK>,
+		 <&segcc SE_GCC_TSCSS_ETU_CLK>;
+	clock-names = "ahb", "cntr", "etu";
+	assigned-clocks = <&segcc SE_GCC_TSCSS_CNTR_CLK>;
+	assigned-clock-rates = <250000000>;
+};
+
 &uart3 {
 	clocks = <&segcc SE_GCC_QUPV3_WRAP0_S3_CLK>;
 	clock-names = "se";
diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index ed6ef7bdc496..5068ab031620 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -2161,6 +2161,16 @@ pcie3_port0: pcie@0 {
 			};
 		};
 
+		tscss: ptp@1c80000 {
+			compatible = "qcom,nord-tscss";
+			reg = <0x0 0x01c80000 0x0 0x2000>,
+			      <0x0 0x01ca0000 0x0 0x20000>,
+			      <0x0 0x01c87000 0x0 0x1000>;
+			reg-names = "tsc", "etu", "timer";
+
+			status = "disabled";
+		};
+
 		ufs_mem_hc: ufshc@1d44000 {
 			compatible = "qcom,nord-ufshc",
 				     "qcom,ufshc",

-- 
2.34.1

