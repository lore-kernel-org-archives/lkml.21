Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594259;
	b=q9v9iubgmW5DVZPiGhUSse7Mzhf6yKc/jNm35Kp4f0oGzJAgK6VQvHw27HLngMpH9Mbt
	 Q71xHRAixSRRruKfpnk/97NHp3YbZ0xhjsOjUWwvtQ21tFStwvKOuae1b10TK9peCndBs
	 UfsB5PPALgviys5gMi3U3a72L6AZLgxdG6KwgkGldeHpDq7w+t1+STBAxJ/9pcgId54zG
	 MMUWde932xTPM/EqWvzwqQKay7EXPS5bllkGDwGJ8OWATsadJrdRgepn/owXufsGrDUoT
	 Rvx8/Ooo2GrgzzuqwZtp5sVSChm+bbIs9vNECDlh/6FIsXKbxVgKIks1MLfe433gHmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594259;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
	b=diVscQimQnWd9hjNPZ9lM2ZvNIBFNfLOPBkRDbQ5FJjClLfAIK4nl1vsBSXKt1FAxvpP
	 do0eHgKTdSaEATq6acH1WSpj/p/IbAx1L+pRgg+b7wG2nP8Rt4X06Ylkg/d1oxUDDD3vk
	 t+i6vQzFmxTIG0U7Pgmc2UdP5wEAZAfixPdPvVBZHZdhsTUx9r7RL/Pv3z4kDm7wu/0LZ
	 PI9UmYo65Oh0uhA5zJH/5MAT8KtRfo2LlLRIh73rB4Hg6qNZnLRjJ6c9ONHt1sHHqWG9z
	 fSYIhYksGBU80EQdpD9f5WuqN3SPPjRbU1yWsBW3ltgPv41B8VryJC4Uuv0FPG0ev+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UOVbX+yW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bMHaxtf+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FBE2606A683
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:44:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FBE2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UOVbX+yW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bMHaxtf+
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfsfj2075060
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:44:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=; b=UOVbX+yWX0a7hBFb
	FmDDAiT3W11sJEgKL93f4iCsWshdXXeJDPFl1LlAZxp/wua4U6Iwv3RSwIHFszfQ
	+q7tRMaDQKtqdWRByF0J9glKV2D4K4Dc8unrA4O3bKugbg2JGE5ID8+s/b3OufLT
	XKzGaNAZrF1n0sdLgPfgCSzd0hyzjnisKTbtraiXSlxE6nFYkEg92fv37+mGzUf+
	8LKd+Q33Jvr9hgDbQ9ksGZFEbKZYRtJMK2pbTEbcxBCpt9RuZoEspK1yqX9QXG7T
	8zkMF9fxAawU14tOO3jaP0OrLM2e1yJqDBZZbrCDwDoysy5g2FWmhO1dQT5kdse+
	Q/clew==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5a44q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:44:18 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b539019e1aso1658646a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:44:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594258; x=1798199058; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
        b=bMHaxtf+634nzVBAfh5LTyDlGq9zbD70T5HkfudehrqGhK9mlUjUV6qvXSgsI80HFA
         B5bd9CI0QIxrE7GhoJydnktPZTXxdlVLDG4epp2lYixXYlS67J/pOoY1upWBCG3cjqD2
         oRI0fYBqkWdCkqz4Nwg6NIymO18VOBvjHL4pKlmIajRB5KTB+5ziPZfu4BNO8/WXIDz8
         agOD2ZuTuy+mpT6PGw7CB8cYNtZNbcwwH8wYWSU1yVeAxPny9YLYnp9djXkKgZPa3kXu
         RVdDsvT2RGsOkzlh6tMXN5DiwnSdQLPa46FnSgLbBcYPMM//eNQpBTxSIT4cBzE+oVG8
         MvhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594258; x=1798199058;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
        b=0GXB6di02Ie0OuQNHYU4CaOCMMQMQLi2dbKr+T6I9114dtgSjLdHF5jYp1478xncSI
         6ze4OnQQqX/SDmVoruqldS7y60Ueo0B8u8ECJ5h0f/CI9MVFZSwsQ5b1JnnYBpCplbP2
         zMgdDiCCd/iOv+Fk9P9L1pgjw5ypHYCwxer8EpRrTOVdlGoTdkxsYe7f6giT5uwI4sU/
         QkpPzEWhq3FAU5ynhwD1XLW3XcvVkRRaK3iCF/uP9qLeieyRivfH3ZnV+IwksF24eDfr
         yjjtXUk5jUkPjr8AiT4MEVo3nAgKcQS48Du7b1xiEs0OH9s8iOPxuOudjFHUMPVlBLhl
         9KxA==
X-Forwarded-Encrypted: i=1; AL+hErFJ/t3IEfU4NMmqQGBJW4Ar1RLiQ1IxuDiZB8mS62cd6mdfIOEMwR4znL1Mxt9qXcfdwfvo7HXv9Ku1tyQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQ14qu0WTbHp+5kb0EJb/fXsK+DC5EUdPypJc0t9qPrsADwjK+
	PJ0c8FjBEh3YsJyY3QGAFreAdDtupLHaTTzuoB7NGPGKRX70D4FS34Lo/EWP6j1bq1ij7lcBt7m
	jQy+AOyAoOkq8l5yaj53kZ1AsIw+tgkP5hptzZnNeUsLtCZXCvcl/7vIhxOHZevrH4AM=
