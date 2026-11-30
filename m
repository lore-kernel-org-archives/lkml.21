Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074499;
	b=BjfdXW2bbun178Vd1+KzAUB++vahOhGghsLYcQMhh3oeGpzCEC8h0m6ze4HeDuMH6IK0
	 JIG2KntNc2mYV3U/r7GHKPV4hlKaB7+bRi4fH0mSj7sRs50xPKZlRPx2aSJxu4g5X5xlY
	 PWPh72Z/C+BPIqsY9A+QlGUoHqhXw14RyxCVG/O6jHh6MveDrHqW8II6HaC9e91u5ILbO
	 HtgKzkzY8VzI30PXemd6CORWexE/JPZBigkdvnE1JJD9exxmgNKxDMTRtLPvcXFDCZ2Gb
	 C93kWCaQH5kYV/zzqZjN7/jExSiwY1UgQUoJ+rG6FEPwWZtmikAORGRgIGImCArtN6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074499;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=krb7fmuUodjiJSG3ATYhY+MaKfXPOyJBny5/yJ1tdG4=;
	b=bhIGNvBhErAoEWkqPBymkW8sbcx1blhgLVL6rJY5IBX3qoX9ImOIZpQ6R6WdhQBxGDwU
	 eBqxzdF7FEDRJq5ErzIdVdxZPcguP1eOBIaBaCp2ClSsLxNtapG+QL+DaUxV09VUeAVB7
	 BUTZujpD53o1Qe4WKlHY61T89xvvXS8YIZRToMXVj7KUsM6Ukbi2DHkpkSeZlLUCpAunz
	 MNFNKYCgN1e1wYlGITEYG150bhirTi42sqtXVazIMhX2O4erf+MEPHFmp5Wehwnd7tGnn
	 jJ/S3lZbl8toXWHw4GxblUlXteI4bmqXRqZfMRMTiS/iQB6kRJ835oxuoecD+xG+GLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RFdx952F;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IrrwCIgL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46D48606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:34:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46D48606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RFdx952F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IrrwCIgL
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKwV7d3812116
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:34:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	krb7fmuUodjiJSG3ATYhY+MaKfXPOyJBny5/yJ1tdG4=; b=RFdx952Fd6+rB4VG
	qBBouI1yAF2I8x1/3PJcIubCtTgNFfjuY4/xlcuuJmkhMRqGV6gnpl/XEB1sk3Aw
	OYtYH66eYKwEANwFDJp7DjPXtJTcNkz3nCUNlBRjzMvc65UXJlH4ro8zBpeEQ6bB
	FVMJJ0lByIeV/5oUWkcr4wW8wixm5JEK55HzDrFDUazlfgWCqhYzFuJYq9enT49a
	nNJ8YZLBJ+FCEcL7NPRxdVy4YMjx4IlUlX2nJxuqFYREZKxtRosN1OqXSVT1SVqe
	tb3AbaDwLs82cnzWe9d4Pa0J89euDUwOd/SGTE72BmE7gGbxcO/GYM8I8PYz9Bzx
	0XvZ9Q==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbg3up-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:34:58 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386c3309469so8289265eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:34:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796074498; x=1796679298; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=krb7fmuUodjiJSG3ATYhY+MaKfXPOyJBny5/yJ1tdG4=;
        b=IrrwCIgL9gFQlcbMs7VwF2tu5tWs9gwshrC4C7LhRjMkTCr4+Vr/8U/0y8Lv5vSj5i
         pYfQ+CYcVwoBZq/En2V0Ed7MQ3+qut4pieOUdL3hkzqZgXLxp2XMtVHJZXMU2RO8HB0i
         aVjJv4B59xP8ni93zE7mEvGMvbMvxnh1lBHpr7upi22DA3fJAPKL9JUIailTSP5iF3JG
         EDAGVi5DEJZq4K9unzpMuTgnKT5kdyP9x8i8EBHCLLOFwHvISFb25JLibFhBzUbWrSNN
         NWv6leFkeNFJj7NlNtbWELZN7VXMLKhX7xbUDl6ueXNgJchfZ1DlzYPmYAaqKATJACRd
         stSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796074498; x=1796679298;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=krb7fmuUodjiJSG3ATYhY+MaKfXPOyJBny5/yJ1tdG4=;
        b=ZWcqPhe/9HsQcRElILu3o+pv87cxfHNByZTQzhvHALy9FBC94SYGhpdJYBr8Z1bVKs
         4aatHwKg4XC/2WX238fnm1codhzZ6MY8nOSAWZFZbb1IxFP+f6Sm0gFbLK7u8+98Qlvd
         bXSjS9Zd0GPT5PxedBn6szEHaLEUvu+zfNR6VLnqk+bjM6hTlq7VXC7rCWVFDtU6zp9J
         YIe+wMjPBiecMIDZD5KEeSKLdkM05oxD8umt7w6SKivBu8gJZCoWTiDU1jv2LxIvqCec
         ZlfwYuCrfz0nGMaEHBszuTiU+lrYvZBmUD/ihTIS+Sbtvn/c5W93mhmNLIrxAlPMxsze
         4HZA==
