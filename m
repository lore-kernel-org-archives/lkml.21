Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247287;
	b=2eaGjoQO1UZQWHs/5u4Q812GAIJNLSccjXyB7FBsEYctFrL5odLjlBPUvFgdiYyekFSq
	 +C2tcdcrpRHFzD1BrXRv4w9FdaHOE/vG0/sJZljP5b2DKnHVWm8d4Y6rytXwYiaouIhCS
	 X0PaBK4v3AMb3sNJfL1M/D1vgXY3yBq3t7u2VCKRiodD7YXEGRbT/oYpm9hHe45p4aqqd
	 etmY1W/W26+0D0M/vx3bjgy1J6+/goy6Lm0utaSkXrfz+w+EBqgAgCN1bWSpc79G3+Fb9
	 HjrpgwBm9uibiT95vOEak4Rxe8+aIgbm9CNO6C+D+E0RkKlaUY04oElWzLxt6rPrrNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247287;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AIMIE27JOUwq/Zh7DS0vre5lZDYzdfTqeLTCN6SjO4Y=;
	b=PN7sm1OHP93x/Y7P6MoRWluFMMGz4tz5duDcNiqO4310yzI00hZfRhxMmZwgXc3v7Dhv
	 H2H7czsfgu/G6Bq8Yi2zqv2G7c3LJaCWDPZEQAPyQA/SkieyAW6gJWKaZ7skJGG9tbXpn
	 aXzsPK5thA5WVHGDa46H9lLaf5rx+CMEhS9n3j/w6gVdx4Pe5hK2kCdNLxU3JBeECbcne
	 PNqu+PPgrAP56NTMVw3++jfW06QSOa1+ow/caFoPa9Q4XtM42Wj1iCatQKDXcKTofxfyl
	 xhCp/qdMejTWNhoG48wGcU0ee4QSsn1FKPViRGSjb8rXjRKcgY6SIA+bH4JPFped1sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yv7Kxetz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eppVmBrY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AA07606A689
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:21:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AA07606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yv7Kxetz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eppVmBrY
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHCCO039000
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:21:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AIMIE27JOUwq/Zh7DS0vre5lZDYzdfTqeLTCN6SjO4Y=; b=Yv7Kxetz0Uqm5s71
	q84vCZhoBP6AFqV6piAs//XOy9LpJXfAJpJ49IQcOkocfTe5dtSiNI5aFRw5fivO
	UQMH2tq2EYq3ZWYPdU3dUMTyS4zZ0TBSp7nsC4mkpWPGCF+d58LTSwG65tAsJaNC
	haXp3uQ3TZmmHcrZ+XeLoERiIvLhFzHvNCC5NZ+o4A9KCw69kOx/EX4ucuuDeBJ9
	/NMqA6QjoYYwHAble73WSrHFe6bJS9wPO+oKSirjDM++wTrxF1b2uYw2CjV8ncKK
	h1YAwac+OxUnlPCiE52nZkkVwP+BDxIrvdL2ZI0r4RRI1JO0pebMnH+DFsZ8yFWB
	zk0LVg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2gk7w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:21:25 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4092b645aso2537778a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:21:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797247285; x=1797852085; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AIMIE27JOUwq/Zh7DS0vre5lZDYzdfTqeLTCN6SjO4Y=;
        b=eppVmBrYlqBfwG6/cilLXj5doYU9uKq+A1Q49TQv3Uo9p1i9YUGMV/dP+jKxvJkWBh
         FBsQiorJqEJjezBffG7XL3bGKOW81raYONeoUaOVtATTzmJjLi+JBD68qTsv99GUWxHY
         S4HgaQhOFp9DPa+IyIKz5ElhDzyw9HWRKqIIyPX8VEsUMPC2vDzZd06u7OxjmkiDX/qu
         9fqiyJR5wylxoLR33Lj7oYWG4b7gfJdLRP7ncQnKwPeagK/FedAYcN4GGu+CCcm2CxM1
         7mxf9H9HAf3NS2Ass2J8ShUzI0lz1ZaO+4xjrLg8Aqf/34ef4T+mnORfw+Ak5K1pZDtb
         91yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247285; x=1797852085;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AIMIE27JOUwq/Zh7DS0vre5lZDYzdfTqeLTCN6SjO4Y=;
        b=pC/aqsHcX+dmq+rJ+nYgG+L8zvMQ8Jl/C5Fv3E5GShfrvPiWlw99nCNa5MOZb1c1KS
         V6ZYxfEXXBijg5CyJGQl9yzFDCasivN5q6Tx4GWNA/JbMgPxbsKHZNtCP74JI4fXEmMF
         l91JE7ufxx5dHalRfFTKmnovcdPeA1MqwmpTN0Mh/8FyGQpQkMdZRjQglQ8g3m1lTeEc
         4K3H5W8j50TR3jasj2NWGRqVu0fOJrXn0WthGZR8KCHvigDGdeVDDH2P71/CQNnwBYk4
         Z+KMRwp4ur5bcNJZT1D4qo/NStl9M3+WcsqLWIT192Wq5k7p1Uq5UAihLC28WE2OQpna
         E8FA==
