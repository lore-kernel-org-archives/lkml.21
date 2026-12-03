Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285870;
	b=i5oez5bdKe1zZGPpAqZSpQjO0GRX8UgOb0tDiXBZg9/kjEBNNbwL03hRgsRoUxsJnw7Z
	 uu1nABObbqeqNS2+SnaK8kxp+k2hCLpHr4p6h05GPh/LOjwexTg+yqTCL9ilydo1v/coA
	 PHzPTggjzw1g9q4WnJ2yt4Abap3DFeT2eTKmRnVSfJk4IiqIb1hmP6CymbndqiTHVGNNr
	 zukmAzpPZnEU36ipDTmzpqbqm29XyydH95j2T74IJnHJbQqppaxtwRh19TvaNyMNRNr+x
	 CEuqofp88o0d9P9+znPaZCILvYxRV28kYTFmm9O94ijITbBc9fp11qygCLdYPgoGpRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285870;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fm1un2ZQ9RJnxs863/AFoDUaXUy9F9SFyPj6lORQQPE=;
	b=PmajbmlEBrAC3McjxFK01Wsou6z6bOEeJPT3KpA7trRMiiDYD5y4T7By1oN45USGgErw
	 KvjSRl9rqajA+q+3aA+jbBg50gg06/lhvvWyZO5LDGS9daLlsd7sXfBrEXmr+hQcaRXVO
	 fI9s282G5DXpU0PeoAXLURLRzEhqz5eJfcHf3F+6j9G8UHHlfKVd3f2r2XhB0b6eWF4qB
	 de0/9vHGmmyEo+KKFzyyBui1y5sT+0v8JUAtGBxEqxt+lUz2x5JBmu78U5H7dRCpZ7YwJ
	 guI1Fp//BORNZapfi+q1cyfiDRmb5Ph7fMNVzF5ZuQTXQGXo4s2efH2kZSsmmlkf4qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CFuPKwbw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="WEGDC/u7";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56DBB606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:17:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56DBB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CFuPKwbw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WEGDC/u7
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36jxw52837703
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 08:17:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=fm1un2ZQ9RJnxs863/AFoD
	UaXUy9F9SFyPj6lORQQPE=; b=CFuPKwbwuhZYFyp61zQlnqb7Pzh7z4SLySM3PY
	YkdFlh5XRXzt+ayF6tOJyTqhrKdV5jeROqDPKWhl8mJDeJveeWNAANYWZaMrJLyG
	FMqp7cHdIaQyaeiYWiUctb+QW4HQczp+9dvc1ThSOUnpdsWOFqz6x0SWSAFkNua5
	pr3ZHrKbCGEDS5A/q0G+ucMaQRV/qzh4vdaamActqEo5N625alAuAS+HBCYEuFo4
	kTqxsz1HMQJPRdEF/HbA7xoRLtJRZSLpx/6LQ3rS1u20HK1NrDeVWK8IsEiJ/1HG
	fW5CegDRWfG11rqcHkuQPGTjdP0vEDVUO684Ot1FluGVqNwQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y78rne-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:17:49 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b3b4208826so607162a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 00:17:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796285868; x=1796890668; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fm1un2ZQ9RJnxs863/AFoDUaXUy9F9SFyPj6lORQQPE=;
        b=WEGDC/u7CPyQFxuL+pt+lDKtWIrz9Ozds3Vt5UtM5dhmu7D44adcxuXLpt9N9auxSm
         6drQOko0SrGaORzuV+vwaExDNZZskmy2u2ZKX5DD5xuo4oPl/VZOqrFVfhV9z0xbav2S
         JS5Hwon7kMVxGGuh5D9xAitGrroDrtqj+CwlbH19ZBoKZ+evXGwvQr0NSQaPBNnzvdJO
         rhVqGWfT0vmPqoXhgAjt/rqzPqkraVIBDDoQfiy7CB6RGmnD4kZcmh8JdICLG2+b1HG5
         2DX/VbsP8LWbmny484emSFPBkYHVJRTMSzdESQfZTDkbiJQ0QngIb2mgKlDgrfIdyBFm
         JNOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796285868; x=1796890668;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fm1un2ZQ9RJnxs863/AFoDUaXUy9F9SFyPj6lORQQPE=;
        b=YX1L+FdQVvgM+pnOZ/lI/Gg7pI8Zv8NqoVRCklgljDWCQ7FePsr7y1bAgUOlFFgOrr
         Rn3bnJOAlZHx68eS3Eb/UkRaHfkAGiuPG9oIy0atog6tO+DrGeBVjefXKoH48xkXjFF4
         ms+jkZqTdB2u3XZle+wDRtYFF0cpd3UO03eanMCQ4fL+Pj9OGZGrf4U4KXPa6dNb/xfP
         /76MEMEjoHVg9OIntvgNqoufC+BN2chK5ktTxZ4hescBZXogS5J99aksS9QQBAl8jV/j
         yjTNzJZ245IFOyQMhSIp/5zxqW66KT5+Rm9OxIJ6Q7ZzLYTp58gpc7mvptiVy/96aOk4
         iCeQ==