X-Gm-Gg: AZFdTZeL0BcBnVShlZsw6anq7XpyGPfh6UhGfsOsnBkXjzHdAL5F1C3UQEOcpFZnJqU
	eKGVz8BCTaIU+7d8Utbrx2t18pXEOo+95IEB//nddzZtaBVvaJVx+Xwd3VB99oMRv4rd6gnLjAV
	Q7TpWIbBvuostO3y3/CeCTveaidXhgOgxyan7m+lkw0qYY7Y2KJKiHX0MZx6PC4C4USqGiGVawn
	go3ssUPBBmyqDP60l5DfEfl6fbElsitQWJVWjclVM4VTi0DKJOP+ptTAnY4vY6cHtSxWwM63b3G
	ycUlqxDwf1yZgRwQplgGxlFZQByf/ExRLl/DfBkc/D3Hqde6epOeKn/AHyFIwtkl5LPMpHt/L4n
	KaJpB6pXILpX8O/sjq97KkISoCxStXeBfjYIh7+si2ewYYr5yKP/r9ETpcMs9LOBO59vU2618Jf
	GHiujC51iuFczzDg==
X-Received: by 2002:a17:90b:4c41:b0:3b1:83aa:5b53 with SMTP id 98e67ed59e1d1-3b97000dca5mr3900559a91.58.1797594257944;
        Fri, 18 Dec 2026 03:44:17 -0800 (PST)
X-Received: by 2002:a17:90b:4c41:b0:3b1:83aa:5b53 with SMTP id 98e67ed59e1d1-3b97000dca5mr3900528a91.58.1797594257350;
        Fri, 18 Dec 2026 03:44:17 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95ed7sm22102515a91.6.2026.12.18.03.44.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:44:17 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 17:14:00 +0530
Subject: [PATCH v9 1/7] dt-bindings: mfd: pm8008: Add qcom,pm8010-i2c
 compatible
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
Message-Id: <20261218-pm8010_i2c_support-v9-1-d2559081e265@oss.qualcomm.com>
References: <20261218-pm8010_i2c_support-v9-0-d2559081e265@oss.qualcomm.com>
In-Reply-To: <20261218-pm8010_i2c_support-v9-0-d2559081e265@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797594247; l=1210;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=q9JvT+JIqK3fZWs4DQuGy8M9AU/9c4DPtcBX1hOvl1o=;
 b=sYS4uLh+RM/QnovhGW1s5/zjCPs9unY/g3P4WxlorZTJrEPtWxmaZxzZCg/uzDW1fppzLy+5E
 rA60DScB9vFBdsSPUxblwQ7YN05etE05Z2cFz1zXcLiUAC52GJEUG0a
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX0t8dhsBBwQmp
 AkQ+2uv9D4+Hu6JDpZC/rNJE94Th/lJPh4V4QP0x/nmqd0SrczglRvEPR3QG3U+91xW1pZU1TyY
 1A9XKjqHAMWqflAha5Od+2MbzjwHEU9br+qXcwnk210IryRHNEHR8n6ilBU69loVJG0v5NIRwov
 ONdENSmFzOVIyqCVwy1Q2E/U8mPFEaO5rVQAu+HZzr7q5o3ggLl93P3beXaNAY7rBVR1mQnrYg9
 qGJ87eKAzVx0h4UxnjFEJ7ChMNoL4itMZYijR/ooswZPEM2ExCI99VVlgylaQmW3CGdCZSHsp8L
 2YLTrKd7MUG9yAwwg/L0c/PEzTfeMZvOkIU2+2DglFHk7EWnuQ+soefeuusivD24RyM9SMyMG1A
 VABscB2wdeFadAVcOiUjX2JF4dA+VFQ65ik585+cVzRW9iykTsvKTBF39/nO0jRKWS1c+tWc/0Q
 G3Y/TCWKN+wLLail3JA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX8r2ZJujLjFPc
 IxuUASxrGASU1sKRxUWA/XF322MfqDNNfJ8vmG/y1DF1tXlzQj/Py3uezWdTXLOXLihpYFVM8Wr
 KP6tgmlbEalaS/Sx6nVe9SOcyZbdw5c=
X-Proofpoint-ORIG-GUID: IKR_W2hHnVjHmST5Qgr232UkX3dgkWNR
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b251c92 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=a7mYcPY1mUh1UVlms3QA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: IKR_W2hHnVjHmST5Qgr232UkX3dgkWNR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180046

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

The PM8010 can communicate over both SPMI and I2C, based on whether
GPIO1 is pulled high or low respectively. Since the qcom,pm8010
compatible is already taken in the SPMI PMIC bindings and that set of
properties is heavily tailored towards SPMI, introduce a secondary
compatible to handle the I2C case.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Guru Das Srinagesh <linux@gurudas.dev>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
index 0c6e1870db1d..2701aa755f31 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -16,7 +16,9 @@ description: |
 
 properties:
   compatible:
-    const: qcom,pm8008
+    enum:
+      - qcom,pm8008
+      - qcom,pm8010-i2c
 
   reg:
     maxItems: 1

-- 
2.43.0

