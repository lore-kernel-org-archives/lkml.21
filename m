Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501881;
	b=kitoTNG1Ltv1apG4CIKZTOrNd6+wAEb2bX5fixwkp4UivZ+yfBTfpdQabiJLbYYIEJaQ
	 HPi2bDHDPDGVExLJLZHdgF8cAAtAO94EKgoyjsrHmIeBZLs8xR7ExDkm3TnjejBSsUm/A
	 ORhhT4wqss6Am2doDN6bxwNN83vzF1nkx2iK+RRsNkXCF1pW0iHLzMGEEPXo0B0hXGm4S
	 x7VOSrkKmnNreKGJGZ/kkejyCcy8ozGMe1uvJHOGvX8E0sh2I0OwEOnmwaCYzExxAjT/+
	 VTPFg+sQvr3B5VgSHG/ttkGNikyuxwdKY+4PtNedvs/iXJ6h1MOGKCb/14MREGjwYxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501881;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=satL+fytwY1nMzDHN0gvXKFXLpU8tBZImxZbIPE3Vtg=;
	b=SUMI3RCb7YP4VWeey19XiDRfVkneDe1guw8WMFMVcDTVFgx2DAlfyd0fMdQ8YUiXL4Ol
	 b8VFG36R2C5f0IrIR6FPh++gwxlgFDBXy0msuXqR7ApMr3tm7YKqrnjIMJ28L0fOkUAP8
	 8H05RB32xzXtxwY1lyAvx79j20Y66n4RNgh3RV2U+ExSe+HgvfK9rUTxi9b5Yo0SFL6xf
	 1/5M1Q54dtrq3ahaudq2t8dKTOXPcDssQAxfvfUBCmgqXIwAzdQmYFlCPPSirfisN344d
	 ZrdRmHaMTeTT24mHkHMNOwd4dOb57EVqnjtqZ1gor1TZ2YQAv223bl4KMjnGH8rcBqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BZN9qFdI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i3VMTkRh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7EC9606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:04:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7EC9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BZN9qFdI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i3VMTkRh
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cDQn4071470
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:04:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	satL+fytwY1nMzDHN0gvXKFXLpU8tBZImxZbIPE3Vtg=; b=BZN9qFdIGFYfc6pC
	afxclHmGqnqL72JVT8L8oAVXzYhzOB68dmiKZbcdFOHBPEW1JCustDmLOC4yGKb1
	EQqH8ilR+MiYTc7f/dpyUBpqU3HqGChR6GYt4+H/8PYGJmz51ZIE+WKj4zhCdDht
	8vQ2sJQ2UijiMDlK5fxgX3zB2Vi9jU8GtZf8o+VcbNFPTDn/FtzJOsN1YXId7sR+
	d+9CpYN+HyYZlPWwSb9anuC3ibZBbggARgApgwUCVGODNDl9UBpIrcspKxOp7XFn
	ofjZagxtsO0j3b4U4Nt9FRXSUc7+OMaWjp44Vx6G24+Eui5BMn71Ov0TBKTexykC
	CqlSeQ==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h4f6d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:04:40 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce19537cccdso327595a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:04:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797501879; x=1798106679; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=satL+fytwY1nMzDHN0gvXKFXLpU8tBZImxZbIPE3Vtg=;
        b=i3VMTkRho9Hd8CNFOcj8w3kaHQt1Q81YWy0UV1Om8fu/A0mS3Vmrd0ffTK9EpjJFLT
         jH9OOd3LtZdKC/Sjh45M61ft7yw2md9KjBeJByNXQcBW65QPSeocb8NBGMncqlbbTT/s
         Cy57u1wsXUmOi13Jlwhi1QqnZOsEnAzHpzsjbMln7SUxGGGngSufxUQT2CDT3pckyggx
         Uvtb+Zjqjy0VxdApq2VIDX1ZSmzffd08lJD/2ln2yLHbFs//exFsUt0a3255KmQfvsvW
         UbaGcClLhF0CllmFM6pS32vWpBFk7VNyNbeMXD3m4u5XH7tVD/sbVn5B6YDRdAylr/Ky
         fmQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501879; x=1798106679;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=satL+fytwY1nMzDHN0gvXKFXLpU8tBZImxZbIPE3Vtg=;
        b=wfiN1Wbid6bkzqml47t0AmO8hJmSMiH54NutEDCpR1/edO2v7M3Ce1Qy4BTT49Xj1E
         vLtot4f8cbdql99MwRwJC63iFPxagEOgEPPA7GtFyUCex1/iUWN81Z8er18UotCi4P6U
         C7JMFkZlwoMZuYt9Ae7d++2kO6Dkt/3hPcEhDd+U3Oy1of3PBo54WyGo3SyW9dI5DByW
         XYO3dQwJEbtNpruYRtdepm+5vAyrEz3OoUY86EjUqeDq2+up7qCRdr2I23/s5pxjz8UQ
         86bS/oSAbf32Lw9VDprVc/z/vcB4o07KeadiVoaF7eyNd8QvBrc/Q+Ca01Rzf5NW/Xuv
         2weQ==
