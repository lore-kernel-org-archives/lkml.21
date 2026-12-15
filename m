Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345488;
	b=0YJrqIEbxs/kalKkun1Y3nDPn8uIAK7itBDHw5Ss29aLZM3pbnfKe218n5tCVk7Y5w/M
	 mIIm7ecicUOuBz9RSTZExLkJL50OWIe4MVRoGuUGsBrFdOSFIumHUYd/roz/SMa9KfmNC
	 vgB6+q1D+EWm1wo4C6neJdN0Y6yBoBIDvn1GonmgSP4d/HA+iGLpCevm5qeM2YK8cYFkF
	 3cljvdUi0uKeD6TTUxudK+dS0r0L//bRHikUnlHiPug3VMTlvM7aXUkVe9uPyHiC+AZGd
	 uCWFpkxV4Ay4tl+f4WOMUeJL765K9+0eGmgCDoB22qUy1YzZZLehcLMwRFYDeXZLRCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345488;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ij+0iTJCaunzEQkofVBDRqAPYuYwpd5koFX4HbwN0MU=;
	b=gKBktyjbHR514rG4OP+1doldcmTnXAfSlBu6vLOq/ikqK2hVPTQ0JhVuF6Hafe+Tn3NA
	 gfpd1NIoqPu1vq3r2bJtVdqvaJha5W0+I/jWSl8k0fPn/ifkwygJnZAfe2FczyperJBAJ
	 M6Gb63HuFMIXZWliOiebn5VR/VXa9pZyeQztI55sgl77Pcaqm77c11s7fxuw18J5g5FUw
	 akBbFVisfCPvAiSAEr4SGx/yA3AHAiczI1+QenEwYU/hypghualMm/7k6mxUstaN6DZIc
	 X8aFwf9WmFfYQ1quq0muD0Bf/VeVoWfJFwNYmJpaskjudq1sW7/vzJMsrtt7NdubmrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eOvB1U6q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DdeIXDzY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 461B9606A33B
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:38:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 461B9606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eOvB1U6q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DdeIXDzY
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1UxK065276
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:38:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Ij+0iTJCaunzEQkofVBDRq
	APYuYwpd5koFX4HbwN0MU=; b=eOvB1U6q5cyQIQGEKn93c/jSKykZbWmauWnt9j
	ks+jYqFnDWD7/tMw89tLU+b38CogCvmqH/7gC0j5oDeY/bJyMNUTyUvupwBoODH0
	PnpnE6c8fxsw2YxGMNRZPhXlovD11GEtDh0zuZuhuCS7wAvSYpYbWMDBaT4m18IW
	mK8g+4PB4He+9RdBEtXcctP9y0Jl5JfzJsIyvHSx9C7WF1yn+ltY+mgRKx87KAzK
	oJRFtX3lEvD7EG/1/hrwLhVuvRI07saIgkT6su21M9lZqpOAwFBykGEa5OZDoQzQ
	qQX5itz/HXANBGbMinnnk1/2Ir/Hl0TscQjo2dGErW60eVCw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd52s6c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:38:06 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f4dfa4b9d6so7868965ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:38:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797345485; x=1797950285; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Ij+0iTJCaunzEQkofVBDRqAPYuYwpd5koFX4HbwN0MU=;
        b=DdeIXDzYSQuUOgMmGXbIuZ7Sk6eArKXKBe/stohEQbb5ycF5j0yBylwRs6xxin6gmc
         MW6OSdy5Ur+vglSk0NX2TICO736xxIGzVkM0smh0I7+/TrvAu2XxxG7lFgJw4o0w5M0g
         2U+lrGjpCD0vusbTol7tGP2pMREC4Q9U8ju20ftaFtw/3FO62C+sfAQAY0yDMZPx8wsd
         qYxkCpEAmDs9MS0marEBM9eplIf+8mGkuLJLEa7+3CIGkkStfI3yg9G4YtTaS04U2Q89
         g7Cco+k7Wj7+rncs4fg2vy5xyhS3ef4aKJQFAG5xT8mfiLnFQp/FYh46qvfd7zBW1JxN
         3R2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345485; x=1797950285;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ij+0iTJCaunzEQkofVBDRqAPYuYwpd5koFX4HbwN0MU=;
        b=EVentovJOaiYMZ7YyCv16kpKtbWEXh74/Qxu2XBapX0Bn4Zvn6gWY2M8ykuGHOiAuV
         T08RvDnPv2jP38xlEKCIPWWSTa19/fu6V8pEhWj1eyCXLJTX7tKLrmIPj8idyVP7Lj08
         JS0rHQ2GtelsU2Lzj1TT/yzGNrkONhIIoRrUyr67D4wfUWmwzGxYa8cBBCMVpcpOTMUo
         YFkuNroLx+pQBAxitP0qJSf8ivMNmHSXRwARTYCnCIG+oAaht0SEeVGNUgM0wnCrr7rD
         QoD3ecumHhVN7O8v75rjFqtzefF+ANOxrzb7HvNPEjDazlXZIrRe803K4cVBZjy7B9mz
         TBMw==
