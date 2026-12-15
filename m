Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345519;
	b=rU/0qN4gBcx+wVwD0fJtxvMOkHAr/0q8yKD7gWIrvrjv/NaTVxY43uICNzSSjoFaTx9N
	 GIsJAiHv4nWlcAzLJS5bEevStbHTPiUz3IOQCrkP1SUGnfdZ+PuH+T1vFUXJKgzxmTWRF
	 PTxg85SQHDd22nfLrVzoaqgOpEDaqcVxtWrIrLUkwRAT1jiQnfg5qNyonVaNl5/GywTJ5
	 6CZeM3ws7UBxS9mNMN5YYYUvvVCAp8hGUsKe6PgCzzWsGIhJm+OKVY99eXmvqe389RtYN
	 qOIdOqLALrkcy5gVQ692C5HZ/QarZbz3KIub1lgEzJWhDOr9Ivm1iOv0f5zvhhpvkmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345519;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=t4zQnbSwm4r25EEVDxpCUFR6O/ffpd6w/DNX8qYoNtA=;
	b=J/KaK5cKOypEncZHlx1Jt0H37sG5+O4/J0J+Lybce25NQ72SoRcMTz0IcBdRDTnxZUwP
	 /JjY98w4kmAS2vf5hz/0JxtNIdQv0aZUamirX4Lmu59qFO9tr7ujEIGM/1uF40KxoFYlG
	 /hKrqWqE8wvMEVQiDbw4CNKnqO9QLXrBCEHPuMAoUSuHAN4si9SWSOhl7OH0WvSxpi7gq
	 tPftnR7sHnrfy+l4IVaK0QiwLO6uz+Dz2MixAaZjCfkXklMT0Fa5WBF87QMCtQq/ItXGZ
	 z07rZYUa+U1s1f1k+N6KXcEJMKJxYJLMRffcRd6LamaCFrAjij0W1BelD7obBIv68rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V6it8Ul0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KG6vEtXa;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D7D4606A33B
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:38:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D7D4606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V6it8Ul0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KG6vEtXa
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1Ga01238507
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:38:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	t4zQnbSwm4r25EEVDxpCUFR6O/ffpd6w/DNX8qYoNtA=; b=V6it8Ul0VNjPtSqG
	Fh0cv9m0BpX4fy1WYjzeVLYYtOAywWvtAkqAbirXBwzfXmrY0jMuZ5gwY3IeZrNS
	zfpkDibF833nJDCi/K6823zfG032CBYXbMNaZn/PP8n4FPtnSRJqOJFNmKrcUaaA
	EfqUNX/AkF/XnQqdtJLK99yOcVBkoRcUvNRi0E55vU0jE3qrmWa5L7cOXcd6/hZZ
	9iktjfDX33KBFBaS/joy3AaJdAiSXxSAR9U1e+DmXFwbRm5us3+4N0FSzlD+V60O
	DvR882qht2JjSgAwy0H77D4JCmycDiRmkkNsdyoQdM66LNDhndp/vGTt2gW3Hyr0
	oGWrKA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mjd8c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:38:35 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b59530b9beso785443a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:38:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797345514; x=1797950314; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t4zQnbSwm4r25EEVDxpCUFR6O/ffpd6w/DNX8qYoNtA=;
        b=KG6vEtXapML5Y68yQnsa3zjyCBS05ust6JlMu+SRM906wJxg9+2YtEzU59MEtTLTsV
         t0tGvDzxyIC1fP4K/WNsDVx66nrJpQQASYQ8J4ytUQK2LsuetIqI4SnvaQ5mTw/XCGrq
         519vyRFsmhgIRUFMpZ/tFLOVPdvmse6CGI4YZmugPl+OgVBmNw8V+6Z4XjuUBPSpRMY7
         ckDABANn7sK8y4KltZN04xqm/WxzMXZP5DLmkPc980eGVl8DvQoo9NbFotnm/4R7KTqL
         lEqa6q+LUE5Ud46xo0ou0+1m7S0w2nOtQAAFVRUoTub6fGAGAtqwqnO38hwcyR6Zh/lZ
         BDcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345514; x=1797950314;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t4zQnbSwm4r25EEVDxpCUFR6O/ffpd6w/DNX8qYoNtA=;
        b=UVT2LniLFOJ6JXAvnnfvmG9YqS+jDMiJnrZEvAbQLXp1wyeDG05ubB2Rr2/ggNIVGv
         kYnxgRKaBLjmLsqKzgpq/HbH5Z192kIIW21v2XLUnUJPEID6m1b0Rd8U0y79zQj/fCa7
         ldGNkFC9kX1SR9x2AcRUWLAdueWT40z+ZcRuv4eU2HCBJCbQlET78AokvO8Jnqv/64sW
         hhCKNxehjYng4eO5ZpNkUbcuqtJOZiIBomhvyliOGDEwCv5pDZ5O1mpLRE0LmO1u7oui
         LHlzVUP11r609i2opZuyT5I96hDkOE8onGxxb2NwKK0VJ6gQwSWhrHLVKQOGTKId7Ibl
         BbRg==
