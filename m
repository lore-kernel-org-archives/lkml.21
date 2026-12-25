Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216094;
	b=0vOOE58dgcQk4Nn/SeHHFZryk3tEEykYXUYx6qUjhyUpol03goIBRULgiqIFY2TjN0vd
	 RlOYGiXrAWsG0V65+/zSVUpdLcPBaJPAtTeSDnhR8Nw4q99k5yM7IBzjlvui0IZxkLD1g
	 CZdRXN60P6ooXW/BeiKa0PM6W9ktxcI5ghQKC2F+/yJaReuAXQfQ2YPmE2ZQghF/RvjAl
	 Dj7oFjfpXLYIRZNCUbltGFlg6yZP/kluvy15rO6SLN4FvFDVAMQ2+onRdgvZvNSrORJmd
	 9TjS+Plz61BRkhB1udHfys3SN/ZLykBzzjsZnwR0z9Hhlmj03o5lHKZ5uDV8CriVS3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216094;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OE6EmT27nIz/q9jdcgcTQYS45fz1kAArst8/AozB+Fk=;
	b=SYgeEDIHlc/P9os/HeAQwKbIlm5iu9oDkkQVdGhYVlwav018y/9ArKQsgje7lW2VJ07h
	 lWdxTmXUKdkjbcqtg+OLpKmtuo4E5Y8OOpAANc1uDW9/vna4fUKUb3vNYjvYca+Hdakq4
	 0ENmBJW23q5OOKaZXz1o9xSsFDQnVsQ8mXTPyta5Yz03FYvbqQAks5GzB5D3aJLvJCfu5
	 1KaWeHkSmjs5GNsRdWZJDhMpnG6wQpNvWVDJwihWde267P9DPQTULCoCyQg73EzJzMaTK
	 7REdPNgdiMOOx42l470kEXUmZC/YvgF1egPLx5KhZvfkjbvSJQwqjI5pmLAcXOmQAGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TKSoBxEa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QRaTfh5Q;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2D78606A322
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 16:28:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2D78606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TKSoBxEa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QRaTfh5Q
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPG1aaD2520075
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 16:28:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OE6EmT27nIz/q9jdcgcTQYS45fz1kAArst8/AozB+Fk=; b=TKSoBxEaTczn5CdR
	9SfkcgXfYQxnNuc4Qk5blW/dR7cAIH0Ul9fM5K7UUekzoIHgwRGC4JbC5XhcZlB+
	V5bVb0MSoyRHQ4Vplq+nEpEjI7KQUXl+TJKg6JvuZXSvVYWEQOe8l4qb7IcqGsTB
	q2AOfcNZnhBfDaklZtGSULE0zlJ0eQIUCm9rsIIJ6XkETQqI+/8AdOfCbagyGS8e
	FaAV2VaM8XVWBylk3YA6K3qg/lKUO4Enh8jMAvu7ljDjcDxWhT89ThFpl178PMI6
	nnxZ35ZRmrruHEaeOBZ7TKKgpXB6XQD+6SksjvKsHFHucfR7apB+qujOMYOpChJ7
	2PNSdA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk3v14yg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 16:28:12 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38aa8523538so4001498eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 08:28:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798216092; x=1798820892; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OE6EmT27nIz/q9jdcgcTQYS45fz1kAArst8/AozB+Fk=;
        b=QRaTfh5Qtgorcxgm+jmSyPJ0JpDR7Gd+pMfkQDCOVUSGzvane6WJrmpaBopi45q31N
         NC3I0XBOWOuA/0Nn6RMlWmrcr/+2Tj+iHnxDc1DOxgsKOTmVR9mSTZLRxBkdVk/w8ifQ
         UTcVWQxqR9IhB+rfERdSBe0uzNKcmawZC1hRTNdY/zrgTAgrqC5JROFC6uuehYD5JrxM
         r9ain5e/7t1F+uowU6uKIFnuqjhjSzFLDMb1Fqs4M6OMT08HxgxfnlPdvYU06A9koamy
         qDKTr/poYX+h0eTBFdUTJe6yJLlqGnMy8VrHC/etqtWhUq+6Hu3Tg9pWTK48/g26/C9Z
         6l9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798216092; x=1798820892;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OE6EmT27nIz/q9jdcgcTQYS45fz1kAArst8/AozB+Fk=;
        b=L+PiQVPQfOf/sS3MU5/aBIVSWisJPOUnH3ESAFEIbKmDAQFMKO+xYHKTdIpb2ZsA7G
         c+QRIMWiVcajMnfsRGwl57hY/rBqy1jWEFnVjrmLTk1HBdIef0dueIiVUckd6FFFZ+z9
         KgMnAO0saIsn69926uXRz9mJMcVSI40PZEdSENxeA4vOzoeTY9PUxVLITkiAKJNOq5cy
         m+rvyPQebijj/aI1od/X6ToUzMOwo9jtNNcO8uTPCL5LMycy5lao+yLaoDRZTVLKhl2c
         0Q+zp9cJUEtOtzvzNk0vVdZ1RFLJduCmzVB75jbrw3gAg5C+BW8Pyr0+Qbrp/hb3mHh1
         +huQ==
