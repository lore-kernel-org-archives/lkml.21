Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621804;
	b=fLY7GP8gOHY82kfrCy7YFhm+r6JMzlEgrW/r3Nebf+KrvFVxssn5t3qQSov7zpSuLzWO
	 maenyuNBwnWAkDpzYVbZLCXoN6IQmgmfOZbQmnKksQSt5jzt8bst+vkQZb83vDbYPvCv5
	 Zn7vCse0N9VgzdoeF1xP1VK1wzQ8G5yLydUJkcg9J7+KTvJQLTOwg7+NmGhQJlv2tplrt
	 49sCU9P5YDiv4nyEoRP53OqjpBHWcwGK1+uneusE0X1x9cdyPJomqC3xAsJj6JNYdlfqz
	 FkwhplCM1CIS4D77oNBbd8NysjGgjKFbmVyJpJzsIYB+hSGdqf7/K/K+Bop621nxfaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621804;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MtQ64BgoxgOMevdsKC1f20M0My1T34nCSMcg8Tw0yOA=;
	b=PXieI0qPl3yzektzluoVmX7D+beBZHfF2hUNlDhd04BYU2q/TObNvr3sCc5114BxgmBe
	 L83IHlAoqPSCRNv9NymwUme6uhM1u5n9BCuUe/XgIZC1atGJ2R8fQn2Jy+h29DfUloKs9
	 GQdbapKaMdqskvF5CQ8N0ry/E3A6AfYKizIyPg1maUuxS4YQqa3TsCPavmYEtyYIdd4GN
	 f6dL2WGMe/MBR4dR44M8mV4hkApRUEAz0EN/lb09992GSJa9n3jrMjuNENU7AlqxTxjon
	 XC3ZcC9BBvZtPxJWdjJvpoVyQrmBIIkYiBmZbVX6Vo5ihfI+ZV4gymaG11i2ku7b3gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="U50T6zq/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cK534fbo;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C91F606A689
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:10:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C91F606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U50T6zq/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cK534fbo
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU7kqkA2219541
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:10:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=MtQ64BgoxgOMevdsKC1f20
	M0My1T34nCSMcg8Tw0yOA=; b=U50T6zq/evmu6Tq/tiR88BL4IwiVxLR5Wsimyr
	v9Rv90x4UGw5KqiJD9/ou58Nt4DXoDx3KdHU4mQuIDb41ng/KbcAAUFDdHAAHB1R
	muhJEkpKDOIrNkl/0X5HFHSjEE9ISlihytNnEh7ypH/hisTHQWni8JXq1cPCQCWu
	WwdlU7GiCUQYhWiqhfcX5+YG0GLzJopmkRyiQy2LAC7h/L8nu6bTtgbX/Gxi5K+I
	SZPD+vsnuHJnXuudkkNKz50VMnb52Hjzpna8lpMgz7IvKH2IWt0XccXJ3us+5L78
	Ymkg4YLRYcg6guGk8XjTtANHCOvDxkMGpEqSljcd3RY9cReQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvwv5g845-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:10:01 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f69fa74768so70172035ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:10:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798621801; x=1799226601; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MtQ64BgoxgOMevdsKC1f20M0My1T34nCSMcg8Tw0yOA=;
        b=cK534fboN8FxHoeelagZV6ScAktaz/WjAT2yDJFOa/Z+P/73wXaVPujMpB5tdHe19I
         +rpW+m4OAc0zFNzOvMwuBFbDAoiKF4Gj0cW1rMN3/rjCuowGyeLyvycbWSQKZJmTIzpZ
         1ATyEEVBA15Jv2BJLKHkD0O8QbiWPVujkKAE3nuVmfuMYpVIFX5kqTHePU1Zc+WhF5R2
         ecaGe6IQUsX0ruRDbI68QyT420SVPA5VFNFY405rfvJ+5Exv3WZzTAkPLnTrWxDXyhjA
         ceB6pxSJLha/cYkZfycBLIa/wF+kTTeJbdmraSHj67C8szIMfrkEuE0+PupHIqUL1v02
         RO1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621801; x=1799226601;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MtQ64BgoxgOMevdsKC1f20M0My1T34nCSMcg8Tw0yOA=;
        b=gI88gpAD1xaB42hY1VXOEc5T3dEzXmGhCMtC+5miSmmWm4ZALjjLmcGM0og8LrIrJq
         eMvRHvyKx7D2z+88a/HkIenpcJ3Q176TsmHnSjeMMoUuOgKHRXij28lJElxKENQIuf2Z
         uwa4KLzjGboAc09d4DoqjwWtSVHa2v6F8t+uGXLNCOaf0WbRTVUYmt6DoDugx1wBeJFu
         q7NPQLwjju95TfPD9wdCLHk60Iy7EuilMwzLW1vRUvRT5WVAGqAK+Eir/P82IdqO/qst
         Gu7yStl9YzQOS5k1tuu9cQgTE560TcRyNFGx/9j0FgcomaVIp38hnSVdGXKcSBzqUWY0
         bOIQ==