X-Forwarded-Encrypted: i=1; AL+hErEOwIxSt3JFL5p4uyLa4XrL+yt2F2us3JxBgrIkMslO6niXLmQZyrIlFSRC5QZMiD4v28uWT+IpXYB8WVs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKIHXYq3IBzBig0elSpiA9KT0kSZ1T9xCgPXvASK4YrElJrqmu
	yYpyN6pUaIBYuAHB+vWfALgSnEm2mL5RsiCLctuNa5rZMBbeWLyurlvwE2D663fPRaji1ZaSLmJ
	QrEKzXrmV1VhuG85jUv23M/Btk9YZut6Kp8Sj++mhtrETU6yypK3YOWNs87ycsGXCVQM=
X-Gm-Gg: AZFdTZfSWEyny9jaUr3z84OS+6FtvwxbHFTZL8v7AWCYetNfxkxX86NzOAl5XUarmIN
	elcg/RjrPHVM2GDHv7sN8wW1tjQDD3P6HrX2ND1tUDQvWspfp56WejT8J39PRjdFMfOxP2zI7Cl
	n7fA8VYl6w7MyFV9LNovSnT+qCpjcGcLL+dbJ0g50521fD52Fv+D+gcRdIOKjCACjvCq7ha9zrA
	xIXyaIIskr2PziOhEyBAEuzlunSVUYvAoutnj+/o2M/gP1kSlTfGswlmIDUupFM7S1fiKQLsJwX
	YxAArmMXLxfbYzzB4+ZnAAyNPO4bGCe7w7tn+vTFk+tCvvJOr7G/LL7JehkHpEIAkRHRsaj7+0+
	dFlxCbuvV3YnQr0BBzIEQmtQop8POOeZYQk0UOPa8IRJbcVF7OQXA60BcEv3K42tSAPpoDWhv6o
	aaQ08QamMyz7RWqA==
X-Received: by 2002:a17:90a:dfce:b0:3b5:4162:368e with SMTP id 98e67ed59e1d1-3b8e9fd4728mr7162427a91.25.1797345514160;
        Tue, 15 Dec 2026 06:38:34 -0800 (PST)
X-Received: by 2002:a17:90a:dfce:b0:3b5:4162:368e with SMTP id 98e67ed59e1d1-3b8e9fd4728mr7162397a91.25.1797345513657;
        Tue, 15 Dec 2026 06:38:33 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90bc98bsm15292878a91.0.2026.12.15.06.38.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:38:33 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:07:54 +0530