X-Forwarded-Encrypted: i=1; AL+hErHVb30gZBaTzB/63OZbRsqzKyb75GAnil+TfH/xZA76X9Czn5qq2Z1V1H0k25I+u7mOltrKWsFbvR0twxI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGj+8i9HEQj0y0p2H/MY4ywD16tQOFZ5qY5ewDXDmbVLdlfteiY
	wsA/9xovx3vHeYcFyIrFFKJxVY+W2LuAor1mtJmloS7oFGtfmbRFbHAM7oW4N4KqnBdGlP8CMHJ
	IAZoeZLX1JpueEI0HDbe1X0z5xa47HRG5f76RPsxMuTPMGElBzDuXp1+nvqwyrP5naxc=
X-Gm-Gg: AZFdTZcLZx3RoVqN31N6lOL/QCqaqZbRxk/rpXYyy0qDcaALspIl/AxAU0JblcRvlie
	4uDB3HUqKaEFFsEC+JV9Dkub0wDnUti1dX+3TN0UWWcsEfJN/d+qqZeiUvcTCqc5xZspfWxqLaa
	h5A/kcHqrH1WHRcYJs+xa7XpBW9H6BxETYy+zKhk9+dEtB4kf/itLNgVagx+lq5EQnyucNlEIVq
	nhq/fumBNcZXB2XG7JjlDMWV1QD+veoo7Ir2TW6qNLU4ZQGsR+lYqRJ3oBF0LK4ITxuhwRpULG3
	RQCttSFcBXCvIYgk4XzmbdeZbp+Skuo+G1HFRnK8qDs9behPPEXgWLwyZ4vPHOcUJhTMtyfvoQk
	O5oDf8yxytAqRs/4fgYwZok7KTG2sCT7lTVuZcDO8OK3IPH1yGIQM+/AE3Bzxqtc2NsH32SbaAD
	oil+jnTRLcJsRtj2vYcNFXp74xwhHTZREp13y7XlsHWpnssXX9oA==
X-Received: by 2002:a17:902:f548:b0:2ef:f392:38b7 with SMTP id d9443c01a7336-2f548fe73camr13485905ad.24.1797501879351;
        Thu, 17 Dec 2026 02:04:39 -0800 (PST)
X-Received: by 2002:a17:902:f548:b0:2ef:f392:38b7 with SMTP id d9443c01a7336-2f548fe73camr13485625ad.24.1797501878865;
        Thu, 17 Dec 2026 02:04:38 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e3e88sm71826335ad.9.2026.12.17.02.04.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:04:38 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:03:29 +0800
