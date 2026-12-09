Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815727;
	b=FYw8YdY7M55G2xXv+egYnfOhfIUl15nZC8Q8a0O43wXbGN6Zs1VszjzI75NsET5SF6tI
	 RhEqAF6utUSTmMxqCojVkwfSm/W6oTQb0+i1Z/r2X+9jaomYliXeRgCucWMswj5zf57J+
	 qc1YzobD/+bzQ7u7yQXy1Y5Q8DObXbQC3XKLjJCdgxryuxV+Opydjo9KWAG8uxhAXZuiv
	 i3VuP7qF6u1l16NzLFCZlDQ10N479baPs8b4+BYIuGjKYBcotvY3ZfZThzgOBGaD8ivJY
	 TENvfCJiljBs1xZbabUd2DbXW9lInQ8so3sAPcn7YfYaFYwzt3XD3+x/l4TYW/s+lBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815727;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GBgwcC5YppidpL4bT84sCmVYSbIDXX4poihOPWx9BE4=;
	b=CW+CCvD8sxCxGbVdSYP9zlOTKbbIiaPuXbYb58tCdskd7xUqpgnOGqbeWdw8qUy1VKBV
	 SGrtjBesrSCwO5jnyHcCh1IYETnsfgsKuzsKdsg+i2mMHfoPqR3O0khSV6cabnAj8+dPe
	 YHRoyf91G+Nx2yXk0yV9Xlsfetm5BsWGmYNb3pNixC89XQxf//7TvrLN49ltWZVU9y6Gd
	 GkFGLG6FU/wOf8oZ833SCBUPdQKLgFpI4nalH9i4y0mga8tvysIAe/wQeYWyy+sVB2YaY
	 tkQfewnU41YZc+hg2uoJE4x31CYcmwDBfH6ne4rVnSpspcLpJw16c3TIeNF5KxP9qyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gVHLukF7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PSx7jluG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB347606A33F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:28:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB347606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gVHLukF7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PSx7jluG
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASWDh3721494
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 11:28:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GBgwcC5YppidpL4bT84sCmVYSbIDXX4poihOPWx9BE4=; b=gVHLukF7JNpZxnsc
	iK5QwKD93pn+4B7CY0T/H8TSiYfHgFAdTY12Zx5UA05RvIovKHWaBPat2eQmZpTU
	anU1ARkEiAdVfper4XwSb3bl/EmNIG/dcrZ2bSkSMVg+tsSynJRv59VkniGnpFsn
	v9DlVCawyw1jbJoNt8g+f7VzFS7l71rY4Uxot9Zusljvw9f7rrVDQ+FHBON/weKa
	AJiMpvT7ZsqaSPejMaB2Sg/r5lV5KhT6hrw84VqxU/vXJwElVvZabmHHo7XjgvRI
	E4fQgB408oaZ7nXBTGFRmUiLukiZMBEIBER0LkumjwF719Aebu41i5QQuTEXfNmH
	RpPgKA==
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerf234xj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:28:45 +0000 (GMT)
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4cc89e86e9eso1017020b6e.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 03:28:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796815725; x=1797420525; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GBgwcC5YppidpL4bT84sCmVYSbIDXX4poihOPWx9BE4=;
        b=PSx7jluGScexTR20V7O3kyDqzzG5+hQ0h7WK8fUnLqJAqadeAaU8xtmywkDUApwnwP
         MXvYJvteJXWCq6H+pSQZ4HgHyVu9Zzsmw1YmdO2/NnXlFpl8w1f96Tnpi9QwPUrb31bt
         XtJRRhhfmN54bIfR5LkvcBnzP2/GGqv2jq8Uift2v7v9m/T+m1Riddshs64OIB6p6iqw
         tx3KN1BCfHr+G4KzIfyzw9EBoozxw846U6c9KLGzB540bxv2S4TdOPjw4kM92kAZ0IW9
         J39MMy1I3OtFxQanQZMnsyDwxI61iD5YrQHBp5eXKbtnQKEYTfo/pWu+Txi4gkPfF/Ui
         21Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815725; x=1797420525;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GBgwcC5YppidpL4bT84sCmVYSbIDXX4poihOPWx9BE4=;
        b=VhEmIQxIKMC0CmDK818ThuVs1IEaIAphkorVX2HRwnOOHW9BbsKYVkxPgBnwm/4oEN
         2TOFk32qmUv0J5zClIxdeLBAZ02l7t9c01EzTip9U2P/NKHMRIwi0lGvd1UfqMxNU8JM
         S9DU5ozQp4nYgX4+QYzuPM1zGnX41K9pDKXzosSe3kYG6QWIs6ZfYJtQ3KxJi8ik1RAV
         SLjhoE+mFFHrHS8mFVftqkHHSISVjOrTnu5mm14ffNys9WV+Rv8N6pC4mTqjnWxph7rb
         3Ht8H2rMVGjmQWEmkwBEP0Bak+nIGdqe9b0snNGE0KMlD8S7CR2IBgbr5g8bg+sHj8F6
         wpSw==