X-Forwarded-Encrypted: i=1; AL+hErHc2u/XmdMNLmCkhY9VWOm9mI62+oiImCNeSLk7leFVDEFgaXGA5XKxv/kH1Ozdtz52VH7t/VBdeiGL8sY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+kwEW/D3XIwDSiqUiT5ZJg4e1nji32fqzOIoYVI2jjttKP8cIA
	6XKj9cniGTj/JFYEMJcCpEoeg8Y/mWj3l9MjiOPWtYJrHabLnQF1QoVnyjeBnFHfVMNyUOZxBgD
	ijDCj9RSqICUiW5b5OVApdQNMYVFOuSJv8Oqpq6rRa55LT/TjzOT0QSbHUEjv0G2NeEY=
X-Gm-Gg: AZFdTZeNNqFMJshWuZ7WL8zHN3GomJhf2MQ1eV8sIlNHRZTGh+fkqOXRANyEGIfI7zh
	ZnYP4O1A2XLacFNiT5tm4B6xkdqT+U20KB7bYU8S3m8/bQ+hg6PYQH/qDWF44AQ9zQ+SRzJd3LP
	gSUIhqjCMRM0EfsgIXBwKmOGZLZxp/xFIx4ZQ06tfpxaPDQGCPP7UqSGZy+wh69dLrg918P8ht6
	VtWa5YL2wOfu0AQRsSTSDjR594JMmvrVT+NYbKKyjYeSzLIjJ1qgh4qO5u7X0rI1moEPt8cvJII
	0XiuAy+h8puHLFuU+di/lNuAaVC01hjLvJRV59Wxwg6dS6YOHbXanHyM6Gd1iPT/lJjIzUWtHka
	HdxdONCj1z/vV2itUCNmP9/JHsxe+WIW9lhaX0WWyzxMYRAfibdl9yei9toYY9YW8wHITJwtI6p
	kVZbv+
X-Received: by 2002:a17:90b:4c86:b0:3b0:9bfa:72ac with SMTP id 98e67ed59e1d1-3b5cb6a5761mr872582a91.21.1796285867983;
        Thu, 03 Dec 2026 00:17:47 -0800 (PST)
X-Received: by 2002:a17:90b:4c86:b0:3b0:9bfa:72ac with SMTP id 98e67ed59e1d1-3b5cb6a5761mr872559a91.21.1796285867428;
        Thu, 03 Dec 2026 00:17:47 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm3245530a91.0.2026.12.03.00.17.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:17:47 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Subject: [PATCH v6 0/3] Add CAMSS support for Qualcomm Hawi and Maili
Date: Thu, 03 Dec 2026 13:47:40 +0530
Message-Id: <20261203-hawi-camss-v6-0-6a30cc09a064@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAKQlEWsC/22MQQ6CMBBFr0JmbUlbW1JdeQ/DorSDTCJUO4oaw
 t2trN385P3kvQUYMyHDsVog40xMaSrQ7CoIg58uKCgWBi11o5S2YvAvEsGPzCI6qZzZh0PTKSj
 CLWNP7y12bgsPxI+UP1t7tr/3b2a2QopoXDA9dipoPCXm+v7015DGsS4D7bquX0fz48KrAAAA
X-Change-ID: 20261125-hawi-camss-d801843c96b1
To: Bryan O'Donoghue <bod@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796285862; l=3517;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=LAMb2QuYvalMzob7ZbYE/clxvQJn1UpZrVlxXI3fUeI=;
 b=jeAvmHhKzmZIvjf4LAv+zxwwi4Jz3wBZIXJ9yeAON9KQCwSYrCWsr5cwkjP/31/EidE4EX1pD
 0gm1APLizXgCm2/V0w9mGlHoczw8rcpI0vGpuets4YzN+4X9Y4cQXOm
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzMiBTYWx0ZWRfXyqGMxy+hW1ak
 SW/QPDbb7PaRcmQfSZiVueEFMpRiie32/8PuC7OKm+yMyk4gJY6suJ1IMivoK1kPlZJmKb4Q/1w
 VkMsuhXkamW0eetl4Ab6Af1BnatE8AQ+SeuJ7WEakZCVqN5uti4bjzefpT34QcHogCquDhr2oOe
 7THWJFYhI074FbKDLOKbOdPx6AkSmLQ8NOZl6sq8JuSFDrMdmzjTAbjz0xLwjiHc/CpwRQE0dsR
 CrHeaMiIb/s5DCP5f6BAhZ8P1wnT9+Wn2XKlj9AkhbeM1khfGrCRXxZTBzTspOhTOHUE+Q3QMm8
 yAT1Zt3+XDq1IERvxx4etM4qU4dvSNm/OuDr06b+yZy9ySz6+vItstp0FB7oO66TSLn7uUzWsrE
 nRe0UB1assi1ZObFiiUuH47dJxAuE2xMpu3grM8B+YlSDGNRvJh9QPUU7CISNJ+jF7zPj8VndKz
 D+cfi8//H7c5iHybAaw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzMiBTYWx0ZWRfX4SWi2JzfFPXU
 ljIOksZaodzJ+DvMh1DQ/cXLOJe/2kZg3FT4nVwOlsOpUCYiuiWep0ZbSMXor0bixUX3sqLs2oI
 nEHU3rrkZ4laS8bH8AgY1N3bifzm4Aw=
