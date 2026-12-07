Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666566;
	b=u3dl2cXkfKtRjANO6CJwslzMAvbfKDcO+r2FVOssv/5Bd6iTp6Bwutc45iSDeGysblQb
	 DAzkqi5rUjNHW0Nzp4jRJIzLtq9FFZh+XK7iuw+mVl6wH51rvoEsdTs0kPNcRxFcD4On3
	 C1TnY496HhDe6vRtF5Thq4QpBfBf0vLHmSbb92IfioHL/tj7auhrdKpoUN/T5Om/dh3bF
	 4K2J4GSt3x5HOhT/HYpl9pGBDWsGBtTmbIvy2pUfF0CcYIZQU9SChxU5k1XCEA421X2Mj
	 ny6sDBqVRU5CUqycp2JE94s0FkM+66UxXQ+nqafRaweI+uxOX71OSG2gMa1Z0bcIo1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666566;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=E63qoH/qorjQAE57fyRrTqoDBIr519Osbjad1KVzj8o=;
	b=B4fy9fJWi1GP6zA0lYgecpNR49XU3kt8qJMWyG0WS9PK4Se7VfWS/sFfRjy0+fBip/vj
	 XEKj/4/mF9cxoAkUqmoISZcXjgSCA3dDccGMKcn0yzCM8jSB6BvsoCfF5vnyFyEaYAvSW
	 5VgVQ5Fl6pZtk8b1IvKSGfvFXNHlKX5jcFbBtgXv4sG0aQh6BnupfxjGNin55CR/rRD/+
	 dMsDs724GK+9qNfX02n1oEin5bczlOSk/lU00JWjROw1WgPuq1KFJw3S+60Nwbk7AQGQZ
	 3w0MWyP/FcKKAjLzXCSIRw76D1Oy/OAQTZNyFqT20qJ2mmfTZ9jMZcO/NQ3pb3wGrtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y2yY5r+6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aCE2F8Nb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E653A606A685
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:02:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E653A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y2yY5r+6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aCE2F8Nb
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GVZIw1656276
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 18:02:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	E63qoH/qorjQAE57fyRrTqoDBIr519Osbjad1KVzj8o=; b=Y2yY5r+6w/rj3sFt
	omEY5A6EH/nwwa6ZqMj0ycLZ9JUQaESEcl0jsu5pkKwaU6Xox6jArs+76wP61r8h
	6tADprG7Jlth89JsloubTasyaUJmJq2O2+YTtV3XSwJYCm/nI/dYJr4r6PycW9gf
	26KWWUxt3mKWYfTFVtlQz5NqkOB9pJKuNsfzceo/dguSf8wc4lAhkUVBKYQzoYpL
	pFN//G42m43bbgdRBPdwzo8QIks+dA9PrQJs58mJHKdNJTeDq2jVg/MZdyxBCFv5
	mejVTwlYm8CjqN/yRir0ypgjrDnr7aZNFzZsbkrIPAVVlG9vIOEtSILhpSwKbGEy
	urywHQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9k2pk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 18:02:44 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b930598cf0so7234768b3a.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:02:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796666563; x=1797271363; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E63qoH/qorjQAE57fyRrTqoDBIr519Osbjad1KVzj8o=;
        b=aCE2F8NbEzvmTlxAcz7TaSBzNkUfb1mOXzr2CWszlA1HSUmM1C0wR/0LRgvwpEuyRf
         zB/C+KOo9rnhrjRxoTYuUqV2VJmjPLJmZamnC/DL5goIfa96LS6Yletn/nxDzp5N8+lN
         TN+NTDDO7zbfvZGDvkjKZ4nOkQ9KIOE+nXkxl8HuifjxOxdGMI0o6W4HmciLssOXZjqY
         55v10tp39y30g8Yy46ehaEU0cQX0pWhcHRuKdYr/QOasfJOrv/zSRfNQ3lMvd4AM8hEr
         cvT9VN3FucXWxgKFJMTMsJoyVg6Bm8A6HyKhkXgZr8TzFWni+HDh0lODUF60K2FpqyvX
         pLig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666563; x=1797271363;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E63qoH/qorjQAE57fyRrTqoDBIr519Osbjad1KVzj8o=;
        b=2QVB66NtN/2MWWy6cy0IlDom16mYYBOUxXa8s7KaVpJvxvNBwv/Q10hqZCKr9jqXBN
         bx5ACFNS5H7jjxYxgr4lNFO7mEeeFuKq+fNqaUzhJ6wjijxTJ/bUYscncmBk1GqCOIDW
         e0bQx7xV76vAKGjJj01zErVQqFfhNOfSrO5Lbbk5StMOS0PxKkqH66zSSH8RKFrDDJw3
         ybyr8EbSwdhoozbh7p04m9y5TYoxAQAofcllN6nwOL1JpQ8kDrhXcmJW30lHa7XSHqUZ
         6ydxUdb5vGYZDXMWUbFsQMUTjMBRinW5tVfWCD9ypoEdnCApIbNYYPcx/covCcFo2HoY
         U/dQ==
X-Forwarded-Encrypted: i=1; AL+hErF2Htgzmkd7oiisawqW2KeO7xRf8ksb8Y1bs28RHmL98FqyCK3Yd1i0XPHsH/NrGGjusjyGAH1Twmy/nNQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJp+58bRA0khv/nQ9uYPkbyUWrSJmKStsXPrw2RV/xi9nGFBAd
	WU47QdBPtIxOpsQvyexz/xnG4ABGEX5G7QSFrxcqUfVjV+RjnAdJCfBmGGzJWdpvqjpRLVCxwlj
	Yuvz7gkal55KfJEAuHs/qTJRuqQu5+IpG+gX93CdtWbu4aXZGCatD11sKgeV73I8WTWQ=