X-Forwarded-Encrypted: i=1; AL+hErE6zHO/kox7vYpQxq1kkflMkhvSiwIJFarAJPkuO05+YrZkhheWP77haa+qacm6GxAh1nk/iIpAexOOK3k=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2kBi8V5ruklbxG1lTr7VKKfVmO3HIHVsqP48zkBGlHuyY76ma
	CkmyRxAQs8rM3q53JbM8ZgYfZ0Frkf3Hffse+RAXSiTH/kofgwQR08ra+Upmt/yPjesQwW2KaSn
	9pujMWMkSH3BdHrlQ6iVE5oT5ST6jb3uZ9ONmG2rz6DF52blWE91nqj3Nw7RjEBnamIM=
X-Gm-Gg: AZFdTZdAS9XJfy0sm2xHuSHoJP7aZHyHIJZ8Tnw5zNe6DoNPgw30GoumYFTFDZJeBB+
	kibxIvU+Vp0ETfoh4cBI5AzpcxJxIo8aaVS5ebcO3Dzsms47pUPKThHxLlGs6g0FtrdQQGWN15c
	CJ1L1uDyIV4MOI8psjxtO/CpRyMbG0ZzzKdNQgLU9EOV6vMMfHCGsJMZ0qmFJH37FI39tY3L4AX
	vEzO6xRo6B0Nqb+l2Fxxx06VfnH+WfIbVVZYI7kKcHoy7JVno6rZ+sqB+pbZCgLH3+VIRf5jpVz
	YjO40AW871eJ3uzo/7lR+7bqSwHDa8Zl02IfdGIZaBYo7C03vjRoZj/BoEBqHvsqZ1a6CWJcA1R
	NcqEdPNsjc6xvt52jZKwQ08WtsykXe4Rndw5tr8cF0a0c8yP+loiggc2YpJg67Up6wakxPUflic
	lH2J27MnqYs4rkTA==
X-Received: by 2002:a17:90b:224c:b0:3b7:e57f:da78 with SMTP id 98e67ed59e1d1-3b93137bfa3mr2580835a91.25.1797345484895;
        Tue, 15 Dec 2026 06:38:04 -0800 (PST)
X-Received: by 2002:a17:90b:224c:b0:3b7:e57f:da78 with SMTP id 98e67ed59e1d1-3b93137bfa3mr2580779a91.25.1797345484256;
        Tue, 15 Dec 2026 06:38:04 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90bc98bsm15292878a91.0.2026.12.15.06.37.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:38:03 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Subject: [PATCH v8 0/7] mfd: qcom-pm8008: Add support for PM8010 over I2C
Date: Tue, 15 Dec 2026 20:07:48 +0530
Message-Id: <20261215-pm8010_i2c_support-v8-0-bcc15d4e5c75@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIALxQIWsC/3XSS2rDMBAG4KsEreugGT2dVe9RStBj3KjUsWslp
 iXk7pVT2mQhayEYGH3/MOjCMk2JMtttLmyiOeU0HEthnzYsHNzxjZoUS82Qo+YtqGbsLQe+Txj
 2+TyOw3RqBNcoEYTBIFh5OE7Upa8b+vL6W+ezf6dwWqSl45DyaZi+b6kzLH1/AbYWMEPDm0hCR
 GM7F9v4POS8/Ty7jzD0/bZcbMmZ8V8CDrIqYZG8aFVELzqt7YokHiTBq5IoUtsqikDBOIMrkrx
 L5VQlWSSpZBuch2BJrkjqUdJVSRVJadTegQm88yuSvkvI63vSi6SCBKkJfFybyTxI9c8xm2VPa
 B256A2QqUjX6/UHw/4NzokCAAA=