X-Forwarded-Encrypted: i=1; AL+hErEBVtw2mFLthe82qIJuujcAKAkBp8YqXKlzcj/V0udfRYRElIxN6yV1iohnGE4nRSQ2Ot90h+KbfI08NQI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTSciFSCrJ8r9wBgRUV++JarJol8MUNPY3407NRK4XdRAmNFT0
	JXCRUlm4Uc+D+Jd1oTXo/fSo1kywbuD/fAVo8fg0/wkUAa4NZ6Bx1frGYZwX4FnLJkOc8nzg1JP
	ZrD43AocbM12/Jn5ow0lUdAVq6sOJExz297tXdZz9pPF/cb7CfpBP1Cf1oC33t/YhLPg=
X-Gm-Gg: AZFdTZfs10QfL80q6eugCXRg5mb9HdErhXvHH8wFOyJ3rgebv1N/2AXxSC0qV9xIKjG
	z2MJ1wOopL0VcDsauqbDY7sNJgmjN581AksyhgW1RdteYuKvs1oguLgIkqw8/r6r3wu094gB4eF
	UL76tXTv4VS/qTkEwP/YxEmKedBVoNk5quALyYo6PTDBL371DVp8OEi9qWaI2k9GTgZjj/URKEs
	a7jGLd/UzQRhsrQTbNOO3Zx0Bytf0ZrXzUTNphNOWWfRWA5BfI2DUsGvfh37PPcp6B1k72GJvQ7
	7BivqP7jFOuHSJBEVuTUw3LnyRXAbG8L/Vt+f9Kc01s/L+Mu+q1Dq6X33ZrrUrnaxMTdRtVFAUH
	YqPwYKvLDuwHfhFpW9wC2KzrafWcIC/Ac6AUu1wdXLxUlGqLrfhy4+Lh0wwyO/AKPX0xzTUleHT
	exphCN3xAB
X-Received: by 2002:a17:90b:54d0:b0:3b5:5c8a:985e with SMTP id 98e67ed59e1d1-3b8e07529b4mr5277318a91.63.1797247284942;
        Mon, 14 Dec 2026 03:21:24 -0800 (PST)
X-Received: by 2002:a17:90b:54d0:b0:3b5:5c8a:985e with SMTP id 98e67ed59e1d1-3b8e07529b4mr5277290a91.63.1797247284500;
        Mon, 14 Dec 2026 03:21:24 -0800 (PST)
Received: from hu-mchunara-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d7b7dsm18164202a91.11.2026.12.14.03.21.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:21:24 -0800 (PST)
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:51:11 +0530
Subject: [PATCH v7 1/3] arm64: dts: qcom: monaco: Move eMMC CQE support
 from SoC to board DT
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
Message-Id: <20261214-monaco_v7-v7-1-75d69e816c73@oss.qualcomm.com>
References: <20261214-monaco_v7-v7-0-75d69e816c73@oss.qualcomm.com>
In-Reply-To: <20261214-monaco_v7-v7-0-75d69e816c73@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <quic_tingwei@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, ppareek@qti.qualcomm.com,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Monish Chunara <monish.chunara@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797247275; l=2607;
 i=monish.chunara@oss.qualcomm.com; s=20261028; h=from:subject:message-id;
 bh=A1kKJ6M6WXV/cS2G6squNGfys9xBDBPNlWInnR9b2OQ=;
 b=LP/+ZyR2Ltte32QB5jbdFy6KODrY3yKotMDq48won+3ZMGcCWjMkmHga++7CkTMb+nA6RXHZO
 Jgo0chIl6q5C+dZz9BEKh0xesfSnCl9MLXVS7+s/2dL5lwX+3CKwU8Z