X-Proofpoint-ORIG-GUID: PTuqscdFM9sk_aHp4ne6vOFxtYcu4AE6
X-Proofpoint-GUID: PTuqscdFM9sk_aHp4ne6vOFxtYcu4AE6
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b1125ad cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=PSXh-a3-1L_3D_hhYzAA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030032

Hawi and Maili are recently announced Qualcomm Snapdragon SoCs [1].
This series adds Camera Subsystem (CAMSS) support for the Qualcomm
Hawi and Maili SoC's.

[1] https://www.qualcomm.com/smartphones/products/8-series/snapdragon-8-elite-gen-6-mobile-platform

This is the CAMSS/media part split from the previous combined v4 series.
The I2C CCI and CSI-2 PHY patches were posted separately as v5 because
they do not depend on the Kaanapali/KNP CAMSS media patches.

This series carries the CAMSS/media patches from the previous combined v4
series: patch 3/6 (CAMSS binding), patch 5/6 (CSID clock scaling) and
patch 6/6 (Hawi CAMSS support).

Link to combined v4:
https://lore.kernel.org/r/20261106-hawi-maili-camss-v4-0-d528c7a797b4@oss.qualcomm.com

Link to split I2C/PHY v5:
https://lore.kernel.org/all/20261125-hawi-maili-camss-v5-0-1483b7f68dce@oss.qualcomm.com/

Hawi's camera hardware topology:
- 6x CSIPHY (CSI Physical Layer)
- 3x TPG (Test Pattern Generator)
- 3x CSID (CSI Decoder)
- 2x CSID Lite
- 3x VFE (Video Front End), 5 RDI per VFE
- 2x VFE Lite, 4 RDI per VFE Lite

Maili shares the same IP as Hawi. The only difference is Hawi has 6 CSIPHY
while Maili has 5.

Used following tools for the sanity check of these changes.
- make -j32 W=1
- checkpatch.pl
- make DT_CHECKER_FLAGS=-m DT_SCHEMA_FILES=media/qcom,hawi-camss.yaml dt_binding_check W=1
- make CHECK_DTBS=y W=1 dtbs

---
Changes in v6:
- Rebased on next-20261202
- Patch 1: Picked up Krzysztof's Reviewed-by tag.
- Patch 2: Reworked the CSID clock-rate cleanup path to release clock rates from
  the common regulator-disable error path.
- Patch 3:
  - Added CSID instance IDs for Hawi.
  - Used the stream PHY configuration lane count in the CSID 1190 stream
    setup path.
  - Used csid_index() for RDI buffer completion.
- Link to v5: https://lore.kernel.org/r/20261125-hawi-camss-v5-0-d48c4feb1c2e@oss.qualcomm.com

Changes in v5:
- Split out CAMSS/media patches 3/6, 5/6 and 6/6 from the previous combined v4 series.
- Drop the I2C/PHY patches; they were posted separately for I2C/PHY pickup.
- Base on Bryan's media tree where the required KNP CAMSS patches are picked.
- Link to v4: https://lore.kernel.org/r/20261106-hawi-maili-camss-v4-0-d528c7a797b4@oss.qualcomm.com

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

---
Hangxiang Ma (2):
      dt-bindings: media: Add CAMSS device for Hawi and Maili
      media: qcom: camss: Add support for Hawi

Loic Poulain (1):
      media: qcom: camss: csid: Scale the clocks with the CSI-2 link rate

 .../devicetree/bindings/media/qcom,hawi-camss.yaml | 317 ++++++++++++++++
 drivers/media/platform/qcom/camss/Makefile         |   2 +
 .../media/platform/qcom/camss/camss-csid-1190.c    | 417 +++++++++++++++++++++
 drivers/media/platform/qcom/camss/camss-csid.c     | 206 ++++++++--
 drivers/media/platform/qcom/camss/camss-csid.h     |   1 +
 drivers/media/platform/qcom/camss/camss-vfe-1190.c | 217 +++++++++++
 drivers/media/platform/qcom/camss/camss-vfe.c      |   1 +
 drivers/media/platform/qcom/camss/camss-vfe.h      |   1 +
 drivers/media/platform/qcom/camss/camss.c          | 233 ++++++++++++
 drivers/media/platform/qcom/camss/camss.h          |   1 +
 10 files changed, 1357 insertions(+), 39 deletions(-)
---
base-commit: 1c776b6c21f78619c639d724813c54613d8476b1
change-id: 20261125-hawi-camss-d801843c96b1

Best regards,
-- 
Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

