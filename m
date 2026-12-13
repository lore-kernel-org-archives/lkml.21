Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148519;
	b=lPdUzLWYRXTgtc3Rm5OWhdWQb3LX+Dx2bSLAx9cKWqZKSK66KXWTbpSu0SyfvV9sScAI
	 peQd0unHhliTwVibqhzNoRa4JeN4yG1yEIOmxikBv4vSRtzobH0GdVnBmunfDZ9VWHg2P
	 OnJJPHC/43srkvH2/c3dy0GRFUL8jROEJdoOfnBAG25BVyAXp7wV6ROSVxY6VpWOtLHwq
	 gf/ZLXrBN0IPG42ot+h4GStyARn2YaggkkNF9WCKAAAHCasK+GquYGGxvxsUrkAKd3om1
	 8hCwES4TBve+pCH8UMge4QlAUyATH/FxrhrBH+7rflXDu13EmJsY+RBIb6LHvoAT1Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148519;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9/7y35Up7yLozIR4ckLgd8NAqHImLD+7PR2AFkgfXIM=;
	b=XZLp809jYmeI4Gt2kxCN/7l9eHBiz26b7yEA6z03uG5jNliKBukgJtNjDDYgZShTx/GM
	 c4dRFZ6wBX4WTAyjAQPamm0KhWrouijPdCUMtLll2SZ4ukVH/ab4PInKuoDK3MjRP4LIa
	 1fGW4NDjjKA5dooSzTwaYefN3MpBvo7pGWX40BlFlCJOX0FhCbV2vLJEk0V2re4o1wqUr
	 ItrH43cbFklZp+GO8rrIzll1Di5zLwakDxsiSmBkI5vYYazrxcqZXkiyAXHZ3RV+S2djd
	 3ksxz5LW05c3RvWJkC07U0RnEZbX0SnvgAPQyHf6hBLRtJcnlryVyWwVb46vNjTzgIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OD+fRs7v;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fh7Vm9Tm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 585D3606A336
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 585D3606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OD+fRs7v;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fh7Vm9Tm
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaH8j3693130
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=9/7y35Up7yL
	ozIR4ckLgd8NAqHImLD+7PR2AFkgfXIM=; b=OD+fRs7vTl49llnl/CnIl/+twgh
	fFmBtA4BjlEl1OerX8mMGlkwD1hENTIqNN+Qslru5AXDT8am+JFiAChyZ6aPbR0Z
	wdHIBg12XRGzM/xwUeHcedxUstvM9Kyt3pz/HPVC4OVf2WBIdhLMjnSEVHdw6y8g
	0CbEC9M/m1F+EnMD0iDhRU2Xi3lvZK5KawXMzsaQyHTggC3cw8SQEzFmZFMX3q31
	Sj6QBdeBbxzgVfryV8fMEntQVui6D+M+NSqoJ7k3OVeMC5eMeWBJUWTMhe8XAkEm
	6jocr8DpJQ/efvYk1LN5qa1kUGNoJJPhHpiey8UQaEvoWfzEB3DK60iQS2A==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygta9xf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:17 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3869865a304so7291170eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:55:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148516; x=1797753316; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9/7y35Up7yLozIR4ckLgd8NAqHImLD+7PR2AFkgfXIM=;
        b=Fh7Vm9Tm593zlM3qrzGFw/muFrTleIMlnXOQzwNr1SkRTJHkmYtsQZwJT9IuXn+Kdh
         47eKcz5AHBRXx1yY9fnXyGMggTHQW0Kh72R3fW7b5NyxJ0kyzM/X8vNo7Ub4/M3Jjd/2
         Ac252VtPDSbd+XsJhEnOWj7SiY1cxaESVzvgXMPiUSPqzOWlrJPJ+vZ53rJzL2vga8RF
         cHjSadPLcwif5MzYodqmQTxbGPsPB+duQmWFC+mCwprUjFctjsjIBmD38NIy+cpHH21X
         EC3jI1xuAEIFhnR/0eNnJECHcjUcHKcY/0HRFxiBTYdoXuWLUGIPa+YrGOkZD0uwV4+7
         0I5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148516; x=1797753316;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9/7y35Up7yLozIR4ckLgd8NAqHImLD+7PR2AFkgfXIM=;
        b=tgpa5HxIzfMuJtb+SXurEoc8BM4n9vyGERD/Pgg99pZ9UgA/N9yHrEwG5InPuKQCP4
         H5GTNA2WrKxe34fXnfNXS0rW0hJJp3RHJy48KWZresSDO8RdRsRseMppA/rsfFy6us2A
         tgo1nS4ARWcjfvPvlssbPDOEziw7Fcy/aWn01ozRkVTXhS1DmmwXCHgYmniVGrhi8Vof
         ziEEsCkMgBT8LyfVs/xoZThsqyquMrSFm/d7c+FAKY17OzWbzus0m3VJhZQqbVZUTuo/
         +QVcQnOJM3Wt3Rj9uvweN1et1/y480X0uZSHwOMkgF2raPkvEEheokuFFVczS4wLyBvQ
         8nhg==
X-Forwarded-Encrypted: i=1; AL+hErFEWh3ZRWSeSA8bgzRwgQ3fJSB1B7quBZr1CjcaqvWVYvsDz+DpaFx1VjyP3DsjS9mBWySLCDQKa3FM/iU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzhlEQakyqkbSMJR39ukEYmp0zwH5vSYwF3fsoHyDgsqRcUsff
	47r29a16gwsfm7fRv+yTof7FIYJbjpxBKwGqoK/28QPTRh25cGmxnMN9s9pcFmyU0vsC9X3PjnD
	bUyhXZShJ4ssKQiAKNcHZfYwHpaelme0nUZX96FsAlYNS84DBqYXvGlBLeAhitxvVRps=