X-Forwarded-Encrypted: i=1; AL+hErFJ3AS8GdrxkQzA8O+g/YECmNqisKT6LBtzu0+t3h2kE48cmCLWCFKis1WvgSNqmSKvdUHefjTdVEdKp10=@vger.kernel.org
X-Gm-Message-State: APuU4Z/spNisshCX09rPWiz0UqsrDoj0AA/Rfw2wbfkWmTUxIDXdAyU0
	DXOqLVUoO+t81uGEbqS6xT+Ep2X5lni/M2tae/1SBcYYhgd3l42QJ+nbrSb0jkCOGUimaMgRqoT
	G1+dDFuW52L0XtN7ZtLUWb3bqcFPL18PrCmr8C1E+F6s3lc/ihTr13reewqM4VipUfyM=
X-Gm-Gg: AZFdTZfo+yn5URhFSp9dBkTrIGfLmdxSUYW6s8AjyDUda//HLWkHvsJwiC874ATEqrS
	fn4x5z3RDPhJGGEVV4CoAfXJsjeAY4J3tD9AGhddxZfLDGXnueJwatcg7VdkcxxaIFz/pDiqQBT
	C7koKmu85/eP939dt9W+akyXNv1X7uuCENuNhfP9271JVNSd4gDj2vh3FfjCJPU6mj3bNQL1YOC
	wFPqV9ll93dQ67gvJTnCVUKOgZ8lLVUALFrGVZAHIEX/oeU1cqJKgtZ1yNEONWiO0ByxRAy2+Vq
	yacX+Lt0JCDCKO8VYBZEF3tlBymHXHyb/W9GAgNXjynjS4wKK/mAq5Ed1ew/bMc0hxXVJpFqYrc
	tV9YdGB50vr3Ev8qIFGgs5B0LAmGLNzgiACanEjE6s9GgCJl6VGN/NhHKHvMtntGvXJzQjwG8hU
	zSnZUxQeIk6w==
X-Received: by 2002:a05:7301:4d11:b0:386:c666:ec45 with SMTP id 5a478bee46e88-386c666eeb2mr17952676eec.12.1796074497863;
        Mon, 30 Nov 2026 13:34:57 -0800 (PST)
X-Received: by 2002:a05:7301:4d11:b0:386:c666:ec45 with SMTP id 5a478bee46e88-386c666eeb2mr17952663eec.12.1796074497381;
        Mon, 30 Nov 2026 13:34:57 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm26852218eec.12.2026.11.30.13.34.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:34:56 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 03:04:01 +0530
Subject: [PATCH v8 6/9] ASoC: dt-bindings: qcom: Add Hawi LPASS macro
 codecs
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
Message-Id: <20261201-add_shikra_support-v8-6-5e56d0ad3810@oss.qualcomm.com>
References: <20261201-add_shikra_support-v8-0-5e56d0ad3810@oss.qualcomm.com>
In-Reply-To: <20261201-add_shikra_support-v8-0-5e56d0ad3810@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, Krzysztof Kozlowski <krzk@kernel.org>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796074455; l=4456;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=Yb1guXo0ANkaEl0ZdR4vtuSrFrOJA6BMksXgtuJBYOg=;
 b=UdNfBzcj5cSAz9khilRj3fz4P9qh1e4M3EPHZbJg1KsOsM5QdHjYsjP8KiKKLwNu/rwEgBI00
 3bGp3t5B4nQDYRrmEfHynTHv22BzKa02/rAbfQC5Iz87zMJuGTRKNM9
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0dec02 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=QKLxUzbeBypczxc0BNYA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX8WzWyxNdiXEv
 OGyzHSU041fvIEIQ1rVZqlI1U6W6tgGvsZiuuGSQGK8mAclXH0XE6aRf/cbDcGQSsmlX3Sctw5K
 k5eOcIKO4S/eJtsTOCf9II1NxVjawPw=