X-Forwarded-Encrypted: i=1; AL+hErHJiwJXYwOVEow7e+cCB3278/vB3a/VdcKBFb50rE61BCgHyN48Q2/T4Jvwz7y75kFBwte5V/1c21UhV4I=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3wC654uF6l1DOm6ENN6K0L/m4yqAPttW9fN7MQquIYYLqBsy8
	wUsqT9nGkTS1eUGN6Sk8t+gFbA+daWrY31pap4hBI8mVm8mBK9HdQxqNWHtyPJyYZv/ha8iPSOQ
	6EPAOtPfIeFXAcMGAw6+AEd3o3W97p+0skzDpchuRQhZcinouHf+Z13YXOVNhYHq1Wvs=
X-Gm-Gg: AZFdTZcgHQ5E8AMxIZG5tYnlQV+K8hcdr19yYuOk4QbTIIrNHiQDBSZ93dlHa84O4Ae
	QxPeSnfPjNFvtsc+qewkgwCvwOia7vB/Oqo5GnDyZvQBHGmoGTDobrw5JL9sWwFQkMv4G36pjlg
	O4nvsl8hfG5Bn267c2T+G8V/FZQxOkXzquioobPL0l6k9n4Ozz2FCYfYyE1jrDB+NLfoETIZ3jt
	yp1+CtBfW5uXMED+Dy8OPZflI7jOJxC798yRE5gfDkW7uQYAcc776QnHiTzG+2G2C200jH1j9jk
	ZVTOB7pJeLAO5NdyHBsbo9j+jh09li6c548+VaHWuq2CtA1z/BszeZ0+nEeIApXsCKjikvm1dWp
	ZQTO/gKbhx62H5KP+It9eNIehF1zSdAEjixbWcat7wvLQj1FgK95B11CrIZGl+DAn0Dddyhz+Yp
	BzTTmSbSqNmrjT/dVXUT51
X-Received: by 2002:a05:6808:e90:b0:567:e971:200c with SMTP id 5614622812f47-57f93eb698cmr1734439b6e.41.1796815725010;
        Wed, 09 Dec 2026 03:28:45 -0800 (PST)
X-Received: by 2002:a05:6808:e90:b0:567:e971:200c with SMTP id 5614622812f47-57f93eb698cmr1734424b6e.41.1796815724644;
        Wed, 09 Dec 2026 03:28:44 -0800 (PST)
Received: from hu-qianyu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f95dc28c3sm1412365b6e.1.2026.12.09.03.28.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:28:44 -0800 (PST)
From: Qiang Yu <qiang.yu@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 03:28:34 -0800
Subject: [PATCH v3 1/5] dt-bindings: phy: qcom,sc8280xp-qmp-pcie-phy: Add
 vdda-refgen and refgen supply properties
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
Message-Id: <20261209-8300_8775_refgen_1208-v3-1-5ec36ece6dc6@oss.qualcomm.com>
References: <20261209-8300_8775_refgen_1208-v3-0-5ec36ece6dc6@oss.qualcomm.com>
In-Reply-To: <20261209-8300_8775_refgen_1208-v3-0-5ec36ece6dc6@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Qiang Yu <qiang.yu@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796815721; l=2617;
 i=qiang.yu@oss.qualcomm.com; s=20250513; h=from:subject:message-id;
 bh=tC+DhWy5GrKKQFg66yj3ykUmTaSicdmdOwBoFPrCQgg=;
 b=efyrsW//rPseL4CoSD1xBk7JWcIVDWc8WdkZDaphtkr8BBxIvLrLObifkxKmbcht4GMoISIXO
 zjjhuYffnMrD9e4edULAbwT35Rx3TQSQbm8sbx+pDX5vFZb8iWuGpev
X-Developer-Key: i=qiang.yu@oss.qualcomm.com; a=ed25519;
 pk=Rr94t+fykoieF1ngg/bXxEfr5KoQxeXPtYxM8fBQTAI=