X-Forwarded-Encrypted: i=1; AL+hErGYfAsRPgXMNQEnQ5JOInoavPt4AG3vDEEi1p+E0wFHrsk7BJalFNG7V/omiYstdqKKm8fyDlXazcRr7Yc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiD/IRPEH3wLRX8yiex+C1tqzhhWmmmbAGyLxgYx7pxEp0E50J
	wajcPHwchyVsv8BJozQ+b3rViUxq3LrbGVJZOLhKPpYq17t4AzFIzD6v37IwwPxXllJumQgP+/r
	7Jd30qzqq2zEvhhpt5Ro4oCpuDwHr1xWWvYSg8UnaIqQrAPghMv/UG8u4lxc/xDXPRAk=
X-Gm-Gg: AZFdTZfUlR5etDcmNCQbMLiqEYWNmntf/b04ObFv3fO7aK9Bs/ms4HknHSDlj/xo9qv
	a7DcUUW71s9el8NTPFlGjzWHhTCEcN8SKH59zHzukys6o2E3CvFlVjWGlb9NQCddHxpKwAr2/VK
	uR6Tbu8qYALCysfODmUv/7t2IPM4+h66gjf2xyrAUOUQF69sYkUuSLpsXYW6NEGGjdmCs2wIxHC
	1mC81RgrI1LIKITUQiLxlfeaQfQYnRVWR+hc0XZTtz8BRKsnHazLsiG0F9ccBZaRjv9at/Ch8WF
	XOZ/prV5cIxIg5zA0EeZLJAs/POHwqNZoRaeiOmSEDMmJZd5g2wNV3hJ0VCozXeWIm1ZRYsqEZU
	9LS4mpniSKFxaXwNeBXSyMJ95kwEh9RBeqFPotdPAtnaLEDysq1jiSatXOV0ckcA6IRxs8zr17H
	cJ/l2O0bPqkwbqrw==
X-Received: by 2002:a17:902:cf12:b0:2f1:9311:2da6 with SMTP id d9443c01a7336-2f77239afe7mr183728115ad.59.1798621800383;
        Wed, 30 Dec 2026 01:10:00 -0800 (PST)
X-Received: by 2002:a17:902:cf12:b0:2f1:9311:2da6 with SMTP id d9443c01a7336-2f77239afe7mr183727935ad.59.1798621799824;
        Wed, 30 Dec 2026 01:09:59 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f71c35eb42sm207331365ad.38.2026.12.30.01.09.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:09:59 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Subject: [PATCH v11 0/8] mfd: qcom-pm8008: Add support for PM8010 over I2C
Date: Wed, 30 Dec 2026 14:39:42 +0530
Message-Id: <20261230-pm8010_i2c_support-v11-0-39427d57d98d@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAFbKNGsC/4XSzU7DMAwA4FeZeqZT7Pxz4j0QmvLjsiK2lmarQ
 NPenWQI1kMqcojkyPkcOb40iaaeUvO4uTQTzX3qh2MOAB42Tdi74yu1fcwHDTJUzIJsx4NhwHY
 9hl06j+MwnVrOFAoErjHwJl8cJ+r6z5v6/PITp7N/o3AqUsnY9+k0TF+3sjOUvN8CplZghpa1k
 TiP2nQu2vg0pLT9OLv3MBwO27w1pc6MfxIwEFUJs+S5lRE975QyKxJfSJxVJZ4layVFoKCdxhV
 J3KW8qpLIkpDCBuchGBIrklxKqirJLEmFyjvQgXV+RVJ3CVm9T6pIMggQisDHtTfphVQfjlmXP
 qFx5KLXQHpFMv9LpvxdCCCjIBm0XJHsUqrPky3zhFJaZoBQrUnAFhTa+miybBnnJFLXhdz1inW
 9Xr8B7CyqUWoDAAA=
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
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Adine Vikash <hello@adinetech.com>,
        =?utf-8?q?Lo=C3=AFc_Minier?= <loic.minier@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798621793; l=10391;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=eVyo4CL2eCfeSJQWGNe3RsuOACuzgMz+Q1rAX1JYDOM=;
 b=Zb8d1GRV7PC432vMVxOy1KvHnx4rjYicNKsn5wtUL4GBTRDUg5WQIxXG18re1vSPDkvwzGgfZ
 tKQNKpEpMTQA9HHFpNaW73PZ5wz65W8qxsw3RCp90pwoz7n4klFvOVS
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-GUID: MP9Da1UbQvSSTqbG1K2Tz4TvVB6ho_dB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX26xo7csUWrSp
 +vYS1uJ5enYsu4h2UTP/kTEiLrU1qJiikRcM/N2zPU0onKnpdM9NurPp12aI5Tzs++wXRHRPkud
 P4agfD6IPgGgeNwXe8YS8gL/8MfKw/E=