X-Gm-Gg: AZFdTZenffxoHjkU1H7V5AtLFOFevtRIySUbClgreypJwD52WOB0tpARy3VjUEn4yOC
	801H7K5xg1Kq/wWu+/5GAPbabiZiqegIckrnG87RsqLZ8jF9uOKWuV8q2V9SJERkzXuEu+WcrrH
	NfnuruiC+xctsRL2mVipN5+ZNg9yCw5qIP63iiADN7mw7G1vR7URCgaYtS7YBsmfrnLmRE1jRSs
	ibtkppg9taE2mi7w7kszVwzRvWfrkJLAiwA/5KpbCqMqbkRPJRVkcUmZytGTzr2mvRRVGh+7I1D
	xGOnMSTPxkx4s/SL/6lNP6UulvgfxNFpmxft+d/iEBUpdJ0Iz0G3H02tHDRXGXj5opfQqm+ietr
	eVWl0rjmYEHD/fcI9BbeDd+wk8dGaN1raTgN0vhm0Xz+AD3Q8NgiG5Ktqw5Dg4QOCroCAG02DRb
	6exghVYBySue+N3mMLeKpxj1X8cMFDaE/LnyuFB9GTlaU=
X-Received: by 2002:a05:7300:7496:b0:386:a520:1029 with SMTP id 5a478bee46e88-389fc909d63mr3710660eec.9.1797148516299;
        Sat, 12 Dec 2026 23:55:16 -0800 (PST)
X-Received: by 2002:a05:7300:7496:b0:386:a520:1029 with SMTP id 5a478bee46e88-389fc909d63mr3710623eec.9.1797148515759;
        Sat, 12 Dec 2026 23:55:15 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm27465322eec.14.2026.12.12.23.55.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:15 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH 03/14] arm64: dts: qcom: eliza: Use hex for fastrpc compute-cb unit addresses
Date: Sun, 13 Dec 2026 15:54:30 +0800
Message-ID: <20261213075441.37369-4-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=FayiV5+6 c=1 sm=1 tr=0 ts=6b1e4f65 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=ceV2m8Mvgc-PLQ0lKt4A:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX1Clh3DVZ4ClM
 pxZdNuhibz8cegz1Lnxef18VIKn3siknnASZqec6iMEIF7csL4mZ1F3t7CFSJKEpMQezzwHE1gi
 gBLMMhrj1pI5qOCVStZlpOAMuES6zI7aglvUqF9cWOIvdOoQ5UmdRbp2kdLZD7rxjdpKUvUEswz
 Sw47dVuzBuNYjj2OxdXBH0YMV7kezWlRHntoYNzoxK4B+i57LXjYbsO3v78C5tIBzcWnil87Rfl
 tvHOV0Bv6rg82r8+us9NynGunEkoxlKsE9D072T6d9Me/+i/nWUJHCdNVCHvDUfiovL3X+2KD5U
 6oEBT0M4/qZMUplOScAgEbxL6c5LFEEtpHwGJFhHTbJPzTnB9gFu2QSt4iywL3dIoNDKzdnVCzi
 mC5V68nicqLtm4Cl+PlAHowc6uUdqpZzMFBLaPB4pGpJ/bc4CUbdc94MIb+HRlPNI2yVEm0+SQm
 CEMSYDQklNWMQXTahEw==
X-Proofpoint-ORIG-GUID: _qkhE2Y5pbDf3_njzD5vk6iYK9PJvr6L
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX+/LtxajpkTrU
 Wbxm3ro/mm0DqX6HyOUI+Q1qX04/Dfl90V66lmHIdDEp4Mw39Bb7sPZeV4T8k4BmjwJIvYyannF
 PEbKD4BU8UuwbRrs3C2ifSiDm3blGzA=
X-Proofpoint-GUID: _qkhE2Y5pbDf3_njzD5vk6iYK9PJvr6L
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 suspectscore=0
 adultscore=0 bulkscore=0 phishscore=0 malwarescore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130031

Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
nodes for context banks 10 and above use decimal unit addresses, e.g.
compute-cb@12 with reg = <12>, which doesn't match the reg value.

Use hex unit addresses and reg values for these nodes. The values are
unchanged, so there is no functional change.

Fixes: 12d7f2067e9b ("arm64: dts: qcom: eliza: Add FastRPC support")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza.dtsi | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
index 4a125ef386c0..d049c7e92364 100644
--- a/arch/arm64/boot/dts/qcom/eliza.dtsi
+++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
@@ -4715,23 +4715,23 @@ compute-cb@8 {
 
 					/* note: secure cb9 in downstream */
 
-					compute-cb@12 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xc>;
 						iommus = <&apps_smmu 0x0c0c 0x0>;
 						dma-coherent;
 					};
 
-					compute-cb@13 {
+					compute-cb@d {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0xd>;
 						iommus = <&apps_smmu 0x0c0d 0x0>;
 						dma-coherent;
 					};
 
-					compute-cb@14 {
+					compute-cb@e {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <14>;
+						reg = <0xe>;
 						iommus = <&apps_smmu 0x0c0e 0x0>;
 						dma-coherent;
 					};
-- 
2.43.0

