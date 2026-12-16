Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407408;
	b=SG+UPaqfVNmEnav/1rFwZdqKRBYwGp7OBpTxitnYxjuMicAEYHD9GPJ29cHTdTEnnm4i
	 kz+7Y98kZH4oX6mvZ+6pqz4tuIMo3eb1xRvc6QRWdU2zMUiNxPmuFRDDko+urtwWe/ENL
	 DffCaC6/wBRW6bol/Zpw23e0/pRN7JOh/0mCDWtjx5czd935IL8YlMxp+S37lrWjSaqOO
	 hycDuw7NZLOJuR+L9V8yj9vSbNVO4+OZl6+72FybJdA3/bp25ZuH8S81JRQqi7Pi47IwZ
	 tatIRMdVclFJcBlJSro8vIJZYwS1AYTeFbOO97sKVeM39uUeTYVLKAYb5YpIb1xr+5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407408;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:X-Change-ID:
	 X-Mailer:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=w44mUlr4c7yk5o2j18ZQ3cUm+bEjPeXTBA3jFO1ArHA=;
	b=FhClIGSvOUrGlOYbWBxJb0YaQ9V+39BkgxDszCwyjMnTfksANbiFZ6hi8Inr4M1+xP3v
	 iMJEbY489C/gpu9E5W3UMKfdahP0ae8Yg1to+IEf75w8FuBpbX/rCe4YLthvYQB6w/KED
	 mCCdE06Ht99BD56fJ86Cyu/2Vh166ZH/HBaiew7IlZ+5Aty2Hli/1zGTpPT9tYYCXAr6b
	 6MxSBX+5PsoNvCNs3i2s9gXH08+gq9oyvcCgt8DhcYT+IJ5Cc78cDNKU2rsCI628Zu1tE
	 wbQJ8xQpZl+Qf5uN4oF03C4DK5MDI3ROVDwD2Jo4zweFciTfBjIjxfcskoKsubbOYOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pd9XmJyD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PK2++fft;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 579D9606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:50:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 579D9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pd9XmJyD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PK2++fft
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bDpT2147776
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:50:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=w44mUlr4c7yk5o2j18ZQ3c
	Um+bEjPeXTBA3jFO1ArHA=; b=pd9XmJyDNl30YJPIxBdFsKkT9QdmqhTGCH8WGl
	SyYOfYGTm/3+b3p2NooJGA4IOUerFxpYF6wuoLqEjmNsvD94wDju5HozaQLVjX+z
	Ukw8zxO8aoMp+X8Tr7+1tWwxWiaakmv8GFk65ar2u+y9ICgu7bhIh3hwQn/C6uBz
	kyNs8hJSM/bU8CMU3cOnMhz4g+rUKPa7lOD+t1fyhyQd7mlzdoPaqLvOWeYWo/oy
	vUCnGQdkPXF7zh+n0RCPnMxodjhJyGaC0QQGJVztY8OlFyudMqiM/fGtvbV6YCL9
	xYGJ7PeFq64qHs8eO66UVK5dIlICFdPA98Sg2FFBrf7PDFqA==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7smbt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:50:03 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce12199112dso107388a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:50:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797407403; x=1798012203; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w44mUlr4c7yk5o2j18ZQ3cUm+bEjPeXTBA3jFO1ArHA=;
        b=PK2++fft6ozw9LOdO1W2E9hn3pynt6JnVCOjzRnC4NH8s5+NEJvDFDWPg3fd8Ts3ih
         A8AKFDPkDpvrBIP8GYDYQ82GYBzFceLPrxucNMOkI4TGyR8s6Pt/fK0ER6RaOtllAgnA
         tE83gsfpqf0tSG/eQaiETdNPGsVLjy+2RvBmOo0Nt9SC4+WIlocPIkAxeFJvcjYDb1bh
         Dz2jQnQIdYH/j443ja81yeRouFCfNSw0JspBBiUkT/lE7vPttb9qNgZqlSKjEWecexV9
         bt8FBsykduVB6xW91acWgJyPPEjfrm3V/ibwZKkRCQdlETBjWhkzCFwg2YPoDACTY6iU
         Yaow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407403; x=1798012203;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w44mUlr4c7yk5o2j18ZQ3cUm+bEjPeXTBA3jFO1ArHA=;
        b=jgwBWgQsYYd+aGqCIygq/X8ty/47OvptSfG57HCATQnI6znbxqz4fXmtvhKQMMcaq1
         HErLZ4lLhAGvWjz/mwPLIE4p5bRbrs0/dc2BvzwLQ7mjL94YFC0cBTIjCWdIP4k3EZiO
         evnLp9W2wd7bKy17pm/23hGk2EHbat+7FDm1M4tHswIbqKDZuh2tOwGv7M9eBhjrCcD9
         4W9YaPlb6Vn1vvvOTwSTQxaETR6FmzhPKxOonVI3E375eaQLawijxtenmOFoMFzoYYiN
         1KRMjL39uNrkBp0trxLaKgeOHv0fKt8IifWVaS7anxOaqXzME4VGy2Yz4psHrYGFK94z
         FiBA==
