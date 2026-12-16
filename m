Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407412;
	b=xqUXsP7aTPwdQNXANF+2UBSxzN/wczbk1cJHPoqp6vbcYr4H3UtSFhrLu19/1ZpGTIvv
	 E2WaFrsnM7lYNAiS0yvxT9f371TmqslBOSCN9DLxjF/sjvdstDck+o//Mo1KQXUkRL3iX
	 1Bs9bF4XReZiDcgbgrILlgsZG6HiLvwKXl5ZAsB6btrvvo44eRrShQDHbRV6Yn7ynYjf6
	 vzmUQMUWOoFAc4k2fXMe0o+HHU8R9hOHNBJcMB/jrdBMgzkSs4xj2nPu0zr37ONQVuUfM
	 1b+tji7cRL2qUPibJTepXEYwJnL7k1cFTl5539Q3z/YenllTUA3Bo+XqTrPvmrlE6DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407412;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Mailer:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Hs+JjyE7oBgQwOfQN1CnRkzIEbKGP5uvBE0sFXARv40=;
	b=hKopN+r2kZ9QkgCgFJHyG441O+2dLwAon5ISVRtnjR9MThzVAUqubRNYwj0h6yZJUFEV
	 xhq2pu9YXB2+OTdb6m7mbojidGu/MhcRHPg1D15DKmvS/EiMVNLNrjhSK7Tqj1HUlLjOU
	 UsblC/kEqs089zi3f1Q9NDKTOrcs4lrboJ8inNN+mEsR5jGj3roZpVVSgB9LXj4nqROO0
	 /XfFte3wTlnvwsKraUs8En948v57aVnmkPENXkklYc9YmqiBHBgWRTuj+BrsjloEP6dWX
	 iuWjAsi1eE6bBtTLsLWW/9lC2S65L88t1D2QLFxmtT/ULgMtK5jfA4Hz3IZ6do3WLfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n+YgShy2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ee6t/rh/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B2D4606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:50:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B2D4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n+YgShy2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ee6t/rh/
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7bOZ01573639
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:50:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Hs+JjyE7oBgQwOfQN1CnRkzIEbKGP5uvBE0sFXARv40=; b=n+YgShy2lrXLsUkq
	2kyYsz0YOe9k4W4nSPZaM/RudmJ1uteF/VaRyKBax9pCOescEc1VvKilOYX7rOpu
	p8feOh2N+EEueWTKi+YgPVsgntsM5D0grQ4kD8D5l9xvDHUF7fgsyt4JGmE1wlLW
	mTPsO+Kjgh5RZ+UG4nd0/AwSLTJ+JMJeRTgEeewuUnE0TJHeFCvL3LPFKnVy+pbp
	98WdouE910o2qMg7Wb03BfkZU+VvwPZXsurM68ZSLWqD9Ymv4luhW1qBUmClYJOT
	u+K+qnnC7SztFQOWfZZpQWWkSD8jdzzBXFXZC8rqWhAcA8laGwZHUgRX5x7UnAAT
	kYnbtA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8ummk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:50:11 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b52b35b4e7so403456a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:50:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797407410; x=1798012210; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Hs+JjyE7oBgQwOfQN1CnRkzIEbKGP5uvBE0sFXARv40=;
        b=ee6t/rh/swgnv6a2EnZe+gWdXGjIPBYd8vCGouObmSN6P8Vskg+sNMt8AKCE75uAlF
         D0yXYJpDEN4K9co8CaAkkyA2fB9iTHqhjK60bRZJVZ9GpJrGpRFbXrHh2J0EOxKAewXk
         pQXuEYRZrIeKk8Ihbni6SiCWyt8lcS+HeaktkGrUMk5gwW5J3l0jj1X4PKV3YVTbCKOJ
         gZ0By3CRaE3za1CrbWtsA/oRRdLs7qCqzBFQUKJMLNzzJitVOduyQ8uU4CUnxfPbG7Ys
         n1leCK+SB+y3mnBrAVuWZaVzgQXF0hZ72U4JvSaX0lNkQXTxJrHPQYbz6+UuAAeYUkJT
         PaXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407410; x=1798012210;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hs+JjyE7oBgQwOfQN1CnRkzIEbKGP5uvBE0sFXARv40=;
        b=zkk2zjpZ3PSIt+K5Hez+RFPPsknsThQ0T+M+wF/kkZa8BwkBhDq08SC/rpuqRJ3RB5
         BjQhQuLPHCazbMehjh6rQE0+6BZCA0ibPlavAquFNaGuvDop1EDh88URuguE5IAaIYs+
         vNj25nN5y7ShKAlTL3YWBtCTOeo3GrVHkTQV90EuNoxfLg7cnf7+AGI4N7WziIdylK54
         BTindWbd6RrU6bF5sWIaxtNsJ30ru0glJrhRtnqe5UnkCsr1pQRlCCSACLD0lyaAgrR4
         tC4KMM25HctlKx6kOzV8whBZdEF8Za6Q8Y608dRt/P2yQSMQY8wtMIX5thNdrvksQ/9E
         MPaQ==