X-Forwarded-Encrypted: i=1; AL+hErG+efzIEnF7yeWdWKl+SwQntygvuAO9QllJap1sAxS8qphtbAQPVME3P70sNF+MJcq529DBQz38AjULGjY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFr2AY8lDHaRnyOXmYYOQG+CGElWZNyGnG1aiIjmuSTkHh/7apl
	ggm8dahFFHKfYLfO+91WBBqb31reWpAmJSNFBZuM4tCl9/vRgdwwzGZ4SwlwB+tz51rc/4Qb86B
	QiuDfxB8g7n2Fmam7js2QOuIVarkdhhStBAN/gBGiGoCIFz84jqVbCR4fRujt6xkZhfk=
X-Gm-Gg: AZFdTZdo1D10Fitmkw2nqiR9vRNceBcokaIONWZk2WuWxziKBDHNOzhC0c7m/togB85
	1PXosCl0iU1NcFg2Zm7SM7lpKKM2TDP87W26DOdK4EFmcdMC62+QA612mcH2kJEmSFctbJNi9f4
	jb/w0tM4cUc0t5GsZ61kpdp68oyAUdtCMW/BqQZrSDAEN2TKBS6PaA4pLwyFcEgnjwatx+MV42j
	BuVSlxYSToyS+t0YzeKIvwx4ZHUWgMIAN1OTYq+5N+vR0IaagdiU/Ypcqb5dp4LepFYKKguBScT
	Yray2RUVnIjzixY8rdZjBXNZaf+TI7bt6keRKOYHHCWm1wd+JHrg86WelTBBjYdZUIfkw0Oqg8X
	croiLrIW70lobJ80L3+uQLgJ5T6qA+T1c6l7ejuIC5MsWbmU2agUDisKhjKNbqHRStCcsQcCv/9
	xt039AmoWR9Rv5LCA=
X-Received: by 2002:a05:7300:7481:b0:361:167c:2364 with SMTP id 5a478bee46e88-38b2783baeamr21310560eec.8.1798216091625;
        Fri, 25 Dec 2026 08:28:11 -0800 (PST)
X-Received: by 2002:a05:7300:7481:b0:361:167c:2364 with SMTP id 5a478bee46e88-38b2783baeamr21310510eec.8.1798216091026;
        Fri, 25 Dec 2026 08:28:11 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm59840220c88.1.2026.12.25.08.28.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:28:10 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 21:57:38 +0530
