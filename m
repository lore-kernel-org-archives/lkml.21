Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018702;
	b=AIwKm0i2/hp0MBrBu5fjJpENTebr2H/0TzgDclHgWSAZ6pgfckEJXyIO2dfYNgS21Nuj
	 8ToUd9Gsx+fV4v5RlZGlLwP5BAEhWtsGr6OJBqtSSLiIIEo2PPvhuAhfC90QWFPIxJN4/
	 0BPjMQOAmWrjuSTbwpbI0nUV0pD9ln97CtxUQd9vXjdvVEN92tYahED2EByTTAiu6/SBY
	 Kk1kx5pvQrpEQqP82d8YxnjdPYyUFvtABR60k7fFb7kSfVVYXVysanq0f/XMt0RQk2HiM
	 812qDvsDgmvOWs6P/hqqDvMaI6heZ1UyUtHAxsSJsSUw4NXjBr6jDDETkmzHJunrIBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018702;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=C22Vc4CXH9yHV2yTucTrb27aUauIuv2ESpuIOzx6Dd4=;
	b=BgRWZprfiiGXkghdIf+FuHBtEtfa63KtOWHYxbufEiL8KGlwv56YIGTo5sAfVBnx0MYS
	 R3YTMQaCYin7A9qUPXnOSPZra1ybWN5C5FINC2URfQEWbnLYNIq5fH6Lph6MnXag8d5Bd
	 3q5K5RZhg/9bqMcaAWu/aPigxqryYph6cc+jXTYQRiXhiTECB3Z9ilRozOFvxWw/yCfpR
	 dip0WPb7d6GPlmNt/JyRvXhorJK0L+CxRO3EqXganoNN2A9lEvX2DMj/fKdLny8vQ4kU9
	 IqEEvgrtFunmezTuhpWCKWI3Ub03WYuUIVBMjEPvn5Oqb1fvKOIkvUCtdIwTKd6xOyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cd9FEkTo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MLGSeIRI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 324F8606A338
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:38:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 324F8606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cd9FEkTo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MLGSeIRI
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pHXx1864271
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:38:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=C22Vc4CXH9y
	HV2yTucTrb27aUauIuv2ESpuIOzx6Dd4=; b=Cd9FEkToDuN4LUpcDeEDUKL/iX0
	OusjM6602EoI818MNZ+QNKEeQ3WuYlL2Ojar5eme+PKLbbVHXINmHe/0E6Gd9+ET
	JozEgNb/EbfxHOVkom7/150XkY3OuhBSrie7iUCwi3mhiiN66l/Z4qmrMamwFzg9
	m3B9yrO2cKUstsznWb29k6hO/XWF47CCFf6xIOHXq+KfO2iAxKq/1abrDWdngAMz
	Xm6YbGPzGFEeu3ABrKJaXk/GvuOG5QrBZxnlqaSMlV0ZJ4dTBVuGto+6/0vR6Gt+
	K6SSbTyFc5CyJNHF3aSzXoqfXPm5LLtSsgxwAvMc3AMeXQGw+2TiXLC0xRQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr0bgacvs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:38:21 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38aa8523538so1748797eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 01:38:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798018700; x=1798623500; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C22Vc4CXH9yHV2yTucTrb27aUauIuv2ESpuIOzx6Dd4=;
        b=MLGSeIRItYUm8yBRE9mR7n6w8DkACYUXlGmnvR7BMW93G1JAD90JcB9zTsXxFThUDw
         m67XSZj/K4IQokvxKzxgRkOmkPy4mnANSJ5BKaLzM5oRaIzh9Z0RdBzUf5cjwiW5coaT
         Yb1XNdmM8BHUrnoK3i0q3Vvsr0XxJW7LrZn+vQ3on5bWpoUcRPtfutgovj7ClhUifmwU
         6zNIHjMujW523nArOQJV9832JQTuBFRaJgQtDfVEpOzo1brJSrMLh38GQQn4mUFSjC2b
         ZQs1pSHc/UlLUHzNRphLAXF6tOLf6bIialFfZCrbbA+BWBVy3kzlAbCyxuCg5tC2FwYK
         c5Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798018700; x=1798623500;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C22Vc4CXH9yHV2yTucTrb27aUauIuv2ESpuIOzx6Dd4=;
        b=b1QrQnctzq3/AUyZTWhsX86I6zmyRpquPdm69VNHGsBFHrsnNB+HS6E24K/KNh/HCt
         pfKSoU9zO8oudZDbYkRf7bTdCguUG+Bd/5E8ANVYLCxg5Deemspvk8+S8E/RV/STtQKD
         8boQVd428oPN8atvGLs8dMVcVnfp8PA1DJu23CuKz1Zrro1m6N3Cj3+pplMUuMaWpN04
         wYurpjVJebFl9mHJnNqCSIW8E6+CxHf75nBf2ml7NE4XiXJbjMBrMv+nkMZv5dEXCfUX
         uFVXnrEVBVYiiU3RqVW9FU0yj7gEBhlCaNo/aTng0IHTBiJXLxSL9Xb5E+XLLBgbVcmp
         cBvw==
X-Forwarded-Encrypted: i=1; AL+hErGM/lNNYJF2/DRy85jOiPrmIaX104IaQP++1tqLpoOrom9JhKzXlgvdTuVJUa81Mswo5xrxtx6s2R/2ah8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3DFHHi1IjZ4vLFS/vcvWKwfnQw6p3LXw5bWoTkwaRbpvUEFTW
	E3sOgH1RSG7wW9PhR+9E5KYzYoaBTZqot61tZxPjDDEEyn+qAosHPW6MgaTqgoV1Qp5R8PrWxnG
	xxBRR59JD0KVrRmg3pbGEyymzUjV6T7QYJF0k5+Ol1bZCnNZyYT+Xc//jlPXBQZmdAKyliNOEOU
	A=