X-Proofpoint-ORIG-GUID: MP9Da1UbQvSSTqbG1K2Tz4TvVB6ho_dB
X-Authority-Analysis: v=2.4 cv=Gq/XaU1C c=1 sm=1 tr=0 ts=6b34ca69 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=ajo7GddyEIswkprTLeoA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfXyRFmDhlDO2xC
 64L5vbciAmw6DIZBhQT3gUnsnEnnIiqkh2Mc9Myclaf3THA2bOzmwzeVUybmet8O1Ixv0+0je6s
 6ZUrv0pgF2DbP46iIwKcxPFfm/0WsGEco41KC/z7bW25ucl13csoasoNv/vbkiOD7TjKBVJAcwB
 /g4FKQU1jMDqXM+vzU5BoiQ046YIL63FBB9sm6QLe3p7pXu7kqIjJyzDq0KWuTXecTg3MlGGxPN
 GSs0VXD5zS4sIHgNxI4IlcEfyis2ZJ3BcsYONf7sqxAij0DycVT0fPdT3vaX5c87S35z+fXr9OB
 RXYo4QTPfJXDcsZv5KkMde6kFA+esZXrhp2u0jI8YPJ7zK+gofsypEd9pzHDNoa507gwSP3P+pS
 xE9gX8p1p22WTbBcBa/zVqumjESNeKzYhISrNEPrwnM1t/4dsfWUENIJr9mHV8WzijJPLR29ury
 gvgV9iNq6wQR96v9vRQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0
 suspectscore=0 malwarescore=0 spamscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300034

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

Patch 8 updates documentation to make vdd-l1-l2-supply conditional on
LDO1/LDO2 use, needed for boards where those LDOs are unused

Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
Changes in v11:
- dt-bindings: Add mode constants for PM8010 regulators (patch 3): fixed
  trailer order - Krzysztof's Reviewed-by had landed after my
  Signed-off-by in v10; moved it back above, per convention.
- dt-bindings: Make interrupts optional (patch 6): re-added Krzysztof's
  Reviewed-by, which was inadvertently dropped from v10 even though the
  patch is unchanged since v9, when he gave it. Thanks to Krzysztof for
  flagging the miss.
- dt-bindings: Make vdd-l1-l2-supply conditional on LDO1/LDO2 use (patch
  8): changed Loïc's tag from Cc to Suggested-by, since he's the one who
  proposed this exact fix (posted the diff himself) in reply to v9. Also
  collected Krzysztof's Reviewed-by, given directly on this patch in
  reply to v10.
- Link to v10: https://patch.msgid.link/20261229-pm8010_i2c_support-v10-0-8aa52effc7c0@oss.qualcomm.com

Changes in v10:
- dt-bindings: Make vdd-l1-l2-supply conditional on LDO1/LDO2 use (new
  patch 8): some boards don't use LDO1/LDO2 and ground VIN_1_2 instead
  of wiring it to a real rail, so there's nothing to put in
  vdd-l1-l2-supply. Mirrors the existing interrupts/interrupt-controller
  allOf: if/then already in this file: only require vdd-l1-l2-supply
  when the regulators node actually declares ldo1 or ldo2.
- Link to v9: https://patch.msgid.link/20261218-pm8010_i2c_support-v9-0-d2559081e265@oss.qualcomm.com

Changes in v9:
- dt-bindings: Add mode constants for PM8010 regulators (patch 3):
  collected Krzysztof's Reviewed-by.
- dt-bindings: Make interrupts optional (patch 6): simplified the
  allOf: if/then/else added in v8, as pointed out by Krzysztof:
  - Dropped the explicit "required: - #interrupt-cells" in the then
    branch; the common interrupt-controller.yaml meta-schema already
    requires #interrupt-cells whenever interrupt-controller is
    present, so restating it here was redundant.
  - Dropped the oneOf of interrupts/interrupts-extended in the then
    branch in favour of a plain "required: - interrupts"; dtschema's
    interrupts fixup already treats a required interrupts as satisfied
    by interrupts-extended too (verified this still passes dtbs_check
    on all 7 in-tree qcom,pm8008 users, which all use
    interrupts-extended), so the explicit oneOf wasn't needed.
  - Reworded the commit message to explain the rationale for the
    if/then/else (interrupts and interrupt-controller only make sense
    together on this PMIC) instead of restating the diff.
- Link to v8: https://patch.msgid.link/20261215-pm8010_i2c_support-v8-0-bcc15d4e5c75@oss.qualcomm.com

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

Kamal Wadhwa (1):
      dt-bindings: mfd: pm8008: Make vdd-l1-l2-supply conditional on LDO1/LDO2 use

Konrad Dybcio (5):
      dt-bindings: mfd: pm8008: Add qcom,pm8010-i2c compatible
      regulator: pm8008: Add PM8010 support
      mfd: qcom-pm8008: Add PM8010 support
      dt-bindings: mfd: pm8008: Make interrupts optional
      mfd: qcom-pm8008: Tolerate missing interrupt

 .../devicetree/bindings/mfd/qcom,pm8008.yaml       |  73 +++++++-
 drivers/mfd/qcom-pm8008.c                          | 156 +++++++++++++---
 drivers/regulator/qcom-pm8008-regulator.c          | 206 ++++++++++++++++++---
 .../dt-bindings/regulator/qcom,pm8008-regulator.h  |  22 +++
 4 files changed, 402 insertions(+), 55 deletions(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20260915-pm8010_i2c_support-3062421372c3

Best regards,
--  
Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>