Subject: [PATCH v8 6/7] dt-bindings: mfd: pm8008: Make interrupts optional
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
Message-Id: <20261215-pm8010_i2c_support-v8-6-bcc15d4e5c75@oss.qualcomm.com>
References: <20261215-pm8010_i2c_support-v8-0-bcc15d4e5c75@oss.qualcomm.com>
In-Reply-To: <20261215-pm8010_i2c_support-v8-0-bcc15d4e5c75@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797345478; l=2216;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=szi9mQHufVfTSqLkFkJICfOR+87zYADLWYRQddi7Kqw=;
 b=01RdCLvWLOE/QLNnwENe2tDlBM29Ua7o5DSYVv3udbKeA+g7NwOPStR6ElHF0Uzf5IJC78/t4
 fuEeNbC0emWBZEhBVJOe3mn/it5Y8ZHgtUV4oIorXRAVpKTDSHAgfLI
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-GUID: Nd0aOTjQdNEQ_3Rd2WWuW8D6_OjyBG7s
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfX3g4RDYrq3q07
 IOBZdWcyt2hUd4w8C+qyNtCQ5KvEX0DC7Gv55h367D833yP/k9bo7H/9/OSg9sSuSYcAW1UmAJV
 45WACEIruz5p3RGYCRRA5hP+9XkQvEupjqjnlyRh7dSZhvVVHjmG8wuPsaHeX8dDOUOPk3Vr+xw
 tjPfI/Udwk/UvhUAhZpsgHoZXRx+ADq+TCkqI31HBxYyPRA9yxpH8gEPzG8UMQsX3fSpzfXxDIk
 oTBxuZzyed0XyMfel8vfKx+qvdZMRK+EHybhJFsrqCaN5sIwIAyhMqDjHz2qjnDsjRVSJtcd6c0
 qe3job9jlbtacpeoD0jRvpQa3to/qPe/dG1GcvUjIe1dECPR6kcZHmBlFQ+4sO9P1r2f3aGLcLG
 vjqn0y8UbG76b4jIPuTwgki6BADvawJMgRU3QpqYjq994zaUZ4aVRikZ4Kjr8ckfhemVSpLxJJT
 ng4T2t/AeWhZQwORNcA==
X-Proofpoint-ORIG-GUID: Nd0aOTjQdNEQ_3Rd2WWuW8D6_OjyBG7s
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfX47iNj2xvFZMa
 8WX3RJUHbiuGmuE/nOsLtRHFM4ZGgpvcGqpeP1oRJVrBPYEKFNTfcOIiqvj5KuY4vBPbKim/0HW
 iK7oOwkrX2JVkktoK6Ol/Jlr6DO3D6o=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b2150eb cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=4cxIWt7mJY01c5oq_VAA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150058

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Some designs integrate the PMIC with the interrupt pin left
unconnected, deliberately. That of course compromises some
functionality, but the core function of programming the voltage
regulators remains there.

Use an allOf: if/then/else to keep interrupt-controller and the
interrupt-cells count tied together while allowing interrupts to be
described with either the 'interrupts' or 'interrupts-extended'
property, matching the existing in-tree qcom,pm8008 users.

Also disallow #interrupt-cells in the else branch, alongside
interrupts, so that a node omitting interrupt-controller cannot still
declare #interrupt-cells and pass dtbs_check.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Co-developed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 .../devicetree/bindings/mfd/qcom,pm8008.yaml          | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
index 19db1cec4621..e409cd7e7bfb 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -113,7 +113,6 @@ properties:
 required:
   - compatible
   - reg
-  - interrupts
   - vdd-l1-l2-supply
   - vdd-l3-l4-supply
   - vdd-l5-supply
@@ -122,8 +121,6 @@ required:
   - gpio-controller
   - "#gpio-cells"
   - gpio-ranges
-  - interrupt-controller
-  - "#interrupt-cells"
   - "#thermal-sensor-cells"
 
 allOf:
@@ -141,6 +138,22 @@ allOf:
                 regulator-allowed-modes: false
                 regulator-initial-mode: false
 
+  - if:
+      required:
+        - interrupt-controller
+    then:
+      required:
+        - "#interrupt-cells"
+      oneOf:
+        - required:
+            - interrupts
+        - required:
+            - interrupts-extended
+    else:
+      properties:
+        interrupts: false
+        "#interrupt-cells": false
+
 additionalProperties: false
 
 examples:

-- 
2.43.0