X-Proofpoint-GUID: 5YKJNZZaIzu2F3imDSf3mqUBOa6c0kOG
X-Authority-Analysis: v=2.4 cv=CdOdd7rl c=1 sm=1 tr=0 ts=6b193b6d cx=c_pps
 a=AKZTfHrQPB8q3CcvmcIuDA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=j8SX0d8mYuXCbLkEM1wA:9 a=QEXdDO2ut3YA:10
 a=pF_qn-MSjDawc0seGVz6:22
X-Proofpoint-ORIG-GUID: 5YKJNZZaIzu2F3imDSf3mqUBOa6c0kOG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MiBTYWx0ZWRfX0EEWGvldGmi6
 ZlEf/gERvJS4BhxY2FeLV0e3hO0KyN5kR7fmkl3CwDVmy1SUJZkRsZ+b79XYKo9z9a9sLwBOvPW
 mK41yNSAGQJa8NZiE6kUZMJe/yfamStgRJll1HVLuQhG5bBDPIdpaad0+WATUO/6NCOeU2rmIa/
 umf48faYlGK39AY6HgEDEinVetozYTpo6mAPi4cko08Xs48ICmW8prOaYAfPNeKEdF+/NJJ2nRa
 stfdSTN0cYaCTxA+OdH+Yj1prNYBs3kdVpxpxabJTUiEJUQlWKkybZrzGmes872SKyBXkYhLEm9
 VDNJIcbsM6gW3YoR9kyJwW1hDi8Uvs54YeWmqBYolAbhMV/wziUkDkDBNUh6cKvoApJab0gX6yt
 m4xBUQ9pCwvcrN4GN2bs9P4rWHDEw5eXD+CbkWWqrGWHZr2RhO00bgIfmHStgZTqOfQxx4kcUBi
 2EeAdLADufreqaLF5pQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MiBTYWx0ZWRfX6oFIOafdWccw
 AH6RbQ7a/TQDz1UrbSywD/AuA6c2I1XscWDJCWBnSGcXeiPAjmaQ9AkcBxRN1y/r9fdy9r4ugUb
 S7Virx9mVHBS8BKzAoToUgDtulTe4YI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090042

From: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>

QCS8300 and SA8775p PCIe PHYs require dedicated vdda-refgen0p9,
vdda-refgen1p2 supplies for PHY and refgen supplies for QREF to provide a
stable reference clock. Without these supplies, the PCIe PHYs cannot work
properly. Mark them as required for the affected compatibles even though
it breaks ABI.

vdda-refgen*-supply is required for all three QCS8300 and SA8775p PHY
compatibles. refgen-supply is required for QCS8300 only, as a workaround
for a hardware issue where QREF actually depends on refgen3 rather than
refgen2 as documented, so the PHY driver votes for refgen3 directly via
this supply.

Signed-off-by: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Qiang Yu <qiang.yu@oss.qualcomm.com>
---
This patch depends on
[PATCH v3 1/6] dt-bindings: phy: qcom,sc8280xp-qmp-pcie-phy: Add qcs8300 16 GT/s PHY
https://lore.kernel.org/all/20261114-monaco_ep-v3-1-7fe227cdfac0@oss.qualcomm.com/
---
 .../bindings/phy/qcom,sc8280xp-qmp-pcie-phy.yaml   | 31 ++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-pcie-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-pcie-phy.yaml
index 8d0924fa928d..bfce4152e089 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-pcie-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-pcie-phy.yaml
@@ -108,6 +108,13 @@ properties:
 
   vdda-qref-supply: true
 
+  vdda-refgen0p9-supply: true
+
+  vdda-refgen1p2-supply: true
+
+  # Only required on platforms where the hardware voting doesn't work properly
+  refgen-supply: true
+
   qcom,4ln-config-sel:
     description: PCIe 4-lane configuration
     $ref: /schemas/types.yaml#/definitions/phandle-array
@@ -284,6 +291,30 @@ allOf:
         "#clock-cells":
           const: 0
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,qcs8300-qmp-gen4x2-pcie-phy
+              - qcom,sa8775p-qmp-gen4x2-pcie-phy
+              - qcom,sa8775p-qmp-gen4x4-pcie-phy
+    then:
+      required:
+        - vdda-refgen0p9-supply
+        - vdda-refgen1p2-supply
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,qcs8300-qmp-gen4x2-pcie-phy
+              - qcom,qcs8300-qmp-gen4x4-pcie-phy
+    then:
+      required:
+        - refgen-supply
+
 examples:
   - |
     #include <dt-bindings/clock/qcom,gcc-sc8280xp.h>

-- 
2.34.1

