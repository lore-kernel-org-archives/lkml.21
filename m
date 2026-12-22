Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954519;
	b=s+/1p0yEFiWoK2FURIG18xKZV327Mh6uiKCBLps/vVjV8I0Df/M4UZ9ExZpA7ExD192S
	 FQ/F8zyIHan/sl29flFmd/ZlrNgzxVyEAIn1mVFy3GjkydiW8hv0cw24RQrMb0yYfdJln
	 hqSwZFuQK3W7WN+SPaPhAxijTOElvLyelvifD4khJ1CzzWMA9rPZEItUK1K6zqxmqM2Dt
	 CTRcOB28L2lbL033H+Q8xf5Zw6VXKaCnJ3Nw3Q6PQGWWtUdVyqFlA8iEw0zhhViejiUKb
	 axmVhC8JPjftaLVp+/91C99WLX2bYsLSOZECv+M6Qh+0mQCGueKee0ruhxMHkP8fiug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954519;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WW3sfT5nJjbaWBWNwTwVNA+2ZLXLZqm4Re7POP0IxCE=;
	b=Qwwua14tV4t1WFFCRHazfpqqBNqdK9fN3eJwdKnT6zFvdbMWBvMkY9Edmrn/25GXeE0H
	 /P5GpmKM/eejVP9fhTmPyEKuX+cDBrW9k6yv46aBVaIPpssRKc7ZMypC7nojsKngdiy+a
	 LeH45/V+uCrXo795wCdvMLaNSSvI8lI/rQETBX65vM/kG+m0ZmFbjicwIB+HDVYnlA6G3
	 I7gkQ1cZXWKt7fgIApH1BToqRv0bOM6gHbqjObAaLTfdUPF8jTGmLf4T/lvjdz97reJf9
	 gGe+Ax3c6gjenhOR325EIhMG9rMkdOPXWhsjikAbFTae/QOtMm3puKhQiYdkceRsi2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="E9/JFg5G";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=USdGl8oX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCA5760A260F
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:48:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCA5760A260F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E9/JFg5G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=USdGl8oX
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELVrL1304023
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:48:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WW3sfT5nJjbaWBWNwTwVNA+2ZLXLZqm4Re7POP0IxCE=; b=E9/JFg5GKIda6MPS
	XsKrh1wBL0xIN7J18BFETi4T79uOTkXKJAWMQbjhMO6PDq6zGlHRN9Vi+TrLeI9y
	WMrUtYpSn+N6NYSeD1b57FKk6bCQdIAs9zJ6HPboMZv9VYCrcmnu7Td2LBKFub3m
	89m/QVNCiwQo/Rfsdl3H3CLEBhSMhmrnMUVOZEIGZ1rQ89eCuPF/tBK3rshm4iBA
	1cZd1Fkvw41b8hnuJegdqKvTj7RbjcImStC7fJf0likn6RKkxezwLjIuobEy5k30
	G8yD4sVyi+KNZNO+7sdXrfm1D5oEfopWKkM7P4Ltr3AZj62aS/7+lD1Hrm/TxlbI
	3MNryA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj5ta968-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:48:37 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-953c4593936so172729585a.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 07:48:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797954517; x=1798559317; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WW3sfT5nJjbaWBWNwTwVNA+2ZLXLZqm4Re7POP0IxCE=;
        b=USdGl8oXrUGkoTWchWY3BB4aZ1tat4wP8EE0gBFnX+594yYMsO/yq3zutDttOOp7Mj
         taQSIcyv8CXCh/rV4ZWgjTD8geYUrUfkvpz8uaLPPJJUjWMhxdGLlQ2iJ17CFjrZD8IW
         EhC3ye3q0zeLojm/VxlQ/J9NGPMKgQKn66EUNYN0h1GW/4SAKV3f2/OSxex4p1FGtmrl
         pnmkurB4YhyWrnJW9aJXmhLiwe/MK/uIi2zzKfaVg0eW77Ocyiame3DsUTPXJs1wXmto
         wsg1pHi2AtmD/ElKSCHeMCHeJe+df/ajcT9XTu6DUNMTdnSZgS8BnMWyBKZRasNkFzZk
         MBfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797954517; x=1798559317;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WW3sfT5nJjbaWBWNwTwVNA+2ZLXLZqm4Re7POP0IxCE=;
        b=Q07wAWlz+knEDcJRIzY4Sg7x2f+LMYOLWlAldClkuXhhT+JKsYTvuJkiYspzWqkdQo
         9vsZqM3TC2S75sDVUGLFoB4kW25B3YTdn/zzQ29AynT9wmtzIrWLFNJf/x4p0wQszTmm
         6sqJ2tJu6cJ1Bz1dbvhE6vOxj6MbAwwDW5K8flY1tcA8n2MdC7RXb1qcL4Ey+b4R+FSo
         t/hmWIL6CCkgRENeocmDKFymCiRkgYYorECeU6agocSXVh6yYfLmZgOhApt4SsAgjP0e
         +y1iWDstNFG62eXGsGtQ6n7a4BNLieSw5Ox1DTwVv/GstH75dYBQ/rRbMlE8Q2QPzbRr
         zRqQ==