X-Forwarded-Encrypted: i=1; AL+hErEpTI89oMu9yN3jo8Ef+gMd48xUyNeYEsgrZbfuHrk17BamAnFjgPWX69RHOE86Cq8WH1Wj6ypVYHUCCus=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzli9V+yTV8D4NJq37tW9QKt250bnQLIYMa7HqepaxQ5K1rVPM
	YwNp4kKDNzwXGz25ReCS8L4IRfMfaeqj9YfLcRSa+DdfxW9U4sMZeoi1HRv+D4M3oSrbVBqqWuv
	KlDVM68M7mK9YJvtrWGa/EKluPHZ39jnJ1dwwaSWbdZAGU5EW4KYLw/DPDSNmUEIalUU=
X-Gm-Gg: AZFdTZcTMfEZ9Qi8GWw7n0CcDY8GpIiGHBLKuer7oM/f2MRwjmn+1MldycNjaEM7OVV
	pWUzkT0aR9sweGWL9cwowwZ0YKP5OO6fkIVR+OcNROX7lIKQG1hRceJF2kYAxCJh3O8ytC+WLBR
	Jyu+BnbiVYttGijz5fJGtkj8qrvF+AWNMhtdMqYpzWIyYczvcozPdIYy31cRbJ3NUQ0ru5T/fdD
	RtYFDZeKNhrIin/FlnXbgjs8BffqLhIdgpEPLdB5vPunqhTLcwWuslflplhjFmyNpHZYMnKDoS+
	jdNerIeBjZietBVxuQ2akJMXwxHVV1JKOW/QnkQg8flYQQFrCUMl3RBYv4WCmOB1HKk+RROMDW+
	ntxPwQLY5XXszYMJN1P4IgpwZL4cL5f4eLRJKiGElNQUWKJ0RjsqyIc/pStXj8C2AcRWxi5kHLq
	5ZY+YRViksJNZTmC+EYIbFz7yDWQbpMXmL2Vku3kTzJqou6EA138O5xi1MG7+xJxsovrIFdm01D
	g6Fkg==
X-Received: by 2002:aa7:8048:0:b0:8e0:8d65:9615 with SMTP id d2e1a72fcca58-8f08cf03547mr1898872b3a.3.1797407402979;
        Tue, 15 Dec 2026 23:50:02 -0800 (PST)
X-Received: by 2002:aa7:8048:0:b0:8e0:8d65:9615 with SMTP id d2e1a72fcca58-8f08cf03547mr1898839b3a.3.1797407402380;
        Tue, 15 Dec 2026 23:50:02 -0800 (PST)
Received: from hu-ninanaik-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm4368956b3a.38.2026.12.15.23.49.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:50:02 -0800 (PST)
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
Subject: [PATCH 0/7] arm64: dts: qcom: Introduce SA7255P as Monaco family SoC
Date: Wed, 16 Dec 2026 13:19:47 +0530
Message-Id: <20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com>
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
X-Change-ID: 20261215-monaco-gearvm-dts-94c215503586
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX2CPfSrtn3uua
 0/+SxNei15YGTuKXum7mY+QbX7QK4/WiQ3FiqQPWszHdlDQfcxWV9e2xd54lcg/ecrMTB/KHneb
 a+/mrm0UeMAW7Q4sNNsVTco2dKjSZbJV/b1jBjLTx46Bfg1qfb8czob/th19jeF/Cxk2Gu2aYVo
 PD2HgezKhItBNlU1kwm4Z7/s0HpRYvxFIhnl9ChIeD44M3cJVWLzgGeRM091hs95tcDh4ziGR+f
 A2kO537oBTRrn9Al0hjqSLUxS1/XB8UNugrZr3BtEXbWCX4X3heqnYxvOoKLwAY6xMEHRfCYKv+
 epSQHOJicWecYfaonCKR+Gh3Q5dF5Cje+Twg1FP8tsArd3P3nUUpLCC7CsglaESzdIdsPx52wts
 04Tjo59QY0neM0JxDzQTXov4CVWIa8XVpxHlejYX95OX2dduE8fak+dF86ncUB1tT1E7VnjLjTj
 aBXdZbcq5YWsssg2hfQ==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b2242ab cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=g-FM8_9kop1I3XgImk8A:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfXy0K4kYHporsS
 5D+0roi58UUVQFfWqEgrl6pOQr/PZcfG0FhFywNlG5PypNEcSxS5jORGJo9XrMZqH396N67CX33
 2gfxgidvuxK2Q/NyK4/CwfME6aWNmS0=
