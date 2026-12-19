Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678797;
	b=z+MGtS+ItZRBrorgvgE0woel4CqxROLs5RxkImqixDn3XsNFmuBQcXXn5347tCi2xie4
	 oa/RZzLPSOk+xT2Vx8w53pajNo824kMHydDnoqAE3Zh+ndtYG8XYcDpTKQSoRhLhRom8N
	 T6nO8u6Rm+9wpaGOFo6Wr0sSKnBhymCjpDsLxY0eH+H1Hhj6/avmj+nRVJQQ6ttZ4dSA5
	 1xBQN5WAL9Zxtquptq3g4uYhKOaPogq1HjLb80NWvnl99dsiUyIibUkwlNdrGeVyHmM3g
	 cXfj3qDYCjOswih/jy1gVHnoUMA9fbwaRbdCWzsW8NEJy8i+i86KA/eFoVMIu3/fORw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678797;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PAZG6GIxOz0jPuC4jtoCaFcPu4e23c/gW0ukXUJZkiw=;
	b=jgsuY+MMM7RXMP6w9rmEpCWKVXxRymSFLuc2WuOCyM+gYnIrRB7Rk2YWBV/V+DvYf0kY
	 VBwmrNV6tuM6UsrXHXPYYxJW3ILJyWzwM4U4XlNznCvdPkcE7x9HOus80C/EiBA5yB3vG
	 OVWJheK/jRHAZY0GZYAif23B+liFult8P/g5GkxfUCUTnGJpL6HEaPD40E9jl3RP8z4et
	 a+cpZ/NuPduvhU/CckP7fC1gZcI+q4gfV14XJWOKhOJILDlftmh2VegmyR3tDZRonkvRL
	 xBR6yXeOp4aZteY5I9MIeOSeOZXW+FPm5wu+mKm09MVaoAPR6ToYg5WnK6E2wMRnTxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jP+5XXS9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="O/O2Sum7";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FF6D606A698
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:13:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FF6D606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jP+5XXS9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O/O2Sum7
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6tvv32715878
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:13:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PAZG6GIxOz0jPuC4jtoCaFcPu4e23c/gW0ukXUJZkiw=; b=jP+5XXS9ocE09oUR
	146tL0XLyanBHUs8O9dVFq6UqPFQjMdLHTYb+zbyKPzPKCBPcpZPvpcf9W93cQ7V
	1FagA5nPlbBxuwdGRXg+FGcZKimIn+f2KAKCnX7RaKuS3ZmaRcSJTfahJbBFzJRN
	hEs07BdzqbTXkHjrcOynecIQXEuhlCtPl5enG6ksJFzPLE8nq6CPTgcohY3Jox9G
	lFTbsFqGeHbSxO7GU/hTw83OLdLct3qfATjfkYLw+NVeBRDowqWBfpEOaK0aveJe
	ZGSIeld2pkUrtCtjYISzyInfUvjtTmLF4/cSW4ERxeuZv7YHSEQlWuVvLii0JfPO
	FyAOLw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnjpf8nnj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:13:16 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-95266775625so25989785a.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 03:13:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678795; x=1798283595; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PAZG6GIxOz0jPuC4jtoCaFcPu4e23c/gW0ukXUJZkiw=;
        b=O/O2Sum7f5Um6m38G7zYTvuYGlZ5l3NbNnzt+QyadQD0yYGZbWaa8yABO77xzBd+xa
         QEoK7zcJumD4b+E2i74CsC79Fo8B8kBlBZi62QE+slbUVdD3CqX66lqq6IcGDJlqW7ec
         Mg8G8CUYiOs0IikLSWCZZQrqQPFkQdwvYpEi1Hr/pqKkcgcWDk3BlS1pCstRSdJQ6gqb
         ykgwWSN6fcmgO1M99SK8dU+SFCHWrZhNT3NUeQMRgZy+iyqLuwUfKLtCJ96oc+aJHyhe
         NeC5M1WmEUVlX/ggqO0T8F+khOmeYmknNchsD2mAJWHDHkSQaJJQb/iEckyvbjjGGLAh
         hGow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678795; x=1798283595;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PAZG6GIxOz0jPuC4jtoCaFcPu4e23c/gW0ukXUJZkiw=;
        b=W0/6XrFFS1sTPgK55vmEByJEjfQcwM7FtuMs4FCYe7/mLUPVwvxIVIoJZTBfeTfITM
         1+Yvh//ixXPrU30HvrcjPKZTxw0v/SPfO99+p4mKj3/iqZovf9/xC+FlL1LVakbrUqFu
         6n7Y3ESK/rk5tTNrbfR4N5t/Ijsqjt1vBnBhRhhceo7aQgJrWU14k3FIM9S96gp3fEUB
         /VPE1Lm2DilTOSBm3af+oHs8nwBbp+omShLGjCktJyNgTLfcltgx1AFVpoY6UhD3TsZ0
         2ePym7NyEy3KT3/pmweNV5hmoBhANmILuZ6sGGp83rtvR2fKFqdHbpCF/P0UTcT1Vfb5
         1oDg==