X-Gm-Gg: AZFdTZfJUu/1xIdpa4ynROJgt8jajDuqs8oikdaaS4oMJsYQQkftyn5S5iXgMKTrHmV
	31W9Xi5fFoKC6PBrTaMrHuEsOanQozDfJrrWJKLc9SAogK4QwDymdHlLWw2qB7puK/3TjRzgPYx
	lk6XsyHpyBBN9ZcoAqlN4qcH4+DcsdV21crIaTWOH8oFuNFTtCswFRnS4SR1/nIPHBx2zhPMFKD
	AlxngsWsDsqi7Cct0h/zGQIvnX3DV6601eqZ8whuTT1YMJ+z8zrkIczpgTCdqqgd7aE6gvJQf9i
	xO60s1PM/qSGIop2CyE8U6nhoKYDUHkDhvD+y74oevlHVVTvVEZwSxXsdWu2DSzwhRDiNAf/7Qy
	rgUFjDaU9PCzNGO20VqcJcLOlsq6bRq+GslcXPBKG1kVHnEnYeAmP+w+22oEHU64b4k0B50/OYr
	3cGVUK/0jpGg==
X-Received: by 2002:a17:90b:2d0b:b0:3ab:b39f:41b9 with SMTP id 98e67ed59e1d1-3b5e06aae44mr10430997a91.61.1796666563303;
        Mon, 07 Dec 2026 10:02:43 -0800 (PST)
X-Received: by 2002:a17:90b:2d0b:b0:3ab:b39f:41b9 with SMTP id 98e67ed59e1d1-3b5e06aae44mr10430967a91.61.1796666562713;
        Mon, 07 Dec 2026 10:02:42 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd40701sm314690a91.11.2026.12.07.10.02.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:02:42 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 23:31:44 +0530
Subject: [PATCH v9 6/9] ASoC: dt-bindings: qcom: Add Hawi LPASS macro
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
Message-Id: <20261207-add_shikra_support-v9-6-0de030b0b6d0@oss.qualcomm.com>
References: <20261207-add_shikra_support-v9-0-0de030b0b6d0@oss.qualcomm.com>
In-Reply-To: <20261207-add_shikra_support-v9-0-0de030b0b6d0@oss.qualcomm.com>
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
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796666524; l=4580;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=uaOWSI1mT/AKvDFjhjq5kWFoQyLzTacTmiM7+2lGetI=;
 b=hykOcgKbzXaWTfr8njb5iwjEmMW72HVoXDISnyqDoak8HndBYC+pj2vJ+lsS5MjvpqYWPT2Rr
 I33OPuBauDdDbCog7j+pE0DGCDfg5JYPiJZUcICO1Q/GASJcmHwNFPf
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfX8gHIWhCCNKpn
 BvVCYtGkaWrNEN8EkMgxCgrXRTazoTJwmjSlHHdIGhsq444eQvXqEU8vsE2Gz/rp0jRS/eC4BCD
 a4WMWJS4YHcfgHuIDlLxfjLp6rLirzM9NYnKFl67E6c2D4aHAADidJXntFGHDpKijVEcVkEoVnA
 hV1LBoPvAy0Mr4EUMWGJ41XmfONRECFYX2DE2UISQ/7fIR83KtdyujOUhmoyxQwIeS9jd0yJU3Y
 gPVx+aBOjc9lK/ctJiVH5rzQNdQUbFQgoBNYP6XV/j6GSJmX9Dq5lwrjwcBxGpssFgkSr8rsUUE
 mbEDb6SIO6sJDdZIUaJCRmZN1zzJPY7THLcls+u3JhfeJpeBgBtKndB0NB3ceUmXrJjBaQg/5cM
 P8svRw53mh4vXGwvFV5tM3WbFTGVWZG2+oLe6+a03+db0X+6t4oeSXeJzRoXNNJXa9qUhDmm46P
 5zyDSRYBXwsqqLI8dBA==
X-Proofpoint-ORIG-GUID: HVAdv729BYwtNlbCQW6jhnCPbPigVD6p
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfX4Pr5tf/pKGHT
 9G9juJBYZSA3wKKEstChfe5BpcXQlUbhtAuHih4xZ0UjfAqixWvR2j6/S7CPtcDG998jG6fq7Y/
 DVOMol/+zZhS04+DX2xYrQkcAEY9gnM=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b16f4c4 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=QKLxUzbeBypczxc0BNYA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: HVAdv729BYwtNlbCQW6jhnCPbPigVD6p
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070061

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
Reviewed-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Reviewed-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 .../bindings/sound/qcom,lpass-rx-macro.yaml           | 19 +++++++++++++++++++
 .../bindings/sound/qcom,lpass-tx-macro.yaml           | 19 +++++++++++++++++++
 .../bindings/sound/qcom,lpass-va-macro.yaml           | 19 +++++++++++++++++++
 3 files changed, 57 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
index 2c4792aa337c..17fa54799d7b 100644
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
@@ -164,6 +165,24 @@ allOf:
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
index 093343f96f67..77323fc2227e 100644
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
@@ -151,6 +152,24 @@ allOf:
                 - const: mclk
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
index e11bd006557d..373b1a0c9066 100644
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
@@ -191,6 +192,24 @@ allOf:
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

