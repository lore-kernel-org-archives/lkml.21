Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603448;
	b=vXWV7e40l1WY4rbCEGn7Wh5gEG5lMEZRkzjiyMS0v6LQtaFjwVI+VzJKMVM4vFyyhmjK
	 jvnn5lfqSeTsO8/O6oR/9LSHjpnK53yn4STNIx2BRr6TnQzdm1Owtmj5DlCrs38IvB5zR
	 ePkBYvjUCxspOa5PjOD21lqMakSrBOFL087XkMg1nZGPVF01mIWIc6dOHgQHKXHkLAH5P
	 uNMqr0bsXPlyK7/WSiSbS1Dkp3I/uc/PK4TmM7m01z5SQy98lIUeIId1MtYERHWGMi45s
	 JjR4gvY4qtpxk5r8WXdVPq5AC2olKhan8+5DJ2FjqVBPwq2O/hIl2do3MNc8wcwVDBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603448;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YFqb2yHmJht92o0d6nvykLLGUiR24GpBOglq9EWIeQA=;
	b=vCnaJ4Z65w/QIehX1yFnUmMXVKmFNSFvcGhpAzYpS5AXD2Ec50DLD0YBL+5woGDI0Kx/
	 BfiSw+PQSnX6A4cPOk9HErL4oLjADCNyTjoGWvsNSwLfLyoFY9dCi3DBHXId+jhY2DDTo
	 K4bYEkGkmudFASZBob+ntp5RMuUpis9yZXf44wBzRzGI/qDHH5LLoXsnterJvV2LcIuDc
	 mt5KMUTTGLhPGUyI3wdPP4YGlaIGQz6dUDRS2fyc3fRD0mvEh3laPbGNED8/H04iCMkcE
	 ZATr2JnZ0V6dJrngRy1yQMa8ot2GQ3liGMLBFEYS1FNbVSvEVmQif7YY5rc6MMaBTDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CLuRwHpX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hdpk+HP8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B441E60A2603
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:17:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B441E60A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CLuRwHpX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hdpk+HP8
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BICSBbB1633913
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:17:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=YFqb2yHmJht
	92o0d6nvykLLGUiR24GpBOglq9EWIeQA=; b=CLuRwHpXR8OJVr75tXATCjcHRWU
	8gORPChnHtX4CxWns1NbnIIJ8+5vv/NsytlJ/tYG+XMi2p5F9G6Dg3gXVbMQgZfL
	rFYevvZ5tz1sN9GzdvTGKid11XAz+3mphZtmF+Vb4Md3tWnXnePVVym1CGPfYQwG
	RhcagFxjJPHWjfrPDmguJzlM9rl1ppLkbTIl9kB12op97L2Qfi7teYAt/8laSHpP
	KYCw6p/2aresHS1oCqtRcF8uBQCRy2iOI/u4+wWxD/15a2uD63j6Yot4arroiCSP
	ylLWbO70vXUWVRt4GcX1BaSch60s1OlKFvPlCQeHI4x4b1k2Rprwtw/mWHA==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn4v3rd70-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:17:26 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-990c957f129so649756241.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:17:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797603446; x=1798208246; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YFqb2yHmJht92o0d6nvykLLGUiR24GpBOglq9EWIeQA=;
        b=hdpk+HP8YSwkiSvioIcFHop7+U9aqX3W3ksXg9NWCjMYVEryEqQ1vaD5m7svc6uT78
         8uj3vGKHYYi6cpH5zRjw8EaKvw8VtZVPolrc8HBaNH1flKazrqjGXNI1dmR/UGATCSzn
         IOXU9BsZyKynqgwSj3r6lviYEZJlk8/ZYFLOmdB6p5cr/PPweBnNWM7G/vbUW7M8KWlv
         fpBCEjog4gf/8tafyw051bRU7uI+YKYvZfaRGCHiPblYdBs9DDawZmW0XpiAL8WhflMk
         Y7+NFGfAaOhMdAxiDGl5jt3v4+I014Pz98XbMmXrT/kplOP8/tE4yyimjv9uwBTQ3XFV
         z5xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603446; x=1798208246;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YFqb2yHmJht92o0d6nvykLLGUiR24GpBOglq9EWIeQA=;
        b=dRQ8eIoMTyYPgF2JjSnxyKMrTs+3Vfg7GdctwsvHO0WCv3ifiBWHNkWSCtlcVQpGRI
         EHN8HefHneujtchaI57STRVbGhMbQ+kjNYBYlcQw9d2pgpn8DqBNx2Ph4GG9xuonz/bk
         99l5QUoYNEftOhuNIQDK2ZVN+PkqYnS5R6B+HFn0z4YRe+dEzimv1/9Y5prERBM/0PMw
         4FgvGqOYsMzsMEfOKImazGVF9TyMuhK2BJL6iKwMF2wthxRuiGoMN+5tMiHX85wmzY1l
         NykAk+h5rBGVKggEO93m7ej8hRxjYifoiYuRCvJfZ4rIneQWyZZwTDDjzy4PR5Wu7DG/
         ZNmg==