X-Gm-Gg: AZFdTZd2I/k1DPOrZTfXmJFDSCVKW8M52BC4bKUPtNdRK91xOZVFL45Fg6aUfLZC2iD
	5nnDDE77+9HRZO9CZLgSmPix9n84QSIVvyDrfhNGBDcJ1gpkOIS0Wg73isr+CztAXTWfFrT1tAM
	ALiHodclzWfDAS3jVlzuNmj42R8y88eyNuMbGedKibSHzD5Nwj16TE0a6xhqPLFTXBHPgs5kd3D
	CoMQcHf9ZXnN+5R/Q4ftHEa7tdCKAZrRTqr49D8NQ5CGvVoDudXdvisp7di/TWeQqf7sGQ9HhNM
	DG5wxIDD+Ei5kYuuePqGV5Sh5AQ+FnF3wzsOGrRHbH93h6KDQiFySjcQ1TQTiq9dCaEnH+29GIW
	8waXY8cnYG7xLHWcidMX5skCh4k1x2lgk48uoOBXRhbafvz9ikGe9CBt7QwMzNHxYwgzV8EaNrr
	rJwKiHsRJmvx0+NXQbRIt0MGuWiFPAcSoIhxYTPNl3560=
X-Received: by 2002:a05:7300:f692:b0:38a:cc6b:bbbe with SMTP id 5a478bee46e88-38b2788a73emr7003979eec.18.1798018700273;
        Wed, 23 Dec 2026 01:38:20 -0800 (PST)
X-Received: by 2002:a05:7300:f692:b0:38a:cc6b:bbbe with SMTP id 5a478bee46e88-38b2788a73emr7003945eec.18.1798018699739;
        Wed, 23 Dec 2026 01:38:19 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm2902617eec.8.2026.12.23.01.38.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:38:19 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v2 2/3] arm64: dts: qcom: nord-ride-embedded: Enable Ethernet
Date: Wed, 23 Dec 2026 17:37:41 +0800
Message-ID: <20261223093742.1029267-3-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223093742.1029267-1-shengchao.guo@oss.qualcomm.com>
References: <20261223093742.1029267-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: UQtfi8fCJeAqH5ACUb7S-zgCnVrsphqN
X-Authority-Analysis: v=2.4 cv=c/0+0h9l c=1 sm=1 tr=0 ts=6b2b968d cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=dm0kK4V7rhJzIJsTRj8A:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: UQtfi8fCJeAqH5ACUb7S-zgCnVrsphqN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfXwnA4pyfamKhs
 qJmD+TUL2zMY9CbWS83AeCV3LWitqdzEaHwUfM+6IIp22AQHrhjONjlmEphlA3BfvERjWNRhhSN
 XDXHtCLUnlBZkvKRyf83NgjPfgm8fw4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX4f83jdh6OGI2
 hRj0+jI9O2Sj1KmrZLj1c/2F74mQqVcu8mqIfuia1uUGRjK+C3QoaQNDnSZM/FZGmX6FqX5t61B
 Mrvu8UX/5oHJOVDaStxyipzKcgHWD1Vva6kloJXnrgOan71AIBgFF4Z4gcvcGaW4zt/NTTpnTwx
 5nWzzbkIlx/eUlUgpIVtjrCPiVGy6wr+sHtrLoE1t5V6yKCAH0mYAxIHV9eiXX4FMHlMvcdao85
 MH3k4U05ctQJaEqi63NisqpIyF2ppakoXTyjwqACAI6EM8iJMV7AWq5zqHegFZjxlgX3pyPdvZo
 0DiFC4H8GpiQqRFgs35vevP0PbOcv4n3Cjx9TmLzBB0EmNIFrNEts8viTC3qbKfJyfBtEBeiqRQ
 BSxZYkI7MlSCpUsVBLZ4oTPSRW5OoHiq8ZNwi7hwxTt0zmjEC07cj+i4Vb9iXD1EFJjY4W+ejUH
 S9TL2vRYmneMuOiqfrQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230036

From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

Enable both Ethernet ports on Nord Ride in fixed-link USXGMII 10-Gbps
mode for connection to the onboard firmware driven Ethernet switch.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 .../boot/dts/qcom/nord-ride-embedded.dts      | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
index cc1c39a1680a..e4a41c5d29b1 100644
--- a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
+++ b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
@@ -778,6 +778,28 @@ dai@196 {
 	};
 };
 
+&ethernet0 {
+	phy-mode = "usxgmii";
+
+	status = "okay";
+
+	fixed-link {
+		speed = <10000>;
+		full-duplex;
+	};
+};
+
+&ethernet1 {
+	phy-mode = "usxgmii";
+
+	status = "okay";
+
+	fixed-link {
+		speed = <10000>;
+		full-duplex;
+	};
+};
+
 &qupv3_0 {
 	firmware-name = "qcom/nord/qupv3fw.elf";
 
@@ -831,6 +853,20 @@ &remoteproc_cdsp3 {
 	status = "okay";
 };
 
+&serdes0 {
+	vdda-0p9-supply = <&vreg_l1h_0p9>;
+	vdda-1p2-supply = <&vreg_l2h_1p2>;
+
+	status = "okay";
+};
+
+&serdes1 {
+	vdda-0p9-supply = <&vreg_l1h_0p9>;
+	vdda-1p2-supply = <&vreg_l2h_1p2>;
+
+	status = "okay";
+};
+
 &uart15 {
 	status = "okay";
 };
-- 
2.43.0