X-Change-ID: 20260915-pm8010_i2c_support-3062421372c3
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Oleg Keri <okerixx@gmail.com>, Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797345478; l=7536;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=yUvV1Upw2l2Q4qzgX2h7zXiR3HgIyjq4NySwfNE+USY=;
 b=Q0RktomyMjzQcdktUPNWX5uR6jJiPIEt0KU8k+Rj8asSrc8Rr0BOAlzxlp2lqjbYogpeZ7FAc
 QFZK3BrLeS0C+sHDwfwt3qyfdnYt3K23mfCN8RQgVs4hJEVG92cts4f
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b2150ce cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=z8h5OD_BADl_26_57_4A:9 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfX6q4ghgR2lwmD
 u1GkyYphApQE+h58LD8QdP3meMnJ+stSfJS3bYRa6VB5UHlSgINVmFVZStal0psNVfdq7Dyr3YN
 ibzHpPg7h1/jHlekdAPkrLoQ9bWJVYATORFb325mfZMssQ9kUe3hjlIRXAoWDkSPBCFZSNODePz
 tJY5m6McM2m9VeLqt0gAGcVPAxd6SBe0oiqH1AtLfD2njppdNSI+wT18jQYWjgJwcZy/UIi5Fu7
 roc6jYJ8VhN14PZxYJPKkUErCvq2eOdwPYxFc673e28wPc3hew7nDOpqLCKOFq5GjfBlQHz5YU5
 5ArnVzSL3HTmO5x9T8W1euhKdSBsCTyUkdc2NF46TBY27VhTsKRTH1AYlsGwIKAIPVTMN4AbJXi
 5/SfCwOq9BcUidgMIcYYXlDdu0VymAMxwba+2oEICnqKjjdSMfa5OXb5xGWLfWTlOWT4vQbjN77
 e/oDrEb0tV4x2DjCJ8w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfX6rRija+jnoFV
 TOya3nBZ4Iy5n2WdiMyxgbMnLChhSA8J8d6c8w3i5pvZmPwYh8XlZtGdQHWcofKdhbRnqoZb+kI
 xLTcZq4Sxp6OBf0jZvet5gxDpCirpmU=
X-Proofpoint-ORIG-GUID: iqosqiS88D3KVelxmZZBGAByQY7jD_nu
X-Proofpoint-GUID: iqosqiS88D3KVelxmZZBGAByQY7jD_nu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150058

Jishnu Prakash, the original author of this series, is no longer able to
continue it upstream. I'm taking over as the submitter for v7 to carry it
forward; thanks to Jishnu for all the work on the previous versions.

PM8010 is the next generation PMIC following PM8008 and has similar
functionality, providing 7 LDOs that power camera sensors and associated
hardware, with some differences from PM8008 LDOs. The series also adds
support for skipping interrupt configurations which is needed to support
SoCs where the PMIC's interrupt pin is grounded, such as Glymur.

Patch 1 adds the new compatible string for PM8010 over I2C

Patch 2 adds PM8010 LDO support

Patch 3 adds dt-binding macros for PM8010 regulator modes and updates
documentation for supported modes

Patch 4 adds mode voting support for PM8010, which is not supported on PM8008

Patch 5 adds PM8010 support in the MFD driver

Patch 6 updates documentation to make interrupt configuration optional

Patch 7 updates the MFD driver to tolerate a missing interrupt

Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
Changes in v8:
- dt-bindings: Make interrupts optional (patch 6): also disallow
  "#interrupt-cells" in the else branch of the new allOf: if/then/else,
  alongside interrupts, as pointed out by Sashiko. Without this, a node
  that omits interrupt-controller could still declare #interrupt-cells
  and incorrectly pass dtbs_check.
- Link to v7: https://patch.msgid.link/20261215-pm8010_i2c_support-v7-0-928aeadb71e7@oss.qualcomm.com

Changes in v7:
- Jishnu is no longer continuing this series; I've taken over as the
  submitter.