X-Forwarded-Encrypted: i=1; AL+hErGfwF5+PU5xRed3nwLak2aoOgS3C56FIItmzs9oOBXCWaROichzrLqqLAHoyG2U82Eh+ONsmE0zN2lmzgc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEz+5CdaJRxPwbdkonIrbRwgcoJIQlB+vyOthkmI0TfuXgr7/4L
	9wYa0TCKFjwCm/e3lIaMa3BYPpcWjckkSqNYWiCVw7kcURC2PKUTfEP3BZ8lSTOY2asDQTbb7NQ
	yhqMz8mfmMSSHIikUuRuAHXHQtBtQ/6zLyzUBtFnVBQN+vw8RnKdX4jiqijIEuNjWrWE=
X-Gm-Gg: AZFdTZc5X93Fbplq6hqQ9vZvg/lupxmU0d3lvXd5BG5YflWrkEaOhKlMuHe0Bkrg2+V
	lsuzj5Rvm2pz2Y8JnhSERkk6onTNDtf4VRAInDjS4p63qnkBJN25HuavVwHyKLaXqIv2PhWqApU
	AQuCWnynPfGkcUeYAaQsI9F1yN0A8cHKgTKD4Y02f+lIVBTyt7NUmJdRBWmV9dyOsnN13aJst/z
	Ubg14qG/4vSqOuTx8pPsP4EJiO4PCT0NpaDac9UG6S/NrqAIdIpRg21RQtxPZUdZFvuvItFYNyr
	SuSs//4nhdloaAMQ/ISUfCAiRLb6DktprOCsnw4y/w/9TIdVdh8wFI5U/ZgEYnYDIHAbeakTXDn
	vmTVO8wwp/ljc9R/BW1MTfyflsLltAcKPSZxcDiPaBLUB1KXc9gsSoO7ih72KvzqhMxK/frYsbF
	ep3zdE/ES/y+8G+VPfQC2nc8BFltc74zoQTQyuiLMhJD5NV2+yKPM0ct8nsW32MgzwE9pTwrgTe
	TkVbQ==
X-Received: by 2002:a17:90b:1646:b0:3b5:dd3e:8fc8 with SMTP id 98e67ed59e1d1-3b945e35548mr3344608a91.0.1797407410341;
        Tue, 15 Dec 2026 23:50:10 -0800 (PST)
X-Received: by 2002:a17:90b:1646:b0:3b5:dd3e:8fc8 with SMTP id 98e67ed59e1d1-3b945e35548mr3344581a91.0.1797407409703;
        Tue, 15 Dec 2026 23:50:09 -0800 (PST)
Received: from hu-ninanaik-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm4368956b3a.38.2026.12.15.23.50.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:50:09 -0800 (PST)
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
Subject: [PATCH 2/7] dt-bindings: arm: qcom: Add SA7255P Ride board
Date: Wed, 16 Dec 2026 13:19:49 +0530
Message-Id: <20261216-monaco-gearvm-dts-v1-2-39a5230075c0@oss.qualcomm.com>
In-Reply-To: <20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com>
References: <20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com>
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
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b2242b3 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=f00BEeHE8C4t04T4m0UA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: 0HgRwdsxvWEbDK2cZjrpZYL80oCkjoXs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX8ib/Z/b381qS
 n8vOvjMwkPfzn6pyTLxmxzcELjlzrcOSpWdzuHSA6gQIdzab7MpRYUDX4M7qb2OTI/LUOiYI7OY
 I1JG5IsE0p/X/AfMSKSZQSfn+0yj2HI=
X-Proofpoint-ORIG-GUID: 0HgRwdsxvWEbDK2cZjrpZYL80oCkjoXs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfXz4MNyeNHZikC
 37KjPoq3z1t8z0MF+dGnHQSxrmVIqVj3XTWQCLf92Gfy8B6SynHCFk/j8J4+YywJlwggiicCzMx
 SFE4bqWryd0DdyVsz7P8FSfe64RAgEE4tQI6S3mtlQY4OtogBxnvnd8vO2Pw7KyF5VyGOSUROsj
 KmmiJu+IUhMCvyQUCBaxpWc+NGt32Gkhl5mw6dmy4Fw8kHAbHhlN7DlUtM3R4v+aqx4bQE1A7Lo
 GFycQkwIZLwcFdyDyroKvRB8S1QgJhDDxI06s6gPbxMOnpUFyp3PJNGWudBzJEallIHIRxuW6CZ
 dozabKVygeQXA1exuhG82E66a1YC5GXxP4sRfTEcrLdSsOj0XTxVEmKIftLO+aWEA2Uq48AD0LG
 pQhYjH5nGiaeeICIzrnJ7NcRTJEcGhb2drBYTNDwmU85laRNrutHI5WQTplA18+WO8OtZdx6EDz
 GAqnOYVySaBISLILm+A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160030

From: Yadu M G <yadu.mg@oss.qualcomm.com>

Document the SA7255P Ride board. Like the other Monaco boards, it uses
the qcom,qcs8300 SoC compatible.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index d659fb000036..21f34e9d2a03 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -500,6 +500,7 @@ properties:
               - qcom,monaco-ac-evk
               - qcom,monaco-evk
               - qcom,qcs8300-ride
+              - qcom,sa7255p-ride
           - const: qcom,qcs8300
 
       - description: Qualcomm Technologies, Inc. Distributed Unit 1000 platform

-- 
2.34.1