X-Forwarded-Encrypted: i=1; AL+hErGBozeJCCNEi/S7fMTwKFCscpzONLPpVp9Ytpe6hjUFtFyHzF7IcURRfr+4qDRHpaowMNaOisPJtniuvHc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGh297GKhMDTk3fcuwmCS5j2fsKuHWmkqTINFrk8uoU/80KJVe
	7L+zCE1YTCZOiAx3/KvPDOf9KCjQFZ1nY8prR56bjVqyfZaz/u/TYR/iv9ugiL+JBXrmKNtXZ9u
	KhoQ31Z0GyvKUu75CThm1MoWUob6khdgxKGC1+LDzK6//Pjf65jJ7IYW1wGd9puX5M5s=
X-Gm-Gg: AZFdTZfTdkkkknNAFKGo7rLHgWPthGMXSWdXcrvzDbdQ4i1ARqTeqd65AkIQSeuXRKa
	dKfoxnKgMyT/E5RONqc2gSsw2Bu+PGnq0o5SfsvBL5fi4pArL8f4p7QYGq1fTH1QOqMhtZ9TjUg
	CC72avtFtSerTRUAEPjDVmuGtjnSHdoCA5I7p4xoDyqo6DB1uedcgjtIfrktSRhIBAdc0y5acJ+
	uh3tekgoSYghYroT/oJQ6t8YQdoolEztabrosotqvWWg8TNyEWrcxmlQjXH7Mq08QNmkJoFn+YT
	GGOszywoL6akvp/GDZbLm2iP032fQzB6EtW1i3czf4UsQWMPDYxnAVqc3mLx8DAoqNr7Fq5E1Do
	vCIrcI0Uy4Z17iBVW3PvWkt8SvIL2UPWGIuE1sgSP8WV41Ma0JQTw7rUnZVOLCNFd0vvuCBAGQ2
	T+MZq+xR4C
X-Received: by 2002:a05:6102:a4f:b0:7d2:7707:e6ce with SMTP id ada2fe7eead31-7dd8afb381emr10851137.9.1797603445928;
        Fri, 18 Dec 2026 06:17:25 -0800 (PST)
X-Received: by 2002:a05:6102:a4f:b0:7d2:7707:e6ce with SMTP id ada2fe7eead31-7dd8afb381emr10826137.9.1797603445480;
        Fri, 18 Dec 2026 06:17:25 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0681b1f9sm11700015f8f.55.2026.12.18.06.17.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:17:24 -0800 (PST)
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
To: djakov@kernel.org, bod@kernel.org, linux-pm@vger.kernel.org,
        linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Subject: [PATCH v3 08/10] arm64: dts: qcom: sm8250: add the Titan camera NoC node