X-Developer-Key: i=monish.chunara@oss.qualcomm.com; a=ed25519;
 pk=R2RFu13c+46gfzaTikqwEg+aoiYYnnwa2sLE2QOs+lY=
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b1fd135 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=aGigY-oVRoDAAVteN7sA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: rqXa-hNENSsm4ZNyTDvWIxxWjBvsgQ7_
X-Proofpoint-GUID: rqXa-hNENSsm4ZNyTDvWIxxWjBvsgQ7_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfXzoIMt0iq7oTx
 JGj5Uhax7wQBK+ZJgvh5XR1OE3B4ksHf2IEprcyG3dRbceSKX0BjHXedl1erK9uPNBfHgCFE9VO
 CFaDobMqK37olQdi7d5ve6EBwOj9pBUPSh3ronislYggdmsX0sJhXxIpso8Qor7xoyrrhYmhJo9
 V5rXNQf7YOcSEe7VGDQlCP/vE9jM54RnoJXIJf1h/r6iUhU6hSQks7kxG9BUi2GK0ZvnBEn26Ut
 w1TwMBTch8qyf+tLSjb7kPmWQOXF0NpN8Gp+GS2cPYAG5SRmx58GS0xV27Yhy5Inl/8HKpXtFty
 ijpHZonK1zpBQfg4/QWACOx5M8r6j0JXRPJp4WwCM0hRcaU5ZlzhCFsjXhnWavV/zMjjOhHItxN
 jpGAXJH8jJYhMbfuTgxa2VyWwcQqtW3yLv/jKkJAY0E2KPJm3HUtYFKUB24LRQSGTH4J8geY1S4
 BnSCsOnGzBdMPOMWqmQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfX5bw9sHO+xgvA
 9FdLFKKpX7BzBJqU+PSCAfkBeVH1IFbCp/iNpCELIly4ErhioNfGCJi+APOk2yz7CQxqOaVX5Nd
 WOTsq8l4t4DhZ6qWyUVRdsLz4emPbBE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140045

The Monaco SoC SDHC controller supports both eMMC and SD cards. However,
the 'supports-cqe' property (Command Queue Engine) is specific to eMMC
and conflicts with SD card operation.

Remove 'supports-cqe' from the SoC device tree to ensure compatibility
with SD cards. Simultaneously, add the property explicitly to the
qcs8300-ride, monaco-monza-som and monaco-ac-evk board device trees, as
these boards use the controller in eMMC mode.

This ensures the SoC definition remains generic while enabling features
correctly at the board level.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco-ac-evk.dts     | 1 +
 arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi | 1 +
 arch/arm64/boot/dts/qcom/monaco.dtsi           | 1 -
 arch/arm64/boot/dts/qcom/qcs8300-ride.dts      | 1 +
 4 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts b/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts
index 395489c65242..974ad3250ada 100644
--- a/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts
+++ b/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts
@@ -761,6 +761,7 @@ &sdhc_1 {
 	vmmc-supply = <&vreg_l8a>;
 	vqmmc-supply = <&vreg_s2s>;
 
+	supports-cqe;
 	no-sd;
 	no-sdio;
 	non-removable;
diff --git a/arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi b/arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi
index dc2ef7e5b061..da2d9f613747 100644
--- a/arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi
@@ -315,6 +315,7 @@ &sdhc_1 {
 	mmc-hs400-1_8v;
 	mmc-hs400-enhanced-strobe;
 
+	supports-cqe;
 	no-sd;
 	no-sdio;
 	non-removable;
diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index a4943cbcc96c..372671e31cb2 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -4899,7 +4899,6 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
 			qcom,dll-config = <0x000f64ee>;
 			qcom,ddr-config = <0x80040868>;
 			bus-width = <8>;
-			supports-cqe;
 			dma-coherent;
 
 			qcom,ice = <&sdhc_ice>;
diff --git a/arch/arm64/boot/dts/qcom/qcs8300-ride.dts b/arch/arm64/boot/dts/qcom/qcs8300-ride.dts
index be850a23472f..54770aa7376d 100644
--- a/arch/arm64/boot/dts/qcom/qcs8300-ride.dts
+++ b/arch/arm64/boot/dts/qcom/qcs8300-ride.dts
@@ -721,6 +721,7 @@ &sdhc_1 {
 	vmmc-supply = <&vreg_l8a>;
 	vqmmc-supply = <&vreg_s4a>;
 
+	supports-cqe;
 	non-removable;
 	no-sd;
 	no-sdio;

-- 
2.34.1