X-Forwarded-Encrypted: i=1; AL+hErHXnOP3xTxtb4PXSlzc5Clw8Adf4NQ5191V7L30QXnholH0Rxc9TeWubcsdkdhoGFB81dE+qDtPI4CXrMA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6EOc8C6jlruK1J7ssjqglc4sTUkqHwtwmGDlk+f2IABclscqd
	uPfTNDyX0N/C1yL0BW4plaFs9NKQ7gX6xeCcWIl3YSPLsPBxO4pGD1jrGZEwEg87rUCw7bzkqmk
	JcdJBDyvBWCpXomSHu3ygTQM17DZ/+tkhEciga7ohMt8urzrjgAfmakQvKbZRQ/Vjytc=
X-Gm-Gg: AZFdTZfg4rbH2WhdiFGueOnCxbdtJP1xjfJi6nGF11BajNF8xb1MX5XCEEnlecwA8nb
	CT0NxzP9PTFA4e3flI2GBPqYjxBXGvz9RZW4ho/vc1fOh1J5xuc0filrQ2L8e2whPdXms+piPOw
	tyWQQQ2oEQT2s1eqbIchlY6nZTVOD38ByHI84+citSruHx993WtM8E28USMGBTa1Lrej0mrSLcb
	gCxdZI9sQrpn3riTNVHSIfXsgYLc2i1H2iXVxy7gOiWtkH36+AeWuw78T17lhtpEdKO+cQTNuGa
	MiHN22JPLxzzwRMvBvBh39ddJB6OhfyBkQS8AiNRgMPVXQCiVmUkYQbNnMD4CUCYzOTeC4zGWZM
	y5jKAZwITldXRaxx7USCHDflVjcr8QHvKuDvudwX7+UVIiDDTgh1cwn6TikutyApXkCq4GIY5S/
	ld+NA/5tvPUQ9PXKIIhJCXU10+GwXlavGlaUwpOhbV9Ymr/HpobMtQ76pA63lhnG1SCniTmRhj
X-Received: by 2002:a05:620a:230a:20b0:94c:abda:7256 with SMTP id af79cd13be357-951de278c73mr159714785a.50.1797678795387;
        Sat, 19 Dec 2026 03:13:15 -0800 (PST)
X-Received: by 2002:a05:620a:230a:20b0:94c:abda:7256 with SMTP id af79cd13be357-951de278c73mr159711885a.50.1797678794976;
        Sat, 19 Dec 2026 03:13:14 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27d11bsm4625791fa.20.2026.12.19.03.13.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:13:13 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:13:00 +0200