- Dropped the "mfd: qcom-pm8008: Drop GPIO support" patch (v6 patch 5):
  it was already merged independently as commit 4a1d9b4fa4d9 ("mfd:
  qcom-pm8008: Drop GPIO support"), so the series shrinks from 8 patches
  to 7.
- dt-bindings: Add mode constants for PM8010 regulators (now patch 3):
  documented the meaning of the regulator-allowed-modes/regulator-initial-
  mode enum values (0/1) and moved the new allOf: block to after
  required:, as suggested by Krzysztof. Reworded the new header's comment
  to clarify the constants apply only to the I2C-connected PM8010
  (qcom,pm8010-i2c), as suggested by Sashiko.
- regulator: Add mode voting support for PM8010 (now patch 4): corrected
  the commit message, which incorrectly referred to a "status register" -
  the driver only uses the mode control register (LDO_MODE_CTL1_REG), as
  pointed out by Sashiko.
- dt-bindings: Make interrupts optional (now patch 6): replaced the
  dependencies: construct with an allOf: if/then/else, since dtschema's
  implicit interrupts/interrupts-extended equivalence doesn't apply inside
  dependencies:. Without this fix, dtbs_check would regress on every
  in-tree qcom,pm8008 user, all of which use interrupts-extended, as
  flagged by Sashiko. Dropped Rob's Acked-by from v6 since this changes
  the schema's technical approach; would appreciate a re-review of this
  patch.
- mfd: Tolerate missing interrupt (now patch 7): updated the commit
  message to mention that pm8008_no_irq_cells/pm8010_no_irq_cells also
  skip the qpnp-temp-alarm cell when there is no parent IRQ, as pointed
  out by Sashiko.
- Link to v6: https://patch.msgid.link/20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com

Changes in v6:
- Rebased series to for-mfd-next tip, fixing merge conflicts from style changes
  in of_device_id array in drivers/mfd/qcom-pm8008.c.
- Made a binding patch to add mode macros for PM8010 regulators and documented
  them, as suggested by Mark.
- Updated mode voting support driver patch to use new PM8010 mode macros in
  pm8010_regulator_of_map_mode().
- Link to v5: https://patch.msgid.link/20261116-pm8010_i2c_support-v5-0-5626ba17c0fb@oss.qualcomm.com

Changes in v5:
- Corrected value of HPM threshold load currents for L1/L2 of PM8010.
- Link to v4: https://patch.msgid.link/20261111-pm8010_i2c_support-v4-0-4549cab1c8e4@oss.qualcomm.com

Changes in v4:
- Made following changes to address Konrad's comment to implement mode voting
  through load currents set by consumers:
  - Specified threshold current values for HPM for LDOs supporting mode setting.
  - Implemented .get_optimum_mode callback in PM8010 regulator ops.
  - Assigned PM8010 regulator ops only for LDOs supporting mode setting
    (L1 and L2 of PM8010 right now).
- Removed ops member from struct pm8008_match_data and in probe, checked
  hpm_min_load_uA in place of removed ops to identify LDOs supporting mode
  voting.
- Link to v3: https://patch.msgid.link/20261030-pm8010_i2c_support-v3-0-995ed1ec7a72@oss.qualcomm.com

Changes in v3:
- Updated commit message of mode support patch and added regulator ops in match
  data as suggested by Guru.
- Updated pm8010_regulator_get_mode() to read LDO_MODE_CTL1_REG instead of
  LDO_STATUS1_REG as suggested by Sashiko.
- Added NULL check for of_device_get_match_data() as suggested by Sashiko and
  updated TYPE_PM8008 from 0 to 1 to avoid confusion with this function
  returning 0.
- Link to v2: https://patch.msgid.link/20261014-pm8010_i2c_support-v2-0-b395d2b3f668@oss.qualcomm.com

Changes in v2:
- Simplified of_device_is_compatible() call in mode support patch as
  suggested by sashiko.
- Added a change to drop GPIO support in MFD driver as suggested by Konrad.
- Replaced match_data parsing in probe in PM8010 MFD support patch with enum
  identifier and switch() statement as suggested by Lee.
- Moved interrupt configuration from probe into separate function in missing
  interrupt support patch as suggested by Lee.
- Added MFD cells for no-IRQ variants of PM8008/PM8010 and updated probe to
  use them in missing interrupt support patch as suggested by sashiko.
- Collected Rob's Acked-by tags on binding changes and Oleg's Tested-by tags
  on regulator driver changes (not on MFD changes since some significant
  changes are made in them now).
- Link to v1: https://patch.msgid.link/20260918-pm8010_i2c_support-v1-0-de33d78fad9d@oss.qualcomm.com

To: Lee Jones <lee@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Guru Das Srinagesh <linux@gurudas.dev>
To: Liam Girdwood <lgirdwood@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: mfd@lists.linux.dev
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Dhruvin Rajpura (1):
      regulator: pm8008: Add mode voting support for PM8010

Jishnu Prakash (1):
      dt-bindings: mfd: pm8008: Add mode constants for PM8010 regulators

Konrad Dybcio (5):
      dt-bindings: mfd: pm8008: Add qcom,pm8010-i2c compatible
      regulator: pm8008: Add PM8010 support
      mfd: qcom-pm8008: Add PM8010 support
      dt-bindings: mfd: pm8008: Make interrupts optional
      mfd: qcom-pm8008: Tolerate missing interrupt

 .../devicetree/bindings/mfd/qcom,pm8008.yaml       |  63 ++++++-
 drivers/mfd/qcom-pm8008.c                          | 156 +++++++++++++---
 drivers/regulator/qcom-pm8008-regulator.c          | 206 ++++++++++++++++++---
 .../dt-bindings/regulator/qcom,pm8008-regulator.h  |  22 +++
 4 files changed, 393 insertions(+), 54 deletions(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20260915-pm8010_i2c_support-3062421372c3

Best regards,
--  
Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>

