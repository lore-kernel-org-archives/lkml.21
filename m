Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479789;
	b=1sWOG7XVTgDDdJwlhX6U1lSVrPNK1s+ktLTwAPcQYaRrtJUepVc1D3N1sXc2WXM7Qnby
	 C7oJZ96dHMpWKE5aW7fd1/c8NITAXgzlUSp7pGyLnl/Lg6p1Q/uaji7/kpq8u+SQais6G
	 yNOkWo2QoCJ4GRJ6LRAr4hK8QYvY7SlPv50i9A6En1Zyh+cjaqyxW2IfXDGSd/+x68huq
	 7qxyLewYyzAuZ5CJU7vK+TfIN3SI/C7CBygDg884BShYBiPe586y6j2zpdhc/PT9z0gpK
	 60+qi2T0h32Z2j/BMuCR2/775iirwME+dHPUJ9hb5IjwWC+1LHRxPZ3EVaeaYUjdMhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479789;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=in1NMvaskz4VUZzD0vqCJkpBdyxynKaavJyc2KecGhI=;
	b=XvkNWGOkjoZxeKYsfCTkmCyz01Ai0pRUFPohDS6j2rId6r2nWIlGVpKvsoEAzdUcxwpc
	 SOxPthrj07+0Z5TyA+9b1p1DIa7gPfxD7rlp1EtQXSLVRdVpFh1TGBj74Kr1j0jVWXHXp
	 2XLhNSGk+eVyvesflVAMlQLRF/e1l2AhMMnmHeNPSW64nty5Tfpafax6jrdiow4QepIjU
	 UfIKKB2NvbZqz6JbLyPgEInZjFHFJ1zH2UDKMEOyxX8lkIJ0FwGWXj+H+BZHJjopHsZMF
	 G7wR8pvcCnhlJFnNJvXbslOlR1eGQwWFXDdGzzJkPqduO9RPhM4Qg3ahM9UAkMegC8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OFMd9BqB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SwqmIXjD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46868606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:56:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46868606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OFMd9BqB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SwqmIXjD
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bWoA3029129
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:56:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	in1NMvaskz4VUZzD0vqCJkpBdyxynKaavJyc2KecGhI=; b=OFMd9BqBQ4JmDtUi
	yVV+62m4o1o8zqy+9hLBZFYmbTr4k9on24uvWeLg++gcMQcDfO8KboJBrdIlZylS
	ji0SZVWkZc3BPMvtpaKIwPQbmmay2T/onQ+K945ia4qYsiEydKZ8nqeCWbKLhsFw
	A3tfTgHnng6AeRpJU0aBD1I5VDvGz6UbDYoolpltJXeh9FQvWofSqj1TaU4rTBKO
	QrJNaMXmaPacu4nv4mlM1XbryRqI3GOk3M3W3f6KjYkwZzxHqC5848ugE4OE6p28
	X2lAVOxvVrcNfrrnRR8Dk11aICGxAiseI68P8HQGpuOslyMp9d6PtJ2z8+H3xbRj
	cVojbA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01c9wqs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:56:27 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b959e3574aso249961a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797479787; x=1798084587; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=in1NMvaskz4VUZzD0vqCJkpBdyxynKaavJyc2KecGhI=;
        b=SwqmIXjDVnYC0qIiYM7cNwcVKI8AuJRH8XncETQUxvOcUQ8IUqAWmvDQlBg2TQ/dfW
         BD0YsvEONT71MTTcvNs+3RrrhyodPnysFF5F/6VFv/i/ee5q80wfV4pDFWniAJfKc6de
         2E8ZdIZOzMkjHfMK/0UbDnOeCoRCFgH4D89W8Jzx0gGf/udQbtFrKOle9FJdtMxlPgJa
         I6l30HTjFeCAX9SUNMWInsEjuIKpRtXISuBVzCkP+ma0cQJUjoVcAcWtkGGApgN7xnzT
         zyCRMLAqT85SryagAEbOv6pUnRs6NPB90NPHpu9FVW7W/VQMjF0cFBdMyPJs2jER9lej
         Gi8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479787; x=1798084587;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=in1NMvaskz4VUZzD0vqCJkpBdyxynKaavJyc2KecGhI=;
        b=Rmd4rA+AOru+rq5+vjN2jGxz4KpGm6o59JnAeXaSyCEY1H5rqOmLuz5/6zwfyw38nm
         eOB441/oQNeyDawXxJFgZmiwAoh8tJJ7Wc7BZDrj7KsWGRl+gwo+NnVqGow6wU2OBCSn
         gqNey6fqmB82ybXwuasSgsVAOZs1XLt3g5XfyIt0H4HSSN1VC0mrXxOfBJhyGjSSLf9q
         RjJCyrCvexwjpau7YP1c/Q3QucqVaQc4v3CFpocxghBTHxGm+uZ5A56Zh5QcuuaSjgDx
         4VjrI2M0Ht2K3nco6g+ZvX0fLRhYHcLJJsFnHLticVB0AbEHcS8IDya/mzL38FDrvo3g
         SwAg==
X-Forwarded-Encrypted: i=1; AL+hErFMOODsS1Ql1gLsnHXy2pDFjpwCFVwQPLiwTJM1PBtx/Hz+iIM1Vnfbe3I/OLFPNUOm8UDoB8EXpzIM6yA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAZ1pn6pKTZ0lAPZYZ99ZP2GDNnuQdFBB3BS+FyVH8pxZoqv3L
	Oegi05faXukrssvj/lRmLOVBrRsxjjMP+8PqgsqL9Lix/6I4dvZ/YY9D6ifHL1BSJe1jwv6UcSs
	jgQNwJI7dWQ69x7E7dA+obmph2kylXBJhce1GIsb0C6SrgEpspGHoCCMmmfEifufEmHI=