Subject: [PATCH v2 02/11] dt-bindings: clock: qcom,sm8550-dispcc: Add
 display CESTA support on SM8750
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
Message-Id: <20261225-cesta-sm870-dispcc-v2-2-236c24399aea@oss.qualcomm.com>
References: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
In-Reply-To: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Michael Turquette <mturquette@baylibre.com>,
        Stephen Boyd <sboyd@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
        Maulik Shah <maulik.shah@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfX3WUdk/iOzdUz
 4tN4Bu5mfBxVSlMQadjNMEpPH7Eh+fUdDFbnQl8iwJf8HJjqO55EVVrRDf5SimNF4hc7pMmQiDS
 1sZWvR7DRAw5z/xdjktBRT77eZNQ6lU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfX6ciQVnYxLSql
 QbZGk6fdLw3X4+JRaiA+wcDygOGWRUi/ouNernXiApnLU5/OjddlEVmK4Mk6K56TmxALcPFxde2
 Bqev7DKulz0hO932IOmndLHOikR1juQk9kMtyl9p9iwraBGykILm28a++/YuMRxmCKJhediTl0d
 +3TvMPErcpqNxbx6OjQYUTF+qKI697DSyl6hlqXZg6e9SP1r7y+1Qsz0Q2EdoN9oPp3ZRUUs9nz
 l/VbgHZYdrFXhp8W4AJqIdT1ntm/PvHTp56db7FPj2x1siAbeWxMxGXmhdIeEsYTG8NhGjNkN1j
 YkuDpLcmXh2f+cVT2grw4ooWa12V666B02vqVYvk9RkvF+PiSAoa68HsWxZmoV8zaAEUOIn57Vg
 r2a9eBmWiaTZmiWyEGg6mPN9Ye9EuN4ZVuAGm/khzoPK5GepHfTNkM4A/8M4apmzDbHUldRNFVV
 uTR0kL/Rec8e9qfd8gw==
X-Proofpoint-ORIG-GUID: BGXJa7RZ6k2k91BqW6FPILV-tLogbgTd
X-Authority-Analysis: v=2.4 cv=Ho3jiETS c=1 sm=1 tr=0 ts=6b2e999c cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=Bd7kHppF4c2EC3bXB3MA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: BGXJa7RZ6k2k91BqW6FPILV-tLogbgTd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 bulkscore=0 suspectscore=0 adultscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250065

On SM8750, a subset of DISPCC clocks is controlled by the display CESTA
(Client State Aggregator) hardware. These clocks can be scaled to the
desired frequency by sending votes to the display CRM(CESTA Resource
manager) instead of programming DISPCC registers directly. Add bindings
to allow the DISPCC node to reference the display CRM node for sending
votes to CESTA hardware.

Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 .../bindings/clock/qcom,sm8550-dispcc.yaml         | 41 ++++++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,sm8550-dispcc.yaml b/Documentation/devicetree/bindings/clock/qcom,sm8550-dispcc.yaml
index 61f58fbd5bd21c7f36081e7ae066176fd19a5811..ce77dc946cf37a14030c899aef66bf34f0384cc8 100644
--- a/Documentation/devicetree/bindings/clock/qcom,sm8550-dispcc.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,sm8550-dispcc.yaml
@@ -63,6 +63,12 @@ properties:
       A phandle to an OPP node describing required MMCX performance point.
     maxItems: 1
 
+  qcom,crm:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Phandle to the display CRM (CESTA Resource Manager) node, used to communicate
+      with the display CESTA (Client State Aggregator) hardware.
+
 required:
   - compatible
   - clocks
@@ -103,4 +109,39 @@ examples:
       power-domains = <&rpmhpd RPMHPD_MMCX>;
       required-opps = <&rpmhpd_opp_low_svs>;
     };
+
+  - |
+    // Display clock controller node that controls some clocks
+    // using display CESTA(Client state Aggregator) hardware
+    #include <dt-bindings/clock/qcom,rpmh.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+
+    clock-controller@af00000 {
+      compatible = "qcom,sm8750-dispcc";
+      reg = <0x0af00000 0x20000>;
+      clocks = <&rpmhcc RPMH_CXO_CLK>,
+               <&rpmhcc RPMH_CXO_CLK_A>,
+               <&gcc GCC_DISP_AHB_CLK>,
+               <&sleep_clk>,
+               <&dsi0_phy 0>,
+               <&dsi0_phy 1>,
+               <&dsi1_phy 0>,
+               <&dsi1_phy 1>,
+               <&dp0_phy 0>,
+               <&dp0_phy 1>,
+               <&dp1_phy 0>,
+               <&dp1_phy 1>,
+               <&dp2_phy 0>,
+               <&dp2_phy 1>,
+               <&dp3_phy 0>,
+               <&dp3_phy 1>;
+      power-domains = <&rpmhpd RPMHPD_MMCX>;
+      required-opps = <&rpmhpd_opp_low_svs>;
+
+      qcom,crm = <&disp_crm>;
+
+      #clock-cells = <1>;
+      #power-domain-cells = <1>;
+      #reset-cells = <1>;
+    };
 ...

-- 
2.56.1