X-Forwarded-Encrypted: i=1; AL+hErErH7PP+AKBqGP9vM+qk3A6LWY+wYPDz3gCtKK+ff3k4lOqMT65EPMmoJbh/+7WWAbO1rnee/e0Vsyfs8E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEri9s5TS/nkBpfUw18ZOj6T/g0jAhiX0+WewGyetMiIAWcD40
	doYej0DGUV25NmAICX77UsW2EnCXXmcUlnY1Inauzk4ZyE+V+OkjFqHYztgW2KjPm50iQsl/jKe
	w721BVMJqalTPPKjiBdnNdA2sT4cbMD8qFXJsXNbzIq/8xlt8K6oDf5/q4Ty7xr0nS8w=
X-Gm-Gg: AZFdTZeObufR0oq87Jp62rOgLKvZy/LnaCBCFZjpsFwdBMAZU30413j/brnun2td6/M
	lS0PjtwNDLJZA9FEgaU591OW03ej91tL6NB10+CxwvGsIx1g9EWr7n434TfHf67pqe0dDRL+7Vc
	YiW1HGaBLTTh4O0TTrHQ7EIsiyXrWgNqVQpRFDi1W3pU7CwHZr02p6A31EH+cRQ/WpD0BHy/4lv
	zZzW7Ju4L3vpX+tsRYDyDz/Pt5F3w0NLTkC0WWzm5ooRszAeJMjLQ0DhJpg5h9fDW+0ypxRcv4G
	iqy6WFi+xEXdfDkZ8/XgfnUbmDyvOt4wXT7XTU7YcuXlMMLHNMSQAFKZZHRWuweeC73DzATl4XW
	UCpZIAThzPnbbxRDP8HDYhqg42UVOgIUln0mi5irV0He0ZtfShi0SI5uyKLiucxp29KJybD3hoE
	5LiA6phFaxgerHV9K3V9m4BGSjSQ1/cr+KVa0wCi1WXIfkreRWwzWfGgLxHKT/b4pfwVsoypREp
	rz5N2QqiuhcxA==
X-Received: by 2002:a05:620a:f04:b0:94a:934:6e97 with SMTP id af79cd13be357-9562be121f0mr391379885a.50.1797954516995;
        Tue, 22 Dec 2026 07:48:36 -0800 (PST)
X-Received: by 2002:a05:620a:f04:b0:94a:934:6e97 with SMTP id af79cd13be357-9562be121f0mr391375485a.50.1797954516514;
        Tue, 22 Dec 2026 07:48:36 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm256357305e9.1.2026.12.22.07.48.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:48:35 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 16:48:27 +0100
Subject: [PATCH v15 7/8] arm64: dts: qcom: shikra: Add OPE node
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
Message-Id: <20261222-camss-isp-ope-v15-7-ad8c9aa52cef@oss.qualcomm.com>
References: <20261222-camss-isp-ope-v15-0-ad8c9aa52cef@oss.qualcomm.com>
In-Reply-To: <20261222-camss-isp-ope-v15-0-ad8c9aa52cef@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>,
        "Gustavo A. R. Silva" <gustavoars@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bryan O'Donoghue <bod@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-hardening@vger.kernel.org,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Authority-Analysis: v=2.4 cv=XewcX455 c=1 sm=1 tr=0 ts=6b2a9bd5 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=EzCDy3pf2FPqfMyO2-oA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: sFh2296OD1Oo7vmWAs-kigaj8JUfF4dy
X-Proofpoint-ORIG-GUID: sFh2296OD1Oo7vmWAs-kigaj8JUfF4dy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NiBTYWx0ZWRfX31u0kp5++/ER
 XIspUQ/XfyOjqCo2Rud3TaVeWYGNmuTXKRyluQa7UrjQeniZnX3GRScdJom6NdSy/QA+7ODrZ/L
 ytWI7weqRqurozE8276f+FfedxPy2aw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NiBTYWx0ZWRfX4GZypw9ktBY9
 VY91I+y4TCS2BWAUpt49QCOiCOVPwo2hBJUlJOLi19FRbJ/4w9lNjm7ob+JJ50WhNPprZ5J36Tf
 j6PS2XEW/BHxV7Mvh3M4PGp7vkVz9QRIpiKqn4ZcF2Jmk5HM0wY3mWDuoU5lDWaAoydP5g5GVhP
 ZeG9LKkC96alOIo8J3GxllyYAtJin1LXEg0ki7KpctziyLcPWTaByImn108QMOwt3j9ciUjcOye
 gYFUfE5ipLrE80rI9TKPIQa8L+1WYArDhiAKkG5+773swU0gbynWf4E1iqKfpK2kKtApkSb/JXx
 UqVo8oOrGpZRjjV86GV3/TKFDk0WCcgkzjlVBVxgYTGQdPMb68sVcy/fdUH2QhTSPTWPxW3Kyzg
 s5BPQ8eLjBsvHy5Dr2ptg7ZxSQHnYPvH/qSWTeqr9ZrssbLU4zaKqwrEyClFPTShAJZ496Urbga
 ACv/o7Rn55NH3qktnpQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 phishscore=0 clxscore=1015 malwarescore=0
 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220046