X-Gm-Gg: AZFdTZfXDA3TXdkSlOyc9ug0zTmpTZg7KskpeHAzqhkpH6tgBIrdkjUEIQfob8m5PEm
	u82K+d4T3Tg1oV6ZSjVUclyb2NtUKAcMyxNuPj7Nf/UCoQgmUM/MHPpTfVJgsEU1aP8J8DpXQQk
	NiQYvt+H8lkfxJTh6ucTgNQp92MBCvjpnVx1kiAQXn/nifG76qD0jSSxv+IUSvyDRXzA46QxkiT
	HfUK8szju13cd4iiWUfZUUM9DxW+esRio8tf4OQiQcF38DEVf5WlnigrT7whE3EOCcM1io7oqHC
	R1AhE9x6pI8TF7I9FydCOnE1ktvR6PmM5TP3lK9IwvmKbcGix5niJWun86y/MgJEMaVypLcFO4x
	4W6NaOr1iRwSFFeWMeIRWjf4xBPRZkHLfcHpJ3TVXWzrg0JqRi2A2JQxJyErq2Auw5xGfAVbWUL
	XNKgboWp/8
X-Received: by 2002:a17:90b:1dc8:b0:3b9:6188:405 with SMTP id 98e67ed59e1d1-3b97017819emr364803a91.29.1797479786545;
        Wed, 16 Dec 2026 19:56:26 -0800 (PST)
X-Received: by 2002:a17:90b:1dc8:b0:3b9:6188:405 with SMTP id 98e67ed59e1d1-3b97017819emr364773a91.29.1797479785960;
        Wed, 16 Dec 2026 19:56:25 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm6852982b3a.38.2026.12.16.19.56.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:56:25 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 09:26:03 +0530
Subject: [PATCH 01/12] dt-bindings: clock: qcom: nord: Add Seca DPRX
 support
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
Message-Id: <20261217-seca_clocks-v1-1-9ecfc2684fc9@oss.qualcomm.com>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
In-Reply-To: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-GUID: O443xG6rL6QxHwNx6zjG9wLfuRAMHMfP
X-Authority-Analysis: v=2.4 cv=LKPz05W9 c=1 sm=1 tr=0 ts=6b235d6c cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=swPLJn819pdep0cUObkA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfXx43cEsm4XRnB
 K8j5ukA6ZjBxDn8SwRWC/994rH27ZsDUriDhyn2orWlnVZKTAyE6mezln9HJD5qnHOIysOpJGZm
 qSbzplOUR4c+wE91fmkpE+TVWMhrZ28=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX1/0r5P0gFWPC
 knMNvbXah8y4aISZcDwy1SMsJEn+WofTM4n32agTos5aVCgqFOPTtt+s7c6RawL/2slNPiW2NXi
 YZfIzCIkKbKnN0BQVKRzID8HhwRUXnjpeUX4QGQAfsh/iM+wMlJHx1Oo95qc9fevfvD4UNAfirO
 sdKszcSygHeaXr0KEwr+oMfDbrJJWV72mq6fbKDxAu5IvPW8mNnyZGLbqM4DrFSB5JCfXJt9ecH
 uMIs6xu7W9sfBE+epZ6Rp9V3/Z+SyIkIIGY7cYRq6LpWbZIg1jQ4+VzPGThImOLfURz2VnZ0JyK
 3pT9tkCA5GRvimvOGxjqp3ywV01Gv7kgJjYPvK8Q2tCkKdDvz8SEaHMT+AnkjRIuHGdNn/ZLmMq
 Z1gek2YayWZFegHYlV3VLyfrOrsOWrX7NTbXRiR8VfsanuNFX8x4wRLmKks43WMVpvqPxX9rqlq
 xjo73ZKycZRsFyhqZYQ==
X-Proofpoint-ORIG-GUID: O443xG6rL6QxHwNx6zjG9wLfuRAMHMfP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 impostorscore=0 spamscore=0
 priorityscore=1501 phishscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170015

Seca's Display Port Receiver (DPRX) clock controller is the same IP
block as the Qualcomm Nord DPRX: it shares the same register layout, the
same input clocks and power domain, and reuses the Nord DPRX
clock/reset identifier space. Rather than add a separate binding that
duplicates all of this, extend the Nord DPRX binding to also document the
"qcom,seca-dprxcc0" compatible.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,nord-dprxcc.yaml | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/clock/qcom,nord-dprxcc.yaml b/Documentation/devicetree/bindings/clock/qcom,nord-dprxcc.yaml
index 1d5d6f89114885aa4faab565dbb8a6dd9b3bbf1a..4f14fab80d7430546de33cc41c61702224d41376 100644
--- a/Documentation/devicetree/bindings/clock/qcom,nord-dprxcc.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,nord-dprxcc.yaml
@@ -4,14 +4,14 @@
 $id: http://devicetree.org/schemas/clock/qcom,nord-dprxcc.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Qualcomm DPRX Clock & Reset Controller on Nord
+title: Qualcomm DPRX Clock & Reset Controller on Nord and Seca SoCs
 
 maintainers:
   - Taniya Das <taniya.das@oss.qualcomm.com>
 
 description: |
   Qualcomm dprx clock control module provides the clocks, and resets
-  domains on Nord.
+  domains on Nord and Seca SoCs.
 
   See also:
     include/dt-bindings/clock/qcom,nord-dprxcc.h
@@ -21,6 +21,7 @@ properties:
     enum:
       - qcom,nord-dprxcc0
       - qcom,nord-dprxcc1
+      - qcom,seca-dprxcc0
 
   clocks:
     items:

-- 
2.34.1