Subject: [PATCH v4 4/6] arm64: dts: qcom: sm8150-hdk: fix FSA4480 address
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
Message-Id: <20261219-sm8150-display-card-v4-4-693ea967f968@oss.qualcomm.com>
References: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
In-Reply-To: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1089;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ECTUFgtUqudJY5qusYbII7NG0G1SrokUzlAf+SstO7Q=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJma7/X94c9OUPZz3MQVLvZ+yNHECngcIKQXwl
 bizArU6tleJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZmuwAKCRCLPIo+Aiko
 1dc+CACmZ7nkOEFdo0/RLieGsb0l+vDTY2OabMcsQvWD2e6MyYkja/O+RRZQpZl/UptdFWZ7IxO
 ZWadK9mu9sKKutX+pnwtbO83Ug6nYGkDmyX1QXPrJaSSLREKnM1TGIeowMQWnUX8+cMZgu5jycl
 RCuiYWeE1/g1Gcv7anGh3t1hNKhKdLTJ9Qg5t3d1KmsQBa4TLtYvzWcCWFbqv9vYiiK0FFmEttZ
 8KPo48o/WbW9xPV39ptTUS8sYAkHy/4F6IUlMnCVG3EqZIEUozL0d7hyiYFH8DJdar6k00G7YLH
 mofTqsoVKMeGWJH1k6SxERGRCHTxHpkubPQpWvNIWi1w7gmH
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: ZOZwZpEhG1Saf7zloKolllGxmBQCYx5b
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX6TIBqvCs850T
 YhM6/jcZF49ZBxWr6HwlPSGqzws1TPPxwQet1zZURNw2/a5EfoFiK3s8in20HT4f2/qxNqyxHS0
 PRqWDBTDGvX9gRg8bww+at4737L/Cfs=
X-Proofpoint-GUID: ZOZwZpEhG1Saf7zloKolllGxmBQCYx5b
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX2nWkIEW4KGLE
 Lc4fGz+XMuLW/kjg8Hc6s6ZtYBtfD8zuUxsRGh3AT/b88JBIr7iTqw+AFKARBEBm4gRmO7V32k2
 B3YH1l6g2KO9m/49eTS82BK1QbQWTLG6tkg3RIMl77vnSsRtR/i4g+LFqCCsciarBRCEcvZ/P96
 gdcYXVYJYUCh6s3WG548lk6J110GlorNReEhptid6DPT3uYeoPZtdZVbOOwWZy48UKFwfpXh0h0
 XyN7iaq7qvx1ibLs1bWfMLdos7QbMbZSUUnRr4wQDETGjlq1bHcJvyTuPYNbTO4v+tfZj0Ene3C
 ml+JgYzVH/1hV1kfSyDAL/OEjD44M7ZztQSI3uDri5L6PSO+TEU+xBMhWCfV/1u8WqNbI/BOItx
 ZjgN9Ka8VfAMS7DQfA++9/ZG2r9+6FXPVKs5rrZHroGMYHQ1qs56YU77y6DbmJrUyxEG2thnOQZ
 yyg0GlDkLihVuRCffRQ==
X-Authority-Analysis: v=2.4 cv=J/o/fwnS c=1 sm=1 tr=0 ts=6b2666cc cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=a8YgrFIUZnlsYaPg6kkA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

The FSA4480 on the SM8150 HDK responds at 0x43 rather than 0x42. With
the wrong address the mux driver fails to probe, the Type-C controller
and the DisplayPort controller keep waiting for it and the display
subsystem never binds.

Fixes: ba712fd55c7b ("arm64: dts: qcom: sm8150-hdk: enable DisplayPort and USB-C altmode")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8150-hdk.dts | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8150-hdk.dts b/arch/arm64/boot/dts/qcom/sm8150-hdk.dts
index cdced5c848d3..8f4ea981bb89 100644
--- a/arch/arm64/boot/dts/qcom/sm8150-hdk.dts
+++ b/arch/arm64/boot/dts/qcom/sm8150-hdk.dts
@@ -434,9 +434,9 @@ &i2c4 {
 
 	status = "okay";
 
-	typec-mux@42 {
+	typec-mux@43 {
 		compatible = "fcs,fsa4480";
-		reg = <0x42>;
+		reg = <0x43>;
 
 		interrupts-extended = <&tlmm 152 IRQ_TYPE_LEVEL_LOW>;
 

-- 
2.47.3