From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

Add the Offline Processing Engine (OPE) device tree node for Shikra.
The node describes the six register regions (cdm, top, qos, pipeline,
bus_read, bus_write), clocks, interrupt, interconnects, IOMMU mappings,
and OPP table.

OPE is a memory-to-memory block with no board-level dependencies, so
the node is left enabled for all Shikra boards.

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Tested-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com> #Shikra CQM
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra.dtsi | 76 ++++++++++++++++++++++++++++++++++++
 1 file changed, 76 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/qcom/shikra.dtsi
index 6860db175698..9eea7c6e7157 100644
--- a/arch/arm64/boot/dts/qcom/shikra.dtsi
+++ b/arch/arm64/boot/dts/qcom/shikra.dtsi
@@ -2322,6 +2322,82 @@ cci_i2c1: i2c-bus@1 {
 			};
 		};
 
+		isp_ope: isp@5c42000 {
+			compatible = "qcom,shikra-camss-ope", "qcom,qcm2290-camss-ope";
+
+			reg = <0x0 0x5c42000 0x0 0x400>,
+			      <0x0 0x5c42400 0x0 0x200>,
+			      <0x0 0x5c42600 0x0 0x200>,
+			      <0x0 0x5c42800 0x0 0x4400>,
+			      <0x0 0x5c46c00 0x0 0x190>,
+			      <0x0 0x5c46d90 0x0 0xa00>;
+			reg-names = "cdm",
+				    "top",
+				    "qos",
+				    "pipeline",
+				    "bus_read",
+				    "bus_write";
+
+			clocks = <&gcc GCC_CAMSS_AXI_CLK>,
+				 <&gcc GCC_CAMSS_OPE_CLK>,
+				 <&gcc GCC_CAMSS_OPE_AHB_CLK>,
+				 <&gcc GCC_CAMSS_NRT_AXI_CLK>,
+				 <&gcc GCC_CAMSS_TOP_AHB_CLK>;
+			clock-names = "axi",
+				      "core",
+				      "iface",
+				      "nrt",
+				      "top";
+
+			interrupts = <GIC_SPI 209 IRQ_TYPE_EDGE_RISING 0>;
+
+			interconnects = <&mem_noc MASTER_AMPSS_M0 RPM_ACTIVE_TAG
+					 &config_noc SLAVE_CAMERA_CFG RPM_ACTIVE_TAG>,
+					<&mmnrt_virt MASTER_CAMNOC_SF RPM_ALWAYS_TAG
+					 &mc_virt SLAVE_EBI_CH0 RPM_ALWAYS_TAG>;
+			interconnect-names = "config",
+					     "data";
+
+			iommus = <&apps_smmu 0x620 0x0>,
+				 <&apps_smmu 0x640 0x0>;
+
+			operating-points-v2 = <&ope_opp_table>;
+			power-domains = <&gcc GCC_CAMSS_TOP_GDSC>,
+					<&rpmpd RPMPD_VDDCX>;
+			power-domain-names = "camss",
+					     "cx";
+
+			ope_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-19200000 {
+					opp-hz = /bits/ 64 <19200000>;
+					required-opps = <&rpmpd_opp_min_svs>;
+				};
+
+				opp-200000000 {
+					opp-hz = /bits/ 64 <200000000>;
+					required-opps = <&rpmpd_opp_svs>;
+				};
+
+				opp-266600000 {
+					opp-hz = /bits/ 64 <266600000>;
+					required-opps = <&rpmpd_opp_svs_plus>;
+				};
+
+				opp-465000000 {
+					opp-hz = /bits/ 64 <465000000>;
+					required-opps = <&rpmpd_opp_nom>;
+				};
+
+				opp-580000000 {
+					opp-hz = /bits/ 64 <580000000>;
+					required-opps = <&rpmpd_opp_turbo>;
+					turbo-mode;
+				};
+			};
+		};
+
 		remoteproc_mpss: remoteproc@6080000 {
 			compatible = "qcom,shikra-mpss-pas";
 			reg = <0x0 0x06080000 0x0 0x100>;

-- 
2.53.0