Date: Fri, 18 Dec 2026 16:17:02 +0200
Message-Id: <20261218141704.3506896-9-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218141704.3506896-1-atanas.filipov@oss.qualcomm.com>
References: <20261218141704.3506896-1-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: zci2pjP4rwoakgpclUeR0OHvQOMv5uAO
X-Proofpoint-GUID: zci2pjP4rwoakgpclUeR0OHvQOMv5uAO
X-Authority-Analysis: v=2.4 cv=dZYVTnXe c=1 sm=1 tr=0 ts=6b254076 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=Hf3ziJuzjxKbxx8xgMMA:9 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX1/gaho2oRc/F
 fTbVG9wp/C7II5cNy8ePCcXcM6loyR9wJJsQfTIP9koMtM73FrQ3zhsyiVMQrAbhG3RIIAckkiI
 QlE0zmE3H2eKB5AbtDGkJ5NV/KXrjGWZVsoOKlxnX+uCSURkA77BPN2mQWrwEiSa0GvNpwWqJ/L
 Mw2+4o/Wk+GZQHD32T56JlmGxHhmmcan2edvYwIlSVlIKuNq3eLhgQrL2sH15EQRRtH/Loe17uQ
 ERxocgclRXyXeVGfnEgFS2/sRD0m2Kg8pNUhgFdUAnyu2YBOiypl1/JQAxVQDjJu6axM/dVCNf9
 c7Y5K0CLiidcmVfvmYiuKFxzynpw8U3GAJZQVBGncrap/Qp47iBWWhTS3dcry8GrsGUDnBaQ/1o
 oMZ+owikwQs0xDll9K3+Hti48xW9+e4TLW0NVsHtBXQgZjlY+b1B9l5u+9jGHPXaIxt6notBr7S
 HS0wBaRzKeQ1yjxtsGA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX1pbC8LaStfO+
 t9L7vlW94eYSZzyj1h+WRLPJjnXcLAyWTBWsxV+hu4WU66WPzHkNqoKDmNbLIp6dLBh8RGwMXrj
 2LyHAgUypt3TCErqS9NJ1aX9jQh3yJ4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 bulkscore=0 suspectscore=0
 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180056

Add the Titan camera NoC node. It registers the camera NoC
interconnect provider, so the camera clients can vote bandwidth on
their camera NoC ports and on the camera AHB node.

The node is disabled by default.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8250.dtsi | 44 ++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8250.dtsi b/arch/arm64/boot/dts/qcom/sm8250.dtsi
index 992284e64d38..85f7ac2de269 100644
--- a/arch/arm64/boot/dts/qcom/sm8250.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250.dtsi
@@ -4407,6 +4407,50 @@ videocc: clock-controller@abf0000 {
 			#power-domain-cells = <1>;
 		};
 
+		cam_icc: interconnect@ac42000 {
+			compatible = "qcom,sm8250-camicc";
+			reg = <0 0x0ac42000 0 0x8000>;
+
+			interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&camcc CAM_CC_CPAS_AHB_CLK>,
+				 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+			clock-names = "ahb",
+				      "axi";
+
+			power-domains = <&camcc TITAN_TOP_GDSC>,
+					<&rpmhpd RPMHPD_MMCX>;
+			power-domain-names = "top", "mmcx";
+
+			operating-points-v2 = <&cam_icc_opp_table>;
+
+			interconnects = <&gem_noc MASTER_AMPSS_M0 QCOM_ICC_TAG_ALWAYS
+					 &config_noc SLAVE_CAMERA_CFG QCOM_ICC_TAG_ALWAYS>,
+					<&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>,
+					<&mmss_noc MASTER_CAMNOC_SF QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>;
+			interconnect-names = "cfg", "hf", "sf";
+
+			#interconnect-cells = <2>;
+
+			status = "disabled";
+
+			cam_icc_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-300000000 {
+					opp-hz = /bits/ 64 <300000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+				};
+
+				opp-400000000 {
+					opp-hz = /bits/ 64 <400000000>;
+					required-opps = <&rpmhpd_opp_svs>;
+				};
+			};
+		};
+
 		cci0: cci@ac4f000 {
 			compatible = "qcom,sm8250-cci", "qcom,msm8996-cci";
 			#address-cells = <1>;
-- 
2.34.1