X-Proofpoint-ORIG-GUID: ZzMuACLFmuzrImz-iOlK0bi7zWhKc0dy
X-Proofpoint-GUID: ZzMuACLFmuzrImz-iOlK0bi7zWhKc0dy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160030

Monaco family has two variants: Embedded variant (QCS8300) where
platform resources like clocks, regulators, interconnects etc. are
managed by HLOS, and GearVM variant (SA7255P) where they are managed by
a VM acting as SCMI server.  All Monaco family SoCs actually share the
same hardware configurations like memory maps, interrupts, DMAs, etc.

Following the Lemans series [1], this patchset moves those platform
resources out of monaco.dtsi and gets them accommodated in
monaco-embedded.dtsi, so that monaco.dtsi can cover GearVM variant as
well, i.e. monaco-gearvm.dtsi includes monaco.dtsi and overrides/adds
properties as needed.

The last patch adds the SA7255P Ride board, with UFS storage, UART7 as
the serial console, I2C, SPI and UART interfaces, and thermal zones for
the PMM8654AU sensors.

The bindings for the SA7255P UFS, QUP wrapper, I2C, SPI and serial
compatibles, and the SCM memory-region change, are posted separately;
they are listed as prerequisites below.

[1] https://lore.kernel.org/all/20261031131042.1200862-1-shengchao.guo@oss.qualcomm.com/

---
Ninad Naik (6):
      dt-bindings: arm: qcom-soc: Allow SA7xxx SoC compatibles
      arm64: dts: qcom: Introduce monaco-embedded.dtsi as a placeholder
      arm64: dts: qcom: monaco: Move pinctrl states into monaco-embedded.dtsi
      arm64: dts: qcom: monaco: Move platform resources into monaco-embedded.dtsi
      arm64: dts: qcom: Add device tree for Monaco GearVM variant
      arm64: dts: qcom: monaco: Enable monaco-sa7255p-ride board support

Yadu M G (1):
      dt-bindings: arm: qcom: Add SA7255P Ride board

 .../devicetree/bindings/arm/qcom-soc.yaml          |    1 +
 Documentation/devicetree/bindings/arm/qcom.yaml    |    1 +
 arch/arm64/boot/dts/qcom/Makefile                  |    1 +
 arch/arm64/boot/dts/qcom/monaco-ac-evk.dts         |    2 +-
 arch/arm64/boot/dts/qcom/monaco-embedded.dtsi      | 3454 ++++++++++++++++++++
 arch/arm64/boot/dts/qcom/monaco-evk.dts            |    2 +-
 arch/arm64/boot/dts/qcom/monaco-gearvm.dtsi        | 3052 +++++++++++++++++
 arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi     |    2 +-
 arch/arm64/boot/dts/qcom/monaco-sa7255p-ride.dts   |  223 ++
 arch/arm64/boot/dts/qcom/monaco.dtsi               | 3304 +------------------
 arch/arm64/boot/dts/qcom/qcs8300-ride.dts          |    2 +-
 11 files changed, 6794 insertions(+), 3250 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261215-monaco-gearvm-dts-94c215503586
prerequisite-message-id: <cover.1797397676.git.ninad.naik@oss.qualcomm.com>
prerequisite-patch-id: 359b7a5a954c05a3c327fd796920d3c9734bfc48
prerequisite-patch-id: a90118cb422f1c6d7a1077238c24ca854b3d7e23
prerequisite-message-id: <54889078481dba90f31a794aae19ef81b0fc813c.1797397676.git.ninad.naik@oss.qualcomm.com>
prerequisite-patch-id: 2ae8c1a3ccbf25516622de59588198483653715e
prerequisite-message-id: <3f3ac7b7b5fc2c1b096ef5670e7d2f61eabd6d82.1797397676.git.ninad.naik@oss.qualcomm.com>
prerequisite-patch-id: 10dc8205b1055b1400895244da120c9fa48602bf
prerequisite-message-id: <83c902b3b2d373f2f4a715bc2576cf030b4cf2da.1797397676.git.ninad.naik@oss.qualcomm.com>
prerequisite-patch-id: b76db74bd01f9659674d4e6e25e5e3e056a93acd
prerequisite-message-id: <bc885a8fb12af6c337159f68e8e1e4d22e8774b9.1797397676.git.ninad.naik@oss.qualcomm.com>
prerequisite-patch-id: 5772fe9712d1c0f7805728eadd98810596feb26f

Best regards,
--  
Ninad Naik <ninad.naik@oss.qualcomm.com>