Subject: [PATCH v27 6/8] dt-bindings: arm: add an interrupt property for
 Coresight CTCU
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
Message-Id: <20261217-enable-byte-cntr-for-ctcu-v27-6-a74e60dc9011@oss.qualcomm.com>
References: <20261217-enable-byte-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com>
In-Reply-To: <20261217-enable-byte-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Jie Gan <jie.gan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797501832; l=1772;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=8YhXJV9nqrtrF/m+xABRa57C6bLZu92kznk5KECYykA=;
 b=GKmFRkTneFs7jAzIKr6neH+mCR0S6Rh499adbv+4m8rqi/+Ioo9vENFl7ZVyjpDwUM910lSQK
 XBWP5dPBR2yArbNJlgr9Aj+6Xu/shZ/478hIf8b7OEp6gm6bCM7csVr
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfX7pi7+PrZHphV
 fT7TlZeUxxWS8YmLqLQODab4im+p2rt7EGR1qdwUaeEmLRoyT7LImgtktQQvuR7RcsgA9lXE5rr
 zHQfr+wPhA+GcdvHyUDcuXDQUmKN78f8FD6hAqb/nGGYN9f+Y86ZdAcqJTXmCn6ckXbCA7EHVQE
 /ygs54O61ARYYrRS2odOFGIWRoImjlcLqp5dMdJsZVt86R6Wob4iyeWneplDHUsDjC00IP5w2fj
 gNTJCFpE7UArEipPi5RSQxwrxCb/rxFr63j1ajZkIpp2c5dsKjTb9F/2B+n84uetGquNGY7LFk5
 HxGS36YmVss6vewwWjvls/5da9Q4rbMB87F6/UZ9L5BMtZwlFP6ufLW2K5WeGTMe4Eoze9veS55
 /6QFn0E4OFWBldOJPCEpRe1e8T5ERnP2KA/Tbh0Jom3/isyq5uuY/vUGUnzzcuSiZyQZPkVV0Fq
 92BS9DSjjzKFktmx/gg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfX1zqALVtOFope
 VYxDVFZPw9gl16eAy8EFF/YdjE+rUeBx9WpsGVcE8wEJBb8iNznGHJuECmbBzKXMIAzXppM4cxi
 o62u3h3a6dQ4+x2IeJ1EyVIIETT+/jQ=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b23b3b8 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=gSyxy6DGYGa4b6s9XCEA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: fDGTqpxg6j6UqsmToe1JFOxLRqJzIw7Z
X-Proofpoint-GUID: fDGTqpxg6j6UqsmToe1JFOxLRqJzIw7Z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170039

Add an interrupt property to CTCU device. The interrupt will be triggered
when the data size in the ETR buffer exceeds the threshold of the
BYTECNTRVAL register. Programming a threshold in the BYTECNTRVAL register
of CTCU device will enable the interrupt.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Mike Leach <mike.leach@arm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 .../devicetree/bindings/arm/qcom,coresight-ctcu.yaml          | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml b/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
index 335a8e1a5a9e..91fc195c94af 100644
--- a/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
@@ -49,6 +49,12 @@ properties:
     items:
       - const: apb
 
+  interrupts:
+    minItems: 1
+    items:
+      - description: Interrupt for the ETR device connected to in-port0.
+      - description: Interrupt for the ETR device connected to in-port1.
+
   label:
     description:
       Description of a coresight device.
@@ -70,6 +76,8 @@ additionalProperties: false
 
 examples:
   - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
     ctcu@1001000 {
         compatible = "qcom,sa8775p-ctcu";
         reg = <0x1001000 0x1000>;
@@ -77,6 +85,9 @@ examples:
         clocks = <&aoss_qmp>;
         clock-names = "apb";
 
+        interrupts = <GIC_SPI 270 IRQ_TYPE_EDGE_RISING>,
+                     <GIC_SPI 262 IRQ_TYPE_EDGE_RISING>;
+
         in-ports {
             #address-cells = <1>;
             #size-cells = <0>;

-- 
2.34.1