X-Proofpoint-GUID: xYHwvlaNcBWLUdFpVys26dafLKNp1sqU
X-Proofpoint-ORIG-GUID: xYHwvlaNcBWLUdFpVys26dafLKNp1sqU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX24oBDy/hqwP0
 l1VHtxUmpKfAZmvyPuMp6ivf4A1ysZPxAWU/e2Kxw5orReP0koIEfbtTD4J6PUsaJCbMtI4JHUU
 0XbunKPGNusNbyow6bjA1vjyo1oGO0+rN9bmwGhcPDJvoy6fFi2O3JyB2llL7E99hbgwl7waDO5
 UmUPRlASuey6NRlVol4AjmG7I+MXWpGJgaA/eLIoXoGDzMP89HdX9dOZJhNt56MnDnL6NbAiQWf
 7KAty+yoAL84uOTJclG9lTrZm1Mhb+0cWWsF9PSVW5OlQvT3zaL6QLcWN/hU5JqTf+E9PP8WVt9
 zcYxAHcSjrMGCkjhxrzTLwmfDSl9XcqPgR/Zp+hdQuzOTzAsNBEiEY/21e2if2wl7mQmhMgV9Rz
 OPzLduf+mSSjfI6CzAKdy927ktZUeIbnO3fyWQBwYnhj6gHTkhS0KEMkbJ4DJ+LwV9kTzM4dqBf
 +rDEHQ3hHdxNhzhP8mA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300086

From: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>

Document the RX, TX and VA macro codecs on the Qualcomm Hawi SoC as
standalone compatibles rather than using the SM8550 fallback, as their
clock inputs differ.

On Hawi, all three macros use an "lpr" vote instead of SM8550's
"macro" vote. "lpr" is the consumer-side vote name for the
LPASS_HW_LPR_VOTE and is distinct from the LPASS_HW_MACRO_VOTE used
by SM8550. The LPR vote is shared by all LPASS macros on Hawi and
Maili. LPR is the vote to put the LPASS block into sleep-disable
before accessing the LPAIF registers

The VA macro takes an additional "heartbeatpulse" clock sourced
from the LPASS VA CSR rate generator.

Signed-off-by: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 .../bindings/sound/qcom,lpass-rx-macro.yaml           | 19 +++++++++++++++++++
 .../bindings/sound/qcom,lpass-tx-macro.yaml           | 19 +++++++++++++++++++
 .../bindings/sound/qcom,lpass-va-macro.yaml           | 19 +++++++++++++++++++
 3 files changed, 57 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
index 4dd3e4be8051..3cf1ddecc7e5 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
@@ -13,6 +13,7 @@ properties:
   compatible:
     oneOf:
       - enum:
+          - qcom,hawi-lpass-rx-macro
           - qcom,sc7280-lpass-rx-macro
           - qcom,shikra-lpass-rx-macro
           - qcom,sm6115-lpass-rx-macro
@@ -159,6 +160,24 @@ allOf:
             - const: npl
             - const: fsgen
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,hawi-lpass-rx-macro
+    then:
+      properties:
+        clocks:
+          minItems: 4
+          maxItems: 4
+        clock-names:
+          items:
+            - const: mclk
+            - const: lpr
+            - const: dcodec
+            - const: fsgen
+
 unevaluatedProperties: false
 
 examples:
diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
index 6f5648a973cd..5198d3bfe110 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
@@ -13,6 +13,7 @@ properties:
   compatible:
     oneOf:
       - enum:
+          - qcom,hawi-lpass-tx-macro
           - qcom,sc7280-lpass-tx-macro
           - qcom,sm6115-lpass-tx-macro
           - qcom,sm8250-lpass-tx-macro
@@ -147,6 +148,24 @@ allOf:
             - const: dcodec
             - const: fsgen
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,hawi-lpass-tx-macro
+    then:
+      properties:
+        clocks:
+          minItems: 4
+          maxItems: 4
+        clock-names:
+          items:
+            - const: mclk
+            - const: lpr
+            - const: dcodec
+            - const: fsgen
+
 unevaluatedProperties: false
 
 examples:
diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
index eeefe2171c57..c8392bf7c31f 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
@@ -13,6 +13,7 @@ properties:
   compatible:
     oneOf:
       - enum:
+          - qcom,hawi-lpass-va-macro
           - qcom,sc7280-lpass-va-macro
           - qcom,shikra-lpass-va-macro
           - qcom,sm6115-lpass-va-macro
@@ -188,6 +189,24 @@ allOf:
             - const: mclk
             - const: npl
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,hawi-lpass-va-macro
+    then:
+      properties:
+        clocks:
+          minItems: 4
+          maxItems: 4
+        clock-names:
+          items:
+            - const: mclk
+            - const: lpr
+            - const: dcodec
+            - const: heartbeatpulse
+
 unevaluatedProperties: false
 
 examples:

-- 
2.34.1

